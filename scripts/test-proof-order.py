"""Reconcile the accepted order with both readings and test projections, sky tails, brightness, scattering, density modulation, velocity products, background shifts, observation bounds, the observer endpoint, foreground weights, the potential split, distributed remapping, coherent power, affine transport, energy normalisation, the incoming sky, spatial projection, energy ratio, brightness transport and tilt through fixed-rank angular and bolometric projection."""
import csv
import json
import re
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import cache
from math import comb, factorial
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "evidence/programme-ii"


def check(valid, message):
    if not valid:
        raise ValueError(message)


def read(path):
    with path.open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))


def table(doc, width):
    for line in doc.splitlines():
        if line.startswith("| "):
            fields = [s.strip() for s in line[1:-1].split("|")]
            if len(fields) == width and fields[0] not in ("Claim", "Proposed module"):
                check(all(fields), line)
                yield fields


def words(field):
    names = field.split() if field != "-" else []
    check(len(set(names)) == len(names), field)
    return set(names)


def plan(doc, routes, coverage):
    claims = {x["claim"]: x["groups"] for x in read(ROOT / "claim-coverage.csv")}
    groups = {x["group"] for x in read(ROOT / "certificate-groups.csv")}
    inventory = [(c, gs) for c, gs, _ in table(doc, 3)]
    check(inventory == list(claims.items()), "released inventory changed")
    links = read(DATA / "v1.1.6-groups.csv")
    check(Counter((x["claim"], x["group"]) for x in links) ==
          Counter((c, g) for c, gs in inventory for g in gs.split()), "claim links")
    special = {(x["claim"], x["group"]): x["relation"] for x in links
               if x["relation"] != "direct"}
    check(len(links) == 26 and special == {("C2", "T16"): "comparison",
          ("C4", "T15"): "normalisation", ("C8", "T03"): "reuse",
          ("C8", "T10"): "reuse"}, "restricted uses")
    graph = {}
    for name, needs, reuse, statement, test in table(doc, 5):
        check(re.fullmatch("[A-Z][A-Za-z]+", name) and name not in graph, name)
        deps = words(needs)
        check(deps <= graph.keys() and words(reuse) <= groups, name + " prerequisites")
        graph[name] = deps
    check(len(graph) == 40 and next(iter(graph)) == "FiniteVelocity", "first contract")
    edges = {("FiniteVelocity", "CollisionRanks"), ("FiniteVelocity", "BoostProjection"),
             ("ShellCharts", "TransportMoment"), ("ObserverKernel", "DistributedSky"),
             ("TimeEnergy", "ObservationBounds"), ("CollisionRanks", "ObservationBounds"),
             ("DistributedSky", "CoherentPower"), ("ScalarModes", "TensorExclusion")}
    closure = {}
    for name, deps in graph.items():
        closure[name] = deps.union(*(closure[d] for d in deps))
    check(all(a in closure[b] for a, b in edges), "broken dependency chain")
    key = lambda x: (x["v4"], x["v5"], x["classification"])
    expected = defaultdict(list)
    for n, row in enumerate(coverage, 2):
        if row["gap"] != "-":
            expected[key(row)].append(n)
    check(sum(map(len, expected.values())) == 232 and len(expected) == 146, "ledger totals")
    check(Counter(map(key, routes)) == Counter(expected.keys()), "comparison partition")
    actions = ("proofs", "input", "limit", "source")
    used = set()
    counts = Counter()
    for row in routes:
        k = key(row)
        records = expected[k]
        check(row["records"] == " ".join(map(str, records)), str(k))
        check(all(row["independent_check"] == coverage[n-2]["independent_check"]
                  for n in records), "source test")
        check(all(row[a] for a in actions) and any(row[a] != "-" for a in actions), str(k))
        counts.update(a for a in actions if row[a] != "-")
        used.update(words(row["proofs"]))
    check(used == graph.keys(), "unknown or unused module")
    check(counts == dict(zip(actions, (115, 106, 80, 13))), "work allocation")
    def route(v5):
        return set().union(*(words(x["proofs"]) for x in routes if x["v5"] == v5))
    check({"CollisionRanks", "FiniteVelocity"} <= route("V5-077")
          and {"FiniteVelocity", "BoostProjection"} <= route("V5-213")
          and all({"TimeEnergy", "ObservationBounds"} <= route(n) for n in ("V5-188", "V5-191"))
          and "DistributedSky" in route("V5-199")
          and "IncomingSky" in route("V5-202") and "NormalisedFlow" in route("V5-203")
          and "TiltDerivative" in route("V5-206")
          and all("BoostProjection" in route(v) for v in ("V5-212", "V5-213"))
          and all("LiftCancellation" in route(v) for v in ("V5-209", "V5-210", "V5-211"))
          and all("HorizontalLift" in route(v) for v in ("V5-207", "V5-208", "V5-209"))
          and "TransportMoment" in route("V5-205")
          and "EnergyRatio" in route("V5-204")
          and all("SpatialSlots" in route(v) for v in ("V5-012", "V5-176", "V5-207")), "extension routes")
    return sum(len(d) for d in graph.values())


def remaining_contracts(doc, routes):
    # The v2.4.0 review is a snapshot. Subsequent allocations must preserve its anchors.
    rows = list(table(doc.split("## Contract review at v2.4.0\n", 1)[1].split("\n## ", 1)[0], 6))[1:]
    register = read(DATA / "v1.2.5-groups.csv")
    previous = {m for g in register if int(g["group"][1:]) <= 28 for m in words(g["modules"])}
    graph = {name: words(needs) for name, needs, *_ in table(doc, 5)}
    keys = {r["key"] for r in read(DATA / "v1.2.5-claims.csv")}
    seen = set(previous)
    touched = set()
    for stage, contract, modules, anchors, comparisons, records in rows:
        group = modules.split()
        for name in group:
            check(name not in seen and name in graph and graph[name] <= seen, name + " review order")
            seen.add(name)
        selected = [r for r in routes if words(r["proofs"]).intersection(group)]
        matches = {r["v5"] for r in selected}
        check(matches <= keys and anchors == " ".join(sorted(k[3:] for k in matches)),
              contract + " v5 observation keys")
        indices = {i for r in selected for i in words(r["records"])}
        check((int(comparisons), int(records)) == (len(selected), len(indices)), contract + " totals")
        touched.update(indices)
    check(len(previous) == 24 and seen == graph.keys() and len(rows) == 11 and len(touched) == 93,
          "v2.4.0 contract partition")
    remaining = seen - previous
    kinds = Counter((bool(previous & words(r["proofs"])), bool(remaining & words(r["proofs"])))
                    for r in routes)
    check(kinds == {(True, False): 67, (False, True): 45, (True, True): 3, (False, False): 31},
          "v2.4.0 comparison partition")
    check([r["v5"] for r in routes if previous & words(r["proofs"]) and
           remaining & words(r["proofs"])] == ["V5-018", "V5-039", "V5-153"], "mixed comparisons")
    check(graph["AxisProducts"] == {"SmallRanks", "TracePairs"} and
          graph["SampleWeights"] == {"IntegratedAxis"}, "prerequisites for the aligned estimate")
    print("PASS: v2.4.0 review, 16 modules, 11 proposed contracts, 48 comparisons, 93 records")


def trace_pairs():
    """Contract components directly, before grouping equivalent placements."""
    from itertools import combinations, product
    from math import prod

    v = (2, 1, -1)

    def pstf(indices):
        # Real part of (1,i,0) tensor-powered. Its self-contraction vanishes.
        return 0 if 2 in indices else (1, 0, -1, 0)[indices.count(1) % 4]

    def test(indices):
        return prod(v[a] for a in indices)

    def metric(m, tensor):
        totals = {}
        for i, j in combinations(range(m), 2):
            others = [k for k in range(m) if k not in (i, j)]
            totals[i, j] = sum(tensor([s[k] for k in others])*test(s[2:])
                               for s in product(range(3), repeat=m)
                               if s[0] == s[1] and s[i] == s[j])
        return totals

    def shear(n, tensor, diagonal):
        # s = (d,A_n). A diagonal shear sets c = d in both terms.
        u = [0]*(n+1)
        w = dict.fromkeys(combinations(range(n+1), 2), 0)
        for s in product(range(3), repeat=n+1):
            c = s[0]
            value = diagonal[c]*tensor(s[1:])
            for i in range(n+1):
                if s[i] == c:
                    u[i] += value*test(s[:i] + s[i+1:])
            for i, j in w:
                if s[i] == s[j]:
                    w[i, j] += value*v[c]*test(s[:i] + s[i+1:j] + s[j+1:])
        return u, w

    placements = 0
    for m in range(2, 9):
        a = metric(m, pstf)
        x = sum(pstf(t)*test(t) for t in product(range(3), repeat=m-2))
        check(x and len(a) == comb(m, 2), "metric placement count")
        for (i, j), y in a.items():
            check(y == x*(3 if j == 1 else int(i < 2)), "metric contraction")
        check(Q(sum(a.values()), len(a)) == Q(2*(2*m-1)*x, m*(m-1)), "metric average")
        placements += len(a)
    sigma = (1, -1, 0)
    for n in range(1, 8):
        u, w = shear(n, pstf, sigma)
        x = sum(sigma[t[0]]*pstf(t)*test(t) for t in product(range(3), repeat=n))
        check(x and u == [0] + [x]*n, "first shear row")
        check(all(y == (x if i == 0 else 0) for (i, j), y in w.items()), "second shear row")
        upper = Q(n+1, 2*n+3)*(Q(sum(u), n+1) - Q(n, 2*n+1)*Q(sum(w.values()), len(w)))
        check(Q(n*x, 2*n+1) + upper == Q(2*n*x, 2*n+3), "mixed shear coefficient")
        placements += len(u) + len(w)
    check(metric(4, test)[2, 3] != 0, "nonzero internal metric trace")
    check(shear(2, test, sigma)[1][1, 2] != 0, "nonzero brightness trace")
    check(shear(1, pstf, (1, 1, 1))[0][0] != 0, "nonzero shear trace")
    print(f"PASS: {placements} labelled contractions and three nonzero trace controls")


def axis_products():
    """Integrate projected angular polynomials and compare with factored moments."""
    # Target radius 1 and source support [0,2]. Strip the common 1/(2*pi^2).
    # Boole's rule is exact on each side of the kink at r=1.
    def integrate(f):
        return sum(w*f(j + Q(i, 4)) for j in (0, 1)
                   for i, w in enumerate((7, 32, 12, 32, 7))) / 90

    def sky(n, r):
        return (-1)**n * (n+1 + (n+2)*abs(1-r))

    def source(shear, r):
        return 2*r-1 if shear else 3-r

    def moment(n, shear):
        # Integrate r^p and r^p |1-r| analytically on the two intervals.
        def part(p):
            plain = Q(2**(p+1), p+1)
            kink = Q(2, (p+1)*(p+2)) + Q(2**(p+2), p+2) - plain
            return (-1)**n * ((n+1)*plain + (n+2)*kink)
        return 2*part(3)-part(2) if shear else 3*part(2)-part(3)

    def beta(n):
        return 1 / mode(n, 0)[n]

    def projected(l, shear, r):
        sky_in = {n: beta(n)*sky(n, r) for n in range(l-2, l+3)}
        out = project(0, sky_in, 0, 1)
        if shear:
            out = project(0, out, 1, 0)
        return r*r*source(shear, r)*out[l]/beta(l)

    for l in range(2, 18):
        one = Q(l+1, 2*l+1)
        two = one * Q(l+2, 2*l+3)
        check((one, two) == (beta(l+1)/beta(l), beta(l+2)/beta(l)), "J1 norm ratios")
        a = Q((l+1)*(l+2), 2*l+3)*one
        s = Q((l+1)*(l+2)*(l+3), (2*l+3)*(2*l+5))*two
        d = Q(l*(l+1), (2*l-1)*(2*l+3))
        newton = a*moment(l+1, False) - (l-1)*moment(l-1, False)
        cdm = s*moment(l+2, True) - (l-2)*moment(l-2, True) + d*moment(l, True)
        check(integrate(lambda r: projected(l, False, r)) == newton, "radial Newtonian row")
        check(integrate(lambda r: projected(l, True, r)) == cdm, "radial CDM row")
        check(cdm != cdm-d*moment(l, True), "lost finite-rank diagonal")
    for l in (10, 100, 1000, 10000):
        a = Q((l+1)**2*(l+2), l*(2*l+1)*(2*l+3))
        s = Q((l+1)**2*(l+2)**2*(l+3), l*(2*l+1)*(2*l+3)**2*(2*l+5))
        check(max(abs(a-Q(1, 4)), abs(s-Q(1, 16))) <= Q(1, l), "upper weights per rank")
    def separation(p, q):
        return sum((x-y)**2 for x, y in zip(p, q))
    e, f = (1, 0, 0), (0, 1, 0)
    check(separation(e, e) == 0 and separation(e, f) == 2, "perpendicular shift")
    print("PASS: 32 integrated axis rows, 16 diagonal controls, four limit samples and perpendicular shift")


def aligned_inputs():
    # Apply the two generators separately in the Legendre basis, then change basis.
    # beta_n is the reciprocal leading coefficient of P_n in the monic PSTF basis.
    def beta(n):
        return 1 / mode(n, 0)[n]

    def entry(l, n, shear):
        out = project(0, {n: beta(n)}, 0, 1)
        if shear:
            out = project(0, out, 1, 0)
        return out.get(l, Q(0)) / beta(l)

    check([entry(2, n, True) for n in range(5)] == [0, 0, Q(2, 7), 0, Q(16, 49)],
          "monopole angular derivative and quadrupole row")
    check([entry(3, n, True) for n in range(6)] == [0, -1, 0, Q(4, 15), 0, Q(800, 2079)],
          "dipole and octupole row")
    def normal(n, shear):
        return entry(3, n, shear) * beta(3) / beta(n)
    gap = normal(4, False) + normal(2, False) - normal(5, True) - normal(1, True)
    inset = normal(3, True) - gap
    no_dipole = normal(3, True) + normal(5, True) - normal(4, False) - normal(2, False)
    check((gap, inset, no_dipole) == (Q(104, 495), Q(28, 495), Q(226, 495))
          and no_dipole - inset == Q(2, 5),
          "Fig. 3 at rank three and omitted dipole control")

    # Divide each magnitude by sqrt(l), square and compare with an independent
    # two-step reduction. The shear bracket is the paragraph AFTER Eq. (J12).
    for l in range(3, 67):
        def square(j, factor):
            return ((2*j+1) * beta(l) * factor / beta(j))**2 / (j*l)
        lo, hi = square(l-2, 1), square(l+2, Q(1, 16))
        check(lo == Q(l*(l-1)**2, (2*l-1)**2*(l-2)) and
              hi == Q(((2*l+5)*(2*l+3)*(2*l+1))**2, 256*l*(l+1)**2*(l+2)**3),
              "shear weights in the leading bracket")
        check(max(abs(lo-Q(1, 4)), abs(hi-Q(1, 4))) <= Q(2, l), "shear scale check")
        check(square(l+2, Q(1, 4)) == 16*hi and square(l+2, Q(1, 4)) > 1,
              "one-step coefficient used for shear")
    # Superpose three monic inputs before either action. Check the full row
    # on a grid of signed amplitudes, including a nonzero monopole.
    count = 0
    for a in (-2, 0, 3):
        for b in (-1, 0, 2):
            for c in (-3, 0, 1):
                for l, value in [(2, Q(2, 7)*b + Q(16, 49)*c),
                                 (3, -a + Q(4, 15)*b + Q(800, 2079)*c)]:
                    sky = {n: t*beta(n) for n, t in zip([l-2, l, l+2], [a, b, c])}
                    shifted = project(0, project(0, sky, 0, 1), 1, 0)
                    check(shifted[l] == beta(l)*value, "low-rank superposition")
                    count += 1
    print(f"PASS: {count} superposed low CDM rows")
    print("PASS: direct CDM rows at two and three, signed Fig. 3 inset, 64 two-step weight pairs")


def witnesses():
    base = ROOT / "evidence/sky-observation"
    types = json.loads((base / "exported-types.json").read_text())
    axioms = json.loads((base / "axioms.json").read_text())
    links = read(DATA / "v1.1.6-links.csv")
    for mode, group in (("raised", "T04"), ("contracted", "T04"), ("other", "T09")):
        name = f"CMBLean.acceleration_{mode}_mode_test"
        check(any(x["declaration"] == name and x["group"] == group and
                  x["module"] == "CMBLean.AccelerationHierarchy" for x in links), name)
        t = types[name]
        check(set(axioms[name]) <= {"propext", "Quot.sound", "Classical.choice"}
              and all(x in t for x in ("OrthonormalBasis (Fin 3)", "tensorPSTFIn b) T = T",
                                       "tensorPSTFIn b) U = U", "accelerationSkyTerm A T a d")), name)


# Remove the common (1-x²)^(m/2) and phase from the associated Legendre basis.
# Rodrigues' formula is independent of the adjacent-rank recurrence under test.
@cache
def mode(n, m):
    return {2*k-n-m: Q((-1)**(n-k) * comb(n, k) * factorial(2*k),
                       2**n * factorial(n) * factorial(2*k-n-m))
            for k in range(n+1) if 2*k >= n+m}


def project(m, inputs, a, d):
    polynomial = defaultdict(Q)
    for n, amplitude in inputs.items():
        for k, coefficient in mode(n, m).items():
            c = amplitude * coefficient
            polynomial[k+1] += c * (a - d*(k+m))
            if k:
                polynomial[k-1] += c * d*k
    out = {}
    for n in range(max(inputs)+1, m-1, -1):
        p = mode(n, m)
        out[n] = polynomial[n-m] / p[n-m]
        for k, c in p.items():
            polynomial[k] -= c * out[n]
    check(not any(polynomial.values()), "polynomial remainder")
    return out


def angular():
    count = 0
    for m in range(5):
        sky = {n: Q((-1)**n * (n+2), n+3) for n in range(m, 14)}
        for inputs in [{n: Q(1)} for n in sky] + [sky]:
            for a, d in [(1, 0), (0, 1), (-4, 1), (Q(2, 3), Q(-5, 7))]:
                for j, result in project(m, inputs, a, d).items():
                    # Convert PSTF raising and contraction to this basis.
                    lo = Q(j-m, 2*j-1) * inputs.get(j-1, 0)
                    hi = Q(j+1+m, j+1) * inputs.get(j+1, 0)
                    upper = (a+d*(j+2)) * Q(j+1, 2*j+3)
                    check(result == (a-d*(j-1))*lo + upper*hi, (m, j, a, d, inputs))
                    if j >= 4 and (a, d) == (1, 0):
                        check(Q(1, 2)-upper == Q(1, 4*j+6), "deficit")
                    count += 1
    for n, a, d, value in [(5, 1, 0, Q(5, 11)), (3, 0, 1, Q(12, 7)),
                           (3, -4, 1, 0), (4, -4, 1, Q(4, 9)), (2, 0, 1, Q(6, 5))]:
        check(project(0, {n: 1}, a, d)[n-1] == value, "low rank or cutoff")
    return count


def sparse_velocity():
    """Exercise the four membership patterns independently of the Lean proof."""
    count = 0
    for j in range(2, 14):
        for m in range(min(4, j-1)+1):
            for lower in (False, True):
                for upper in (False, True):
                    sky = {n: Q((-1)**n * (n+3), n+1) for n in range(m, j+4)
                           if (n != j-1 or lower) and (n != j+1 or upper)}
                    for a, d in [(1, 0), (0, 1), (-4, 1), (Q(2, 3), Q(-5, 7))]:
                        result = project(m, sky, a, d)[j]
                        lo = Q(j-m, 2*j-1) * sky.get(j-1, 0)
                        hi = Q(j+1+m, j+1) * sky.get(j+1, 0)
                        check(result == (a-d*(j-1))*lo + (a+d*(j+2))*Q(j+1, 2*j+3)*hi,
                              ("sparse sky", m, j, lower, upper, a, d))
                        count += 1
    for j in (0, 1, 2, 3, 4, 5, 100, 10**6):
        weight = Q(j+1, 2*j+3)
        check(0 < weight < Q(1, 2) and Q(1, 2) - weight == Q(1, 4*j+6), j)
    check(project(0, {0: Q(7, 4)}, 0, 1) == {0: 0, 1: 0}, "monopole derivative")
    check(project(0, {0: Q(7, 4)}, 1, 0) == {0: 0, 1: Q(7, 4)}, "monopole product")
    check(project(0, {5: 1}, 1, 0)[4] == Q(5, 11) != Q(1, 2), "v5 Eq. (40)")
    return count


def low_velocity():
    """Independent degree-four cubature for the dipole and the signed shift.

    Each direction is u / sqrt(k). Only even products enter the sums.
    Axes have weight 1/30 each, edge midpoints 1/15 each.
    """
    from itertools import product
    def dot(a, b):
        return sum(x*y for x, y in zip(a, b))
    def apply(A, w):
        return tuple(dot(row, w) for row in A)
    def stf(a, b, c, d, e):
        return ((a, c, d), (c, b, e), (d, e, -a-b))
    nodes = [(u, dot(u, u), Q(dot(u, u), 30))
             for u in product((-1, 0, 1), repeat=3) if dot(u, u) in (1, 2)]
    check(len(nodes) == 18 and sum(p for _, _, p in nodes) == 1, "cubature mass")
    for i in range(3):
        for j in range(3):
            check(sum(p*u[i]**2*u[j]**2/k**2 for u, k, p in nodes) ==
                  (Q(1, 5) if i == j else Q(1, 15)), "fourth moment")
    tensors = [stf(*row) for row in [(0,)*5, *[tuple(int(i == j) for j in range(5))
                                                   for i in range(5)], (1, -2, 3, -4, 5)]]
    vectors = [(0, 0, 0), (1, 0, 0), (1, -2, 3), (-3, 4, 1), (Q(2, 3), 1, -1)]
    weight_pairs = [(1, 0), (0, 1), (-4, 1), (Q(-2, 3), Q(5, 7))]
    dipoles = shifts = nonzero = 0
    for v, A, t in product(vectors, tensors, vectors):
        # t tests rank one and supplies an arbitrary original dipole at rank two.
        monopole = radial = angular = trace = square = change = 0
        for u, k, p in nodes:
            w, y = dot(v, u), dot(t, u)
            Au = apply(A, u)
            q = Q(dot(u, Au), k)
            monopole += 3*p*y*w/k
            radial += 3*p*y*w*q/k
            angular += 6*p*y*(dot(v, Au)-w*q)/k
            trace += p*w*w/k
            square += Q(15, 2)*p*q*w*w/k
            def derivative(D):
                return dot(D, v) - Q(dot(D, u)*w, k)
            shifted = tuple(x-z for x, z in zip(t, v))
            change += Q(15, 2)*p*q*(derivative(shifted)-derivative(t))
        check(3*trace == dot(v, v), "trace")
        check(change == square == dot(v, apply(A, v)), "quadrupole shift")
        shifts += 1
        nonzero += int(change != 0)
        for c, (a, d) in product((0, Q(-7, 4)), weight_pairs):
            expected = a*c*dot(t, v) + (a+3*d)*Q(2, 5)*dot(t, apply(A, v))
            check(a*(c*monopole+radial)+d*angular == expected, "dipole")
            dipoles += 1
    check(nonzero > 0, "sign control")
    for m in range(3):
        check(project(m, {3: 1}, 0, 1)[2] == Q(12, 7)*Q(3+m, 3)
              and project(m, {3: 1}, -4, 1)[2] == 0, "rank-two upper weight")
    print(f"PASS: {dipoles} dipoles, {shifts} quadrupole shifts ({nonzero} nonzero), "
          "three octupole orders.")


def sky_tails():
    """Project exact polynomial sums in a fixed frame and compare with the tail."""
    @cache
    def coefficient(rank, degree):
        # Legendre coefficient of z^degree, z the cosine of the polar angle.
        return Q(2*rank + 1)*sum(c / (k+degree+1) for k, c in mode(rank, 0).items()
                               if (k+degree) % 2 == 0)

    def term(n, rank, t):
        # Difference of two adjacent tails B(t,z) (tz/2)^n, B = 1 + tz + (tz)^2.
        value = derivative = 0
        for i in range(3):
            for j, sign in ((n, 1), (n+1, -1)):
                power = i+j
                a = sign*coefficient(rank, power)/2**j
                value += a*t**power
                if power:
                    derivative += a*power*t**(power-1)
        return value, derivative

    count = active = 0
    for rank in range(7):
        for t in (Q(-1), Q(-1, 3), Q(0), Q(2, 5), Q(1)):
            target = {0: (1+t*t/3, 2*t/3), 1: (t, 1), 2: (2*t*t/3, 4*t/3)}
            limit, variation = target.get(rank, (0, 0))
            x = dx = 0
            for n in range(20):
                y, dy = term(n, rank, t)
                x += y
                dx += dy
                m = n+1
                weights = [coefficient(rank, m+i) for i in range(3)]
                b = weights[0] + t*weights[1] + t*t*weights[2]
                db = weights[1] + 2*t*weights[2]
                tail = (t/2)**m*b
                dtail = (t/2)**m*db + m*(t/2)**(m-1)*b/2
                check(limit-x == tail and variation-dx == dtail, "projected tail")
                check(abs(tail) <= Q(3*(2*rank+1), 2**m), "value bound")
                check(abs(dtail) <= Q(3*(m+1)*(2*rank+1), 2**m), "derivative bound")
                active += int(dtail != 0)
                count += 1
    check(active > 0, "trivial derivative tests")
    print(f"PASS: {count} exact projected tails and first derivatives ({active} nonzero derivatives).")


def brightness_mean():
    """Exact cap integrals and a separate degree-two sphere cubature."""
    for n in (12, 24, 48, 96, 192):
        s = Q(1, n)
        hi, lo = 1+s, 1-s
        check((hi**4+lo**4)/2 == 1+6*s*s+s**4 > 1, "two temperature conventions")
        # Choose the area of the hot cap so the mean fourth power is one.
        w = (1-lo**4)/(hi**4-lo**4)
        z = 1-2*w
        m = w*hi+(1-w)*lo
        eps = max(hi**4-1, 1-lo**4)
        check(w*hi**4+(1-w)*lo**4 == 1 and eps <= Q(1, 2)
              and 0 < 1-m <= eps**2, "bolometric normalisation")
        for y in (hi, lo):
            r = y/m-1-(y**4-1)/4
            check(0 <= (y**4+3)/4-y <= eps**2 and abs(r) <= 6*eps**2
                  and abs(s*r) <= 6*eps**3, "root and product errors")
        for l in range(9):
            def cap(a, b):
                return sum(c*(b**(k+1)-a**(k+1))/(2*(k+1)) for k, c in mode(l, 0).items())
            hot, cold = cap(z, 1), cap(-1, z)
            t = hot*(hi/m-1)+cold*(lo/m-1)
            p = hot*hi**4+cold*lo**4
            if l == 0:
                check(t == 0 and p == 1, "temperature and brightness monopoles")
                continue
            check(hot+cold == 0 and abs(t-p/4) <= 6*eps**2, "fixed Legendre test")
            # q_z / rho and pi_zz / rho from direct directional moments.
            if l == 1:
                flux = (hi**4-lo**4)*(1-z*z)/4
                check(3*p/4 == 3*flux/4 != 3*t, "flux and nonlinear mismatch")
            if l == 2:
                stress = (hi**4-lo**4)*(z-z**3)/6
                check(5*p/4 == 15*stress/8, "stress")
    for trace in (-6, 0, 9):
        for collision in (0, Q(2, 7)):
            H = Q(7, 5)
            data = []
            for i, diag in enumerate((3, -2, trace-1)):
                for sign in (-1, 1):
                    # D_i tau = diag_i e_i on each axis. The shear is trace free.
                    g, a = Q(sign*(i+1), 3), Q(-sign, 5)
                    shear = (4, -1, -3)[i]
                    gain = collision + sign*Q(i+1, 7)
                    data.append((-H-diag-g-a-shear+gain, diag, g, a, shear, gain))
            rate = sum(x[0] for x in data)/6
            check(rate == -H-Q(trace, 3)+collision, "mean balance")
            for raw, stream, g, a, shear, gain in data:
                source = raw-rate+stream+g+a+shear-gain
                check(source == Q(trace, 3)-collision, "subtraction sign or collision mean")
                check((source == Q(trace, 3)) == (collision == 0), "zero collision required")
    print("PASS: 45 exact cap tests and six streaming balances including nonzero collision means.")


def thomson_gain():
    """Integrate the raw kernel against real solid-angle modes in Cartesian coordinates."""
    @cache
    def odd_product(n):
        return 1 if n <= 0 else n*odd_product(n-2)

    @cache
    def moment(a, b, c):
        if a % 2 or b % 2 or c % 2:
            return Q(0)
        return Q(odd_product(a-1)*odd_product(b-1)*odd_product(c-1), odd_product(a+b+c+1))

    def raw(sky):
        # Store the mean and all nine second moments before choosing the output direction.
        mean = sum(v*moment(*k) for k, v in sky.items())
        def pair(i, j):
            return sum(v*moment(*(p+(d == i)+(d == j) for d, p in enumerate(k)))
                       for k, v in sky.items())
        matrix = [(i, j, pair(i, j)) for i in range(3) for j in range(3)]
        return lambda e: Q(3, 4)*(mean+sum(e[i]*e[j]*a for i, j, a in matrix))

    def value(sky, e):
        x, y, z = e
        return sum(v*x**a*y**b*z**c for (a, b, c), v in sky.items())

    axes = [(Q(1), Q(0), Q(0)), (Q(0), Q(0), Q(1)), (Q(2, 3), Q(-2, 3), Q(1, 3)),
            (Q(2, 7), Q(3, 7), Q(6, 7)), (Q(-4, 9), Q(8, 9), Q(-1, 9))]
    axes += [tuple(-x for x in e) for e in axes]
    check(all(sum(x*x for x in e) == 1 for e in axes), "unit rays")
    count = 0
    for l in range(11):
        factor = {0: Q(1), 2: Q(1, 10)}.get(l, Q(0))
        for m in range(l+1):
            for phase in range(1 if m == 0 else 2):
                # Real and imaginary parts of (x+iy)^m times the m-th Legendre derivative.
                f = {(m-j, j, k): a*comb(m, j)*(-1)**(j//2)
                     for j in range(phase, m+1, 2) for k, a in mode(l, m).items()}
                gain = raw(f)
                check(any(value(f, e) for e in axes), "unobserved harmonic")
                for e in axes:
                    incident, result = value(f, e), gain(e)
                    check(result == factor*incident, "kernel gain")
                    if l == 2 and incident:
                        check(result-incident == -Q(9, 10)*incident != -incident, "damping")
                    count += 1
    # A mixed sky with dipole, off-axis quadrupole and octupole, in both tilt senses.
    dip = {(1, 0, 0): Q(3, 7), (0, 1, 0): -Q(2, 5), (0, 0, 1): Q(1, 6)}
    quad = {(2, 0, 0): Q(2), (0, 0, 2): -Q(2), (1, 1, 0): Q(3, 4)}
    sky = {**dip, **quad, (1, 1, 1): Q(3)}
    for scale in (-1, 0, 1, 2):
        shifted = {**sky, **{k: (1-scale)*v for k, v in dip.items()}}
        gain = raw(shifted)
        # Averaging on the three axes extracts the mean of a constant plus a quadratic.
        basis = [tuple(Q(i == j) for j in range(3)) for i in range(3)]
        coeff = [gain(u) for u in basis]
        check(sum(coeff)/3 == sum(v*moment(*k) for k, v in shifted.items()) == 0,
              "collision monopole")
        for i in range(3):
            def component(poly):
                return 3*sum(v*moment(*(p+(j == i) for j, p in enumerate(k)))
                             for k, v in poly.items())
            check(-component(shifted) == (scale-1)*component(dip), "dipole relaxation")
        for e in axes:
            source = gain(e)-value(shifted, e)
            expected = scale*value(dip, e)+value(quad, e)/10-value(sky, e)
            check(source == expected, "baryon sign or duplicated gain")
        check((all(shifted[k] == 0 for k in dip)) == (scale == 1), "dipole equilibrium")
    # Exact finite Doppler tilt beta=2t/(1+t^2), gamma=(1+t^2)/(1-t^2).
    for e in axes:
        p, mu = value(sky, e), e[2]
        def temperature(t):
            return (1+t*t-2*t*mu)*(1+t*p)/(1-t*t)
        for t in (Q(1, 8), Q(1, 16), Q(1, 32)):
            slope = (temperature(t)-temperature(-t))/(2*t)
            check((1-t*t)*slope-p*t*t == p-2*mu, "first variation at rest")
    print(f"PASS: {count} exact Thomson projections, 40 mixed skies and 30 tilt checks.")


def density_source():
    """Recompute the physical-density collision integral on a rational sphere rule."""
    from itertools import product
    # Axis and (1,2,2)/3 orbits. The rule is exact through total degree five.
    rays = []
    for i in range(3):
        for s in (-1, 1):
            rays.append((tuple(Q(s if i == j else 0) for j in range(3)), Q(13, 240)))
        for signs in product((-1, 1), repeat=3):
            rays.append((tuple(Q(s*(1 if i == j else 2), 3) for j, s in enumerate(signs)),
                         Q(9, 320)))

    def avg(f):
        return sum(w*f(e) for e, w in rays)

    def dot(x, y):
        return sum(a*b for a, b in zip(x, y))

    check(len(dict(rays)) == 30 and avg(lambda e: 1) == 1 and
          all(dot(e, e) == 1 for e, _ in rays), "solid angle")
    for i, j, k in product(range(6), repeat=3):
        if i+j+k <= 5:
            powers = sorted((i, j, k))
            target = {(0, 0, 0): 1, (0, 0, 2): Q(1, 3),
                      (0, 0, 4): Q(1, 5), (0, 2, 2): Q(1, 15)}.get(tuple(powers), 0)
            check(avg(lambda e: e[0]**i*e[1]**j*e[2]**k) == target, "sphere moment")
    count = rejected = positive = negative = 0
    sigma, mean = Q(5, 13), Q(7, 4)
    r = sigma*mean
    a = (Q(1, 7), -Q(2, 5), Q(1, 3))
    for scale in (-1, 0, 1, 2):
        v = tuple(scale*x for x in a)

        def quad(e):
            return Q(2, 3)*(e[0]**2-e[1]**2)+Q(5, 11)*e[0]*e[2]

        def sky(e):
            return dot(a, e)+quad(e)+Q(3, 4)*e[0]*e[1]*e[2]

        def incident(e):
            return sky(e)-dot(v, e)

        # Integrate the original kernel before decomposing the density factor.
        raw = {e: avg(lambda n: Q(3, 4)*(1+dot(e, n)**2)*incident(n))-incident(e)
               for e, _ in rays}
        for fraction in (Q(0), Q(4, 5), Q(1), Q(11, 10), Q(5, 3)):
            n = mean*fraction
            delta = (n-mean)/mean
            ov = {e: r*delta*dot(v, e) for e, _ in rays}
            rest = {e: r*delta*(quad(e)/10-sky(e)) for e, _ in rays}
            check(avg(ov.get) == avg(rest.get) == 0, "modulation monopoles")
            for i in range(3):
                check(3*avg(lambda e: ov[e]*e[i]) == r*delta*v[i] and
                      3*avg(lambda e: rest[e]*e[i]) == -r*delta*a[i], "local dipoles")
            for e, _ in rays:
                physical = sigma*n*raw[e]
                split = r*raw[e]+ov[e]+rest[e]
                check(physical == split, "physical rate reconstruction")
                if delta == 0:
                    check(ov[e] == rest[e] == 0, "mean density")
                check((split+ov[e] != physical) == (ov[e] != 0), "double counting")
                check((split-ov[e] != physical) == (ov[e] != 0), "missing velocity")
                rejected += ov[e] != 0
                positive += ov[e] > 0
                negative += ov[e] < 0
                count += 1
        for e, _ in rays:
            # Scale contrast and temperature together, keeping an independent
            # quadratic input H. Halving t must divide the residual by eight.
            H = Q(2, 7)+e[0]**2
            for t in (Q(-1, 4), Q(1, 4), Q(1, 8)):
                full = sigma*(mean*(1+t))*(t*raw[e]+t*t*H)
                retained = r*(t*raw[e]+t*t*(dot(v, e)+quad(e)/10-sky(e)+H))
                check((full-retained)/t**3 == r*H, "cubic residual")
    check(positive == negative > 0 and rejected == positive+negative < count,
          "signed and degenerate controls")
    print(f"PASS: {count} density reconstructions, {rejected} doubled and omitted products "
          f"detected apiece, 360 cubic residuals.")


def collision_ranks():
    """Project monic Legendre modes by integration and test exact axial boosts."""
    @cache
    def monic(n):
        p = mode(n, 0)
        return {k: c / p[n] for k, c in p.items()}

    @cache
    def coeff(l, k):
        return (2*l+1)*mode(l, 0)[l]*sum(c / (i+k+1) for i, c in mode(l, 0).items()
                                         if (i+k) % 2 == 0)

    count = boosts = 0
    for l in range(4, 33):
        w = Q(l+1, 2*l+3)
        check(Q(1, 2)-w == Q(1, 4*l+6) > 0 and (l != 4 or w == Q(5, 11)), "upper weight")
        # Contraction of STF(z^(l+1)) by the unit axis, relative to STF(z^l).
        contraction = sum(monic(l+1).values()) / sum(monic(l).values())
        for n in range(l-2, l+3):
            for v in (Q(-1, 7), Q(2, 9)):
                # Retained boosted gain, isotropic corrections and the incident mode.
                terms = defaultdict(Q, {0: 2-3*v*v, 1: 7*v, 2: 12*v*v, 3: v/2})
                for k, c in monic(n).items():
                    terms[k] -= c
                    terms[k+1] += v*c
                measured = sum(c*coeff(l, k) for k, c in terms.items())
                total = -(n == l) + v*((n == l-1) + w*contraction*(n == l+1))
                check(measured == total, "signed loss and neighbours")
                if n == l+1:
                    check(measured != v*contraction/2 and measured != -total, "finite contraction")
                if n == l-1:
                    check(measured != -total, "raised sign")
                count += 1
        # Rescale one incident mode so its contraction grows as the target rank.
        for n, scale, limit in ((l-1, Q(l), 1), (l+1, l/contraction, w)):
            response = sum(c*scale*coeff(l, k+1) for k, c in monic(n).items())
            check(response/l == limit > Q(1, 3), "unbounded input survives division by rank")
        for t in (Q(1, 8), Q(-1, 8), Q(1, 16), Q(-1, 16)):
            # Unit velocity amplitudes, opposite signs and a non-unit mean.
            B, x, y = Q(7, 5), 2*t, -3*t
            p, q = 4*B*(x+t*t), 4*B*(y-t*t)
            intensity = (t*p - w*t*q)/(4*B)
            temperature = t*x - w*t*y
            check(temperature == (2+3*w)*t*t, "joint perturbation is quadratic")
            check((intensity-temperature)/t**3 == 1+w < Q(3, 2), "conversion is cubic")
    check(coeff(3, 3) == 1, "cubic gain survives at rank three")
    for t in [Q(sign, n) for n in (32, 64, 128, 256, 512) for sign in (-1, 1)]:
        v, gamma = 2*t/(1+t*t), (1+t*t)/(1-t*t)
        check(gamma**2*(1-v*v) == 1, "boost")
        for k in range(-10, 11):
            mu = Q(k, 10)
            d, s, B, G = v*mu, v*v, Q(1), 1+t*t
            D = gamma*(1-d)
            # Axisymmetric baryon quadrupole Q'(e',e') = t P2(mu').
            mup = (mu-v)/(1-d)
            W = t*D**2*(3*mup**2-1)/2
            P = t*(5*mu**3-3*mu)/2
            q, z = t*(3*mu**2-1)/2, t*v*mu
            exact = (G + W/(10*D**2))/D**3 - D*(B+P)
            low = G*(1-3*s/2)-s*B/2+(3*G+B)*d+6*G*d*d+q/10+d*q/2-z/5
            diff = exact - (low-(B+P)+d*P)
            a, b = D-(1-d+s/2), D**-3-(1+3*d+6*d*d-3*s/2)
            c, f = D**-5-(1+5*d), W-(q-2*z)
            X = max(abs(b*G), abs(a*(B+P)))
            Y = max(abs(c*q), abs((D**-5-1)*z), abs(D**-5*f), abs(s*P))
            check(diff == b*G+(c*q-2*(D**-5-1)*z+D**-5*f)/10-a*(B+P)-s*P/2,
                  "exact Doppler residual")
            check(abs(diff) <= 2*X+9*Y/10 <= 500*abs(t)**3, "cubic control on test family")
            boosts += 1
    print(f"PASS: {count} signed high-rank projections, 58 growing inputs, 116 temperature "
          f"conversions and {boosts} exact Doppler residuals.")


def time_energy():
    """Read the first two coefficients by interpolation of the full perturbed sky."""
    from itertools import product
    # Five-point central stencils are exact through degree four. The even
    # stencil also cancels the fifth-order term in s F(eta(s)).
    def first(f):
        h = Q(1, 64)
        return (f(-2*h)-8*f(-h)+8*f(h)-f(2*h))/(12*h)

    def second(f):
        h = Q(1, 64)
        return (-f(-2*h)+16*f(-h)-30*f(Q(0))+16*f(h)-f(2*h))/(24*h*h)

    # Coefficients of 1, t, E, t^2, tE, E^2. Include a stationary time
    # partial at t=2, E=3/2 with a nonzero mixed derivative.
    cases = ((1, 0, 0, 0, 0, 0), (2, 0, 3, 0, 0, 4), (0, 0, 0, 0, 1, 0),
             (1, -3, 0, 0, 2, 0), (2, 1, -1, 3, -2, 5))
    count = mixed = static = maps = 0
    t, E = Q(2), Q(3, 2)
    for c, p, q, r, m, n in cases:
        bt, be = p+2*r*t+m*E, q+m*t+2*n*E
        for a, b, A, C in product((-1, 0, 1), (Q(-1, 3), Q(0), Q(2, 5)), (-1, 0, 2), (-2, 0, 1)):
            def background(s):
                x = t+a*s+A*s*s
                y = E*(1+b*s)+C*s*s
                return c+p*x+q*y+r*x*x+m*x*y+n*y*y

            linear = bt*a+be*E*b
            quad = bt*A+be*C+r*a*a+m*a*E*b+n*(E*b)**2
            check(first(background) == linear and second(background) == quad, "Taylor response")
            if m*a*b:
                check(second(background) != quad-m*a*E*b, "omitted mixed derivative")
                mixed += 1
            if p == r == m == 0:
                check(linear == be*E*b and quad == be*C+n*(E*b)**2, "energy-only recovery")
                static += 1
            count += 1
            for k in (-2, 0, 3):
                # Signed first-order shifts of all nine slots, independent
                # second-order shifts and separate intrinsic and collision data.
                def sky(s):
                    z = [i*s + k*(10-i)*s*s for i in range(1, 10)]
                    F = 3 + sum((-1)**i*i*x for i, x in enumerate(z, 1)) + z[0]*z[8]
                    return background(s) + s*F + s*s*(Q(3, 7)-Q(1, 4))
                check(second(sky)-Q(3, 7)+Q(1, 4) == quad-45, "separate nine-slot variation")
                maps += 1
    # f(s,a) = (1+2s+3s²)(1+a) on 0<a<1, zero elsewhere.
    # Integrate a'^3 f(s,a'/D) on 0<a'<D. The linear coefficient
    # comes from the endpoints of the two primitives and the 1/D factor.
    for k in range(-8, 9):
        slope = 2*Q(9, 20) + Q(4*k, 4) + Q(5*k-k, 5)
        check(slope == (2+4*k)*Q(9, 20), "boosted moment variation")
        for j in (-2, -1, 0, 1, 2):
            s = Q(j, 64)
            D = 1+k*s
            moment = (1+2*s+3*s*s)*(D**4/4+D**5/(5*D))
            check(D > 0 and moment == D**4*(1+2*s+3*s*s)*Q(9, 20), "moment endpoints")
    print(f"PASS: {count} Taylor paths, {mixed} mixed-term omissions detected, {static} energy-only "
          f"checks, {maps} map separations and 85 boosted moments.")


def observation_bounds():
    """Signed first variations in the zero-based T20 chart, then energy moments."""
    from itertools import product
    from math import sin

    shifts = list(product((-1, 1), repeat=9))
    shifts += [tuple(int(i == j) for i in range(9)) for j in range(9)]
    ranks = (4, 8, 32, 128, 512)
    cases = sharp = cancellations = wrong_sign = 0
    for n in ranks:
        # Radial slope -3, odd intrinsic coefficients (+2,+2), (-2,-2),
        # spectral slope 3 at E=2, modulation (-2)*3. Only screen slopes scale.
        d = (n, -2*n, -3, 2+2*2, -2-2*2, 2*3, n, -n, -2*3)
        for v in shifts:
            total = sum(a*b for a, b in zip(v, d))
            screen = n*(v[0]-2*v[1]+v[6]-v[7])
            bound = 3*abs(v[2])+6*(abs(v[3])+abs(v[4])+abs(v[5])+abs(v[8]))
            residual = total-screen
            check(abs(residual) <= bound, "rank-independent response")
            sharp += int(bound == abs(residual) and bound > 0)
            # Redistribute a growing transverse term and reverse the residual.
            other_screen = screen+n
            other_total = other_screen-residual
            source_change = total-other_total
            check(abs(screen-other_screen-source_change) <= 2*bound, "signed tilt balance")
            wrong_sign += int(abs(screen-other_screen+source_change) > 2*bound)
            cases += 1
        # Two opposing angular derivatives can cancel exactly.
        check(d[0]+d[7] == 0 and d[0] != 0, "screen cancellation")
        cancellations += 1
        # For sin(n*x/s), fixed x gives zero intrinsic response. At x=s*theta
        # the transported derivative at theta=0 is n for every positive distance.
        h = 1/(n*4096)
        for distance in (Q(1, 3), Q(1), Q(7, 2)):
            def emitted(x, theta):
                return sin(n*x/distance)
            local = (emitted(0, h)-emitted(0, -h))/(2*h)
            carried = (emitted(distance*h, h)-emitted(-distance*h, -h))/(2*h)
            check(local == 0 and abs(carried/n-1) < 1e-6, "fixed and propagated direction")
        # For sin(k*x), the radial derivative at zero is k even when k/n² is small.
        for k in (1, n, n*n):
            step = 1/(4096*k)
            radial = (sin(k*step)-sin(-k*step))/(2*step)
            check(abs(radial/k-1) < 1e-6 and (radial > 3) == (k > 1), "radial slope")
        check(Q(1, n*n) < Q(n, n*n) < 1 and n > 3, "nearly transverse mode")
        # Central differences for a compactly tapered oscillatory spectrum.
        def spectrum(E):
            return max(0, 1-4*(E-1)**2)**2 * sin(n*(E-1))
        slope = (spectrum(1+h)-spectrum(1-h))/(2*h)
        check(abs(slope/n-1) < 1e-6 and spectrum(0.5) == spectrum(1.5) == 0,
              "bounded spectrum with growing response")
    check(cases == 2605 and sharp == 185 and cancellations == 5, "signed map counts")
    check(wrong_sign == 1465, "reversed source change")

    bands = 0
    for p in range(9):
        for a, b in ((Q(0), Q(1)), (Q(1, 2), Q(2)), (Q(3), Q(1))):
            moment = (b**(p+4)-a**(p+4))/(p+4)
            response = p*moment
            boundary = b**4*b**p-a**4*a**p
            check(response == boundary-4*moment and response != -4*moment, "band endpoints")
            bands += 1
        # E^p (1-E)^2 up to one, zero thereafter. Integrate the derivative directly.
        moment = sum(Q(c, p+i+4) for i, c in enumerate((1, -2, 1)))
        response = sum(Q((p+i)*c, p+i+4) for i, c in enumerate((1, -2, 1)))
        check(response == -4*moment and moment > 0, "full energy moment")
    print(f"PASS: {cases} signed observation and tilt checks, {sharp} sharp bounds, "
          f"{bands} finite bands and 9 compact spectra.")


def observer_kernel():
    """Independent checks of the observer prescription in v5 (H1) and (H2)."""
    from math import log

    def efficiency(s, r):
        return max(0, 1-r/s)

    def ratio_denominator(s, r):
        if not 0 <= r < s:
            raise ValueError("efficiency must be positive")
        return 1/efficiency(s, r)

    weights = rejected = projections = cutoffs = 0
    for s in (Q(1, 3), Q(1), Q(5, 2), Q(7)):
        for j in range(21):
            r = j*s/16
            w = efficiency(s, r)
            check(0 <= w <= 1 and (w > 0) == (r < s), "efficiency support")
            triangular = (s-r)/s if 0 < r <= s else 0
            check((triangular != w) == (r == 0), "T14 triangle boundary")
            if j == 0:
                check(w == 1, "observer endpoint")
            elif r <= s:
                check((1/r-1/s)*r == w, "potential kernel cancellation")
            try:
                inverse = ratio_denominator(s, r)
            except ValueError:
                check(r >= s, "foreground rejected")
                rejected += 1
            else:
                check(r < s and inverse*w == 1, "division at zero")
            weights += 1

        # For U(r,y) = r^p y^k plus any radial offset, integrate the two
        # powers of the kernel separately. A fourth-order centred stencil
        # is exact on these polynomials, even with a nonzero reference.
        for p in range(4):
            for k in range(1, 5):
                n = p+k
                for ref in (Q(-1), Q(0), Q(2, 3)):
                    def psi(x):
                        return -(x**k-ref**k)*(s**n/n-s**(n+1)/(s*(n+1)))
                    check(psi(ref) == 0, "reference value")
                    for x in (Q(-2), Q(0), Q(3, 2)):
                        h = Q(1, 11)
                        d = (psi(x-2*h)-8*psi(x-h)+8*psi(x+h)-psi(x+2*h))/(12*h)
                        # Twice integrate the projected spatial force from zero.
                        displacement = -k*x**(k-1)*s**(n+1)/(n*(n+1))
                        check(d == displacement/s, "angular normalisation or sign")
                        projections += 1
        # Unit offset has zero angular response but an unbounded raw integral.
        # For U(r,y)=r sin(y/r^2) at y=r*x the value is integrable after
        # weighting, while the formal derivative at x=0 has the same divergence.
        previous = 0
        for j in range(1, 25):
            eps = s/2**j
            raw = log(s/eps)-1+float(eps/s)
            check(abs(raw-previous-(log(2)-2**(-j))) < 1e-12 and raw > previous,
                  "observer cutoff increment")
            check((1/eps-1/s)*eps <= 1 and (1-eps/s)/eps == 1/eps-1/s,
                  "integrable values alone cannot control the derivative")
            previous = raw
            cutoffs += 1
    check((weights, rejected, projections, cutoffs) == (84, 20, 576, 96), "observer counts")
    print(f"PASS: observer checks, {weights} weights, {rejected} excluded denominators, "
          f"{projections} angular projections and {cutoffs} cutoffs.")


def foreground_weights():
    """Exact common-foreground tests for v5 Eq. (H3) and its footnote."""
    def weight(d, r):
        return max(Q(0), (d-r)/d)

    def ratio(s, b, r):
        if not 0 <= r < s <= b:
            raise ValueError("outside common foreground")
        return weight(b, r)/weight(s, r)

    def quad(f, s):
        # Simpson's rule integrates each polynomial of degree at most two exactly.
        return s*(f(Q(0))+4*f(s/2)+f(s))/6

    pairs = lenses = rejected = limits = wrong_range = 0
    for b in (Q(1, 7), Q(1), Q(5, 2), Q(31)):
        for x in (Q(1, 100), Q(1, 5), Q(1, 2), Q(4, 5), Q(999, 1000), Q(1)):
            s = x*b
            points = [j*s/32 for j in range(33)]
            ratios = [ratio(s, b, r) for r in points[:-1]]
            check(ratios[0] == 1, "observer normalisation")
            for r, value in zip(points[:-1], ratios):
                check(value == s*(b-r)/(b*(s-r)), "foreground ratio")
                lenses += 1
            try:
                ratio(s, b, s)
            except ValueError:
                rejected += 1
            else:
                raise ValueError("zero denominator accepted")
            peak = [r*weight(s, r) for r in points + [s+b]]
            check(max(peak) == s/4 and peak.count(s/4) == 1 and peak[16] == s/4,
                  "unique nearer peak")
            area, far = [quad(lambda r: weight(d, r), s) for d in (s, b)]
            moment, distant = [quad(lambda r: r*weight(d, r), s) for d in (s, b)]
            check(area == s/2 and moment == s*s/6 and min(area, moment) > 0,
                  "nearer denominators")
            check(far/area == ratios[16] == 2-x and distant/moment == 3-2*x,
                  "peak, area and first moment")
            if x == Q(1, 2):
                check(ratios[16] == Q(3, 2) and distant/moment == 2, "half distance")
            pairs += 1
            if s == b:
                check(all(q == 1 for q in ratios), "coincident limit")
                continue
            check(all(u < v for u, v in zip(ratios, ratios[1:])), "strict increase")
            check(weight(b, s) > 0 == weight(s, s), "endpoint obstruction")
            check(quad(lambda r: weight(b, r), b) != far and
                  quad(lambda r: r*weight(b, r), b) != distant, "wrong upper limit")
            wrong_range += 1
            for j in range(1, 17):
                gap = s/2**j
                q = ratio(s, b, s-gap)
                check(q == x+(1-x)*2**j and gap*q-s*(1-x) == x*gap,
                      "pole coefficient")
                limits += 1
    check((pairs, lenses, rejected, limits, wrong_range) == (24, 768, 24, 320, 20),
          "foreground counts")
    print(f"PASS: foreground checks, {pairs} screen pairs, {lenses} ratios, {rejected} "
          f"excluded endpoints, {limits} scaled limits, {wrong_range} range controls.")


def potential_split():
    """Compare direct H1 integrations with H4 on each interval, using rational arithmetic."""
    def moment(n, a, d):
        return (d**(n+1) - a**(n+1))/(n+1)

    def ray(n, a, d, screen):
        return moment(n, a, d)/screen - moment(n-1, a, d)

    profiles = cutoffs = 0
    for i in range(1, 9):
        s = Q(i, 3)
        for j in range(i, 10):
            b = Q(j, 3)
            for n in range(1, 5):
                for c, ref in [(Q(3, 2), Q(-1)), (Q(-2), Q(1, 3)), (Q(0), Q(0))]:
                    front = (1/b - 1/s)*moment(n, Q(0), s)
                    tail = ray(n, s, b, b)
                    direct = ray(n, Q(0), b, b) - ray(n, Q(0), s, s)
                    check(front == ray(n, Q(0), s, b) - ray(n, Q(0), s, s), "foreground only")
                    check(tail == ray(n, Q(0), b, b) - ray(n, Q(0), s, b), "tail only")
                    check((front == tail == 0) if s == b else (front < 0 and tail < 0),
                          "coincident screens or signed weights")
                    check(c*direct == -c*(b**n-s**n)/(n*(n+1)), "signed angular profile")
                    check((c-ref)*(front+tail) == c*direct-ref*direct, "fixed reference")
                    profiles += 1
                    for a in (s/8, s/2, s):
                        delta = ray(n, a, b, b) - ray(n, a, s, s)
                        check(c*delta == c*((1/b-1/s)*moment(n, a, s)+tail), "common cutoff")
                        check(delta-direct == (1/s-1/b)*moment(n, Q(0), a), "removed segment")
                        # The shared log(a) cancels for constant F. Check the rational remainder.
                        check((b-a)/b - (s-a)/s == a*(1/s-1/b), "constant remainder")
                        cutoffs += 1
    check((profiles, cutoffs) == (528, 1584), "potential counts")
    print(f"PASS: potential checks, {profiles} profiles and {cutoffs} shared cutoffs.")


def distributed_sky():
    """Independent exact quadrature for Paper 1 v5 Eq. (H5)."""
    def simpson(f, a, b):
        return (b-a)*(f(a) + 4*f((a+b)/2) + f(b))/6

    cases = zeros = shells = 0
    for b in (Q(1, 2), Q(1), Q(5, 3), Q(3)):
        for u in (Q(-3), Q(-1, 3), Q(0), Q(1, 2), Q(2)):
            for x in (Q(-2), Q(-1, 4), Q(0), Q(2, 3), Q(3)):
                def potential(s, y):
                    if not s:
                        return Q(0)
                    # Cancel r before sampling the observer endpoint in H1.
                    return simpson(lambda r: -(1-r/s)*r*u*y*y/2, Q(0), s)

                def shift(s):
                    # Centred difference is exact on quadratic profiles.
                    return potential(s, x+Q(1, 2)) - potential(s, x-Q(1, 2))

                common = shift(b)
                check(common == -u*x*b*b/6, "signed deflection")
                gap = simpson(lambda s: x+shift(s), Q(0), b) - b*(x+common)
                check(gap == u*x*b**3/9 and (gap == 0) == (u*x == 0), "H5 sign and zero set")
                zeros += gap == 0
                cases += 1
                for a in (b/3, b/2, b*7/8):
                    mean = simpson(lambda s: shift(s)-common, a, b)/(b-a)
                    bound = simpson(lambda s: abs(shift(s)-common), a, b)/(b-a)
                    check(abs(mean) <= bound <= abs(u*x)*b*(b-a)/3, "finite shell")
                    check(2*(x+shift(a)) - (x+common) - (x+common) == u*x*(b*b-a*a)/3,
                          "signed two-plane source")
                    shells += 1

    # With three atoms a shift at an empty plane has no effect. Opposite errors
    # can also cancel on contributing planes, so the support criterion is sufficient.
    check(sum(w*d for w, d in [(1, 0), (0, 7), (-2, 0)]) == 0, "empty plane")
    check(sum(w*d for w, d in [(1, 2), (-2, 1), (1, 0)]) == 0, "cancellation")
    check((cases, zeros, shells) == (100, 36, 300), "remapping counts")
    print(f"PASS: remapping checks, {cases} continuous cases including {zeros} zeros, "
          f"{shells} finite shells and {shells} signed plane pairs.")


def coherent_power():
    """Rational complex coordinates, keeping the two subtraction orders explicit."""
    def power(x, y):
        return x*x + y*y

    vals = [Q(-2), Q(-1, 3), Q(0), Q(1, 2), Q(1)]
    modes = omitted = pairs = flips = 0
    for x in vals:
        for y in vals:
            for a in vals:
                for b in vals:
                    X, Y = x+a, y+b
                    bias = power(X, Y)-power(x, y)
                    check(bias == 2*(x*a+y*b)+power(a, b), "additive mode error")
                    check(bias == -(2*(X*(-a)+Y*(-b))+power(-a, -b)), "H5 orientation")
                    omitted += bias != power(a, b)
                    modes += 1
    for t in (Q(1, 100), Q(1, 3), Q(1), Q(199, 100)):
        check((1-t)**2 < 1 < (1+t)**2, "unit mode signs")
    check((1-2)**2 == 1 and (1-3)**2 > 1, "negative-error threshold")
    # Rational points on the unit circle include quadrature and opposite phases.
    phases = [(1, 0), (0, 1), (-1, 0), (Q(3, 5), Q(4, 5)), (Q(5, 13), Q(-12, 13))]
    for c, d in phases:
        for e, f in phases:
            for A in vals:
                for B in vals:
                    def direct(t):
                        return power((A+t)*e, (A+t)*f) - power(A*c+t*e, A*d+t*f)
                    bias = direct(B)
                    check(bias == 2*A*B*(1-c*e-d*f), "inter-plane coherence")
                    check(direct(-B) == -bias, "fixed lens reversal")
                    check((bias == 0) == (A*B == 0 or (c, d) == (e, f)), "zero bias")
                    flips += bias != 0
                    pairs += 1
    check((modes, pairs, flips) == (625, 625, 320) and omitted > 0, "coherence counts")
    print(f"PASS: coherent checks, {modes} modes, {omitted} cross-term omissions detected, "
          f"{pairs} phase and amplitude cases, {flips} nonzero reversals.")


def shell_charts():
    """Check I1 in flat space using both Cartesian momentum and polar labels."""
    from itertools import product
    counts = Counter()
    # q = exp(rapidity), b = derivative of rapidity per unit coordinate time.
    # The unboosted energy E is dt/dλ along the fixed null ray.
    for q, mu, E, t, b in product((Q(1, 2), Q(1), Q(3, 2), Q(3)),
                                 (Q(-4, 5), Q(-1, 2), Q(0), Q(3, 5), Q(4, 5)),
                                 (Q(1, 3), Q(2)), (Q(0), Q(1, 2), Q(2)),
                                 (Q(-2), Q(0), Q(1), Q(3, 2))):
        c, s = (q+1/q)/2, (q-1/q)/2
        a = E*b
        # Differentiate the Lorentz matrix on the fixed Cartesian pair (E, E mu).
        W, P = E*(c-mu*s), E*(mu*c-s)
        dW, dP = E*(s-mu*c)*a, E*(mu*s-c)*a
        check(W > 0 and W**2-P**2 == E**2*(1-mu**2), "null transverse norm")
        check(c*W+s*P == E and s*W+c*P == E*mu, "physical inverse")
        # Independently use the energy and aberration rates for the same boost.
        y = P/W
        wdot, ydot = -a*y*W, -a*(1-y*y)
        check((wdot, y*wdot+W*ydot) == (dW, dP), "full affine lift")
        # f(t,W,y) = (1+t) W (1+2y). Its pullback uses W+2P.
        direct = E*(W+2*P)+(1+t)*(dW+2*dP)
        time = E*W*(1+2*y)
        energy = (1+t)*wdot*(1+2*y)
        angle = (1+t)*2*W*ydot
        check(direct == time+energy+angle, "mixed field on the shell")
        counts["cases"] += 1
        counts["energy"] += direct != time+angle
        counts["angle"] += direct != time+energy
        counts["frozen"] += direct != time
        if b == 0:
            check(direct == time, "constant boost")
            counts["constant"] += 1
    check(counts == dict(cases=480, energy=306, angle=360, frozen=360, constant=120),
          "affine lift and constant boost controls")
    print("PASS: shell chart checks", dict(counts))


def normalised_flow():
    """Differentiate in C labels before comparing with the N source in v5 I2."""
    from itertools import product
    counts = Counter()
    # q = exp(rapidity). On a flat ray the N energy E and cosine mu are constant.
    # The test field is (t + 2x)(E + p_x). Evaluate at t + 2x = 3.
    for q, mu, E, a in product((Q(1, 2), Q(1), Q(2), Q(3)),
                              (Q(-4, 5), Q(-1, 2), Q(-1, 3), Q(0), Q(1, 3), Q(1, 2), Q(4, 5)),
                              (Q(1, 3), Q(1), Q(2), Q(7, 2)), (Q(-2), Q(0), Q(3, 2))):
        c, s = (q+1/q)/2, (q-1/q)/2
        W, P = (c-mu*s)*E, (c*mu-s)*E
        y, D = P/W, W/E
        check(W > 0 and E*(1+mu) == q*W*(1+y), "energy and momentum pullback")
        # C-normalised rates, with a the rapidity rate in that parameter.
        dt, dx = c+s*y, s+c*y
        dq, dW, dy = a*q, -a*y*W, -a*(1-y*y)
        local = (dt+2*dx)*q*W*(1+y)
        local += 3*((dq*W+q*dW)*(1+y)+q*W*dy)
        source = (1+2*mu)*E*(1+mu)
        check(W*local == E*source and local == source/D, "normalised source")
        check((local == 0) == (source == 0), "homogeneous equation")
        hidden = D == 1 or source == 0
        check((local == source) == hidden, "omitted ratio")
        check((local == D*source) == hidden, "reversed ratio")
        check((local == source/(D*D)) == hidden, "second energy division")
        # Test both implications with a deliberately perturbed supplied source.
        for offset in (-1, 0, 2):
            given = source+offset
            check((local == given/D) == (given == source), "source equivalence")
            counts["supplied"] += 1
        counts["rates"] += 1
        counts["diagnostic"] += not hidden
        counts["zero"] += source == 0
        counts["equal"] += D == 1
        counts["equal_tilted"] += D == 1 and q != 1
    check(counts == dict(supplied=1008, rates=336, diagnostic=180, zero=48,
                         equal=120, equal_tilted=36), "normalised source controls")
    print("PASS: normalised checks", dict(counts))


def incoming_sky():
    """Solve for the same incoming point in two charts before comparing moments."""
    from itertools import product
    counts = Counter()

    def amplitude(x, mu):
        return (2+x*x)*(1+mu/2)

    def spectrum(E):
        return 1+E if 0 < E <= 1 else Q(0)

    def moment(limit, slope):
        return limit**4/4+slope*limit**5/5

    # Plane t=0 in N is t'+v x'=0 in C. The photon reaches (T,X).
    for q, T, X, mu in product((Q(1, 2), Q(1), Q(2), Q(3)), (Q(1), Q(5, 2)),
                                (Q(-2), Q(0), Q(3, 2)),
                                (Q(-1), Q(-3, 5), Q(-1, 4), Q(0), Q(1, 4), Q(3, 5), Q(1))):
        c, s = (q+1/q)/2, (q-1/q)/2
        D = c-mu*s
        m = (c*mu-s)/D
        t, x = c*T-s*X, c*X-s*T
        # Solve c*t0+s*(x+m*(t0-t))=0. The derivative is strictly positive.
        slope = c+s*m
        check(slope > 0 and slope*D == 1, "incoming transversality")
        t0 = -s*(x-m*t)/slope
        x0 = x+m*(t0-t)
        hit = c*x0+s*t0
        check(t0 < t and c*t0+s*x0 == 0 and hit == X-mu*T, "same emission event")
        counts["rays"] += 1
        counts["shifted"] += t0 != 0
        n, k = amplitude(X-mu*T, mu), amplitude(hit, (s+c*m)/slope)
        for E in (Q(1, 4), Q(1, 2), Q(1), Q(5, 4), Q(2)):
            W = D*E
            check(n*spectrum(E) == k*spectrum(slope*W), "distribution pullback")
            counts["samples"] += 1
            counts["wrong_energy"] += n*spectrum(E) != k*spectrum(W)
        fixed = n*moment(Q(1), Q(1))
        changed = k*moment(1/slope, slope)
        check(changed == D**4*fixed and changed/D**4 == fixed, "receiver brightness")
        check((changed != fixed) == (D != 1), "changed receiver control")
        counts["changed"] += changed != fixed
    # Classify section zeros on [0,2). Reject a tangent, a miss, a hit at
    # reception and two distinct transverse hits. Accept an initial hit.
    for roots, expected in [([], False), ([1, 1], False), ([2], False),
                            ([0, 1], False), ([0], True), ([1, 3], True)]:
        hits = [t for t in set(roots) if 0 <= t < 2 and roots.count(t) == 1]
        check((len(hits) == 1) == expected, "incoming section selection")
        counts["sections"] += 1
    check(counts == dict(rays=168, shifted=117, samples=840, wrong_energy=426,
                         changed=126, sections=6), "incoming sky controls")
    print("PASS: incoming checks", dict(counts))


def spatial_slots():
    """Exact tests in a boosted frame with metric diag(-1,1,1)."""
    from itertools import product
    from math import prod

    def add(*xs):
        return tuple(sum(col) for col in zip(*xs))

    def scale(a, x):
        return tuple(a*z for z in x)

    def dot(x, y):
        return -x[0]*y[0]+x[1]*y[1]+x[2]*y[2]

    # Frame columns vary as I + lambda Gamma at the event.
    def gamma(x):
        return (x[0]+2*x[1], x[2]-x[0], 2*x[2]+x[1])

    def dg(x, y):
        return dot(gamma(x), y)+dot(x, gamma(y))

    counts = Counter()
    zero = (0, 0, 0)
    for q in (Q(1, 2), Q(1), Q(2), Q(3)):
        c, s = (q+1/q)/2, (q-1/q)/2
        u, r, b = (c, s, 0), (s, c, 0), (0, 0, 1)

        def project(x):
            return add(x, scale(dot(u, x), u))

        check(dot(u, u) == -1 and project(u) == zero, "timelike sign")
        for w in product((-1, 0, 1), repeat=3):
            y = project(w)
            check(dot(u, y) == 0 and project(y) == y, "spatial output")
            check(dot(y, y) == dot(w, w)+dot(u, w)**2 and
                  (dot(y, y) > 0) == (y != zero), "rest metric")
            # Derivative with respect to rapidity, with w held fixed.
            delta = add(scale(dot(r, w), u), scale(dot(u, w), r))
            check(project(delta) == scale(dot(u, w), r), "observer variation")
            counts["vectors"] += 1
            counts["frozen"] += project(delta) != zero
        # A separable tensor nonzero on u and r before projection.
        # Put u in the derivative slot and then in each free slot.
        for rank in range(1, 7):
            for i in range(rank):
                args = [r]*rank
                args[i] = u
                vals = [dot(add(u, r), project(x)) for x in args]
                check(prod(vals) == 0, "temporal argument in projected tensor")
                vals[i] = dot(add(u, r), args[i])
                check(prod(vals) != 0, "omitted slot went undetected")
                counts["slots"] += 1

        for (mu, nu), E, H, (A, S, R) in product(
                ((Q(1), Q(0)), (Q(0), Q(1)), (Q(3, 5), Q(4, 5)), (Q(-4, 5), Q(3, 5))),
                (Q(1, 2), Q(1), Q(3)), (Q(-1), Q(0), Q(2)),
                ((0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 0, 2), (1, -1, 2))):
            e = add(scale(mu, r), scale(nu, b))
            X = add(u, e)
            p = scale(E, X)
            # Spatial gradient with diagonal shear (S,-S) and skew rotation R.
            K = scale(E, add(scale(A+H*mu+S*mu-R*nu, r), scale(H*nu-S*nu+R*mu, b)))
            du, dp = add(K, scale(-1, gamma(u))), scale(-1, gamma(p))
            dE = -(dg(u, p)+dot(du, p)+dot(u, dp))
            Z = H+A*mu+S*(mu**2-nu**2)
            check(dot(u, K) == dot(p, p) == 0 and dE == -E**2*Z, "measured energy")
            # Quotient rule for X=p/E, then e=X-u, in this varying frame.
            dX = add(scale(1/E, dp), scale(-dE/E**2, p))
            de = add(dX, scale(-1, du))
            check(dg(u, e)+dot(du, e)+dot(u, de) == 0, "differentiated orthogonality")
            cov = add(de, gamma(e))
            check(dot(u, cov) == -dot(K, e) == dE/E, "affine D4 coefficient")
            check(dot(u, project(cov)) == 0, "temporal output survived")
            normal = scale(1/E, add(dX, gamma(X)))
            check(normal == scale(Z, X) and dot(u, normal) == -Z, "normalised tangent")
            counts["rays"] += 1
            counts["lost_connection"] += dot(u, de) != dE/E
            counts["lost_energy"] += dE/E != -Z
            counts["lost_sign"] += Z != 0
    check(counts == dict(vectors=108, frozen=90, slots=84, rays=720, lost_connection=675,
                         lost_energy=376, lost_sign=564), "spatial projection controls")
    print("PASS: spatial checks", dict(counts))


def energy_ratio():
    """Test I3 from two varying boosts, including drift of the N direction."""
    from itertools import product

    def boost(q):
        return (q+1/q)/2, (q-1/q)/2

    counts = Counter()
    speeds = (Q(1, 2), Q(1), Q(2), Q(3))
    rates = (Q(-2), Q(0), Q(3, 2))
    for qc, qn, ac, an, mu in product(speeds, speeds, rates, rates,
                                       (Q(-1), Q(-3, 5), Q(-1, 4), Q(0), Q(1, 4), Q(3, 5), Q(1))):
        # q = exp(rapidity), a = d(rapidity)/dt in the common inertial frame.
        cc, sc = boost(qc)
        cn, sn = boost(qn)
        wc, wn = cc-sc*mu, cn-sn*mu
        mc, mn = (cc*mu-sc)/wc, (cn*mu-sn)/wn
        check(wc > 0 and wn > 0, "positive readings")
        # Compute D independently from the relative boost and the N direction.
        c, s = boost(qc/qn)
        D = c-s*mn
        check(D == wc/wn and mc == (c*mn-s)/D, "direction pullback")
        drift = -an*(1-mn**2)
        fixed = (ac-an)*(s-c*mn)
        dD = fixed-s*drift
        lhs = dD/(D*wc)
        for E in (Q(1, 3), Q(1), Q(7, 2)):
            EC, EN = E*wc, E*wn
            # dp/dlambda = 0 and dt/dlambda = E. Differentiate each reading.
            dC, dN = E**2*ac*(sc-cc*mu), E**2*an*(sn-cn*mu)
            zC, zN = -dC/EC**2, -dN/EN**2
            check(EC/EN == D and lhs == (dC/EC-dN/EN)/EC, "affine comparison")
            check(lhs == -zC+zN/D and D*lhs == -D*zC+zN, "I3 and ratio rate")
            check((lhs == 0) == (zN == D*zC), "balance of redshift rates")
            counts["energies"] += 1
        counts["rays"] += 1
        if qc == qn and ac == an:
            check(D == 1 and lhs == 0, "identical threadings")
            counts["same"] += 1
        counts["crossing"] += D == 1 and lhs != 0
        counts["omitted"] += lhs != -zC+zN
        counts["reversed"] += lhs != -zC+D*zN
        counts["frozen"] += lhs != fixed/(D*wc)
        counts["unequal"] += D != 1 and zC != zN and zN != 0
    check(counts == dict(energies=3024, rays=1008, same=84, crossing=166, omitted=438,
                         reversed=438, frozen=360, unequal=434), "moving-frame sample")
    print("PASS: energy ratio checks", dict(counts))


def transport_moment():
    """Integrate the microscopic residual of moving compact spectra exactly."""
    from itertools import product
    from math import comb, factorial

    def integrate(k, m, R, b, r, z, u):
        # At the event f=A*x^k*(1-x)^m on [0,R], x=E/R, A=1.
        # b=dA/ds, r=d(log R)/ds. The energy cutoff u*R is held fixed.
        B = stream = vertical = residual = Q(0)
        for j in range(m+1):
            n = k+j
            term = (-1)**j*comb(m, j)*R**4*u**(4+n)/(4+n)
            B += term
            stream += (b-n*r)*term
            vertical += n*term
            residual += (b-n*r-z*n)*term
        edge = R**4*u**(4+k)*(1-u)**m
        check(vertical == edge-4*B, "finite energy boundary")
        check(residual == stream+4*z*B-z*edge, "vertical sign")
        return B, residual, z*edge

    counts = Counter()
    for k, m, R, D, b, r, zn, zc in product(
            (0, 2, 5), (2, 4), (Q(1), Q(3, 2)), (Q(1, 2), Q(1), Q(2)),
            (Q(-2), Q(0), Q(1)), (Q(-1), Q(0)), (Q(0), Q(1)), (Q(0), Q(1, 2), Q(2))):
        # Change the clock for A and R and differentiate the moving C scale D*R.
        bc, rc = b/D, (r+zn)/D-zc
        bn, hn, _ = integrate(k, m, R, b, r, zn, Q(1))
        B, h, _ = integrate(k, m, D*R, bc, rc, zc, Q(1))
        check(bn == R**4*factorial(k+3)*factorial(m)/factorial(k+m+4), "beta integral")
        check(hn == (b+4*(r+zn))*bn, "independent moment rate")
        check(B == D**4*bn and h == D**3*hn and (h == 0) == (hn == 0), "I4")
        counts["pairs"] += 1
        counts["zero"] += hn == 0
        counts["quartic"] += h != D**4*hn
        counts["constant"] += D != 1 and zn == D*zc and hn != 0
        counts["missing_rate"] += h != integrate(k, m, D*R, bc, r/D, zc, Q(1))[1]
        _, cut, flux = integrate(k, m, D*R, bc, rc, zc, Q(1, 2))
        counts["boundary"] += cut != cut+flux
    check(counts == dict(pairs=1296, zero=216, quartic=720, constant=240,
                         missing_rate=936, boundary=864), "bolometric sample")
    print("PASS: transport moment checks", dict(counts))


def boost_projection():
    # Independent axial calculation. Build Legendre polynomials in powers
    # of the direction cosine, differentiate and integrate their products.
    from math import factorial

    @cache
    def mode(n):
        return {n-2*i: Q((-1)**i*factorial(2*n-2*i),
                         2**n*factorial(i)*factorial(n-i)*factorial(n-2*i))
                for i in range(n//2+1)}

    @cache
    def project(n, l, k):
        response = defaultdict(Q)
        for j, value in mode(n).items():
            if j:
                response[j-1] += j*value
            response[j+1] -= (j+k)*value
        return (2*l+1)*sum(x*y/Q(i+j+1) for i, x in response.items()
                           for j, y in mode(l).items() if (i+j) % 2 == 0)

    counts = Counter()
    for n in range(13):
        for l in range(14):
            for k in (0, 4):
                # Unit-pole raising has the additional factor l/(2l-1).
                expected = (-(l-1+k)*Q(l, 2*l-1) if l == n+1 else
                            (l+2-k)*Q(l+1, 2*l+3) if n == l+1 else 0)
                check(project(n, l, k) == expected, "angular and bolometric neighbours")
                counts["readings"] += 1
                counts["non_neighbours"] += abs(l-n) != 1
                counts["modulated"] += k == 4 and project(n, l, k) != project(n, l, 0)
    check(project(0, 1, 0) == 0 and project(0, 1, 4) == -4
          and project(2, 1, 0) == Q(6, 5) and project(2, 1, 4) == Q(-2, 5), "dipoles")
    check(project(3, 2, 0) == Q(12, 7) and project(3, 2, 4) == 0, "octupole cancellation")
    for v in map(Q, (-2, -1, 0, 1, 2)):
        for d in (Q(-3, 7), Q(0), Q(5, 9)):
            difference = v*((d-v)*project(1, 2, 0)-d*project(1, 2, 0))
            check(difference == Q(2, 3)*v**2, "positive velocity-square quadrupole")
            counts["changed_dipoles"] += difference != 0
    for cutoff in range(1, 12):
        for k in (0, 4):
            for l in range(cutoff+1):
                full = sum((-1)**n*project(n, l, k) for n in range(13))
                cut = sum((-1)**n*project(n, l, k) for n in range(cutoff+1))
                check(full-cut == (-1)**(cutoff+1)*project(cutoff+1, l, k), "cutoff loss")
                counts["cutoffs"] += 1
                counts["lost"] += full != cut
    check(project(4, 3, 0) == Q(20, 9) and project(4, 3, 4) == Q(4, 9), "rank four to three")
    check(counts == dict(readings=364, non_neighbours=314, modulated=25, changed_dipoles=12,
                         cutoffs=154, lost=21), "boost projection controls")
    print("PASS: boost projection checks", dict(counts))


def lift_cancellation():
    # Exact boosts in a time, radial and transverse triad. In the N frame
    # the ray has a nonzero angular rate t*a and redshift H. Rapidities
    # vary independently along X at rate t*l. Derivatives below vary t.
    from itertools import product

    def dot(x, y):
        return -x[0]*y[0] + x[1]*y[1] + x[2]*y[2]

    def scale(a, x):
        return tuple(a*z for z in x)

    def add(*xs):
        return tuple(map(sum, zip(*xs)))

    def slope(v):
        # Seven equally spaced nodes, exact through degree six.
        return Q(8, 60)*sum(w*(v[i]-v[-i]) for i, w in enumerate((0, 45, -9, 1)))

    u, e, y, X = (1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 0)
    axes = [(1, 0), (0, 1), (Q(3, 5), Q(4, 5)), (Q(-4, 5), Q(3, 5))]
    counts = Counter()
    for (mu, nu), H, m, l, a in product(axes, (-2, 0, 3), (-1, 0, 1), (-3, 0, 2), (-1, 0, 2)):
        n = (0, mu, nu)
        lift, vertical, red, log_rate = {}, {}, {}, {}
        for i in range(-3, 4):
            t = Q(i, 8)
            q = t*m/2
            B = 1-q*q
            c, s = (1+q*q)/B, 2*q/B
            U = add(scale(c, u), scale(s, n))
            KN = scale(t*a, y)
            k = add(scale(H, e), KN)
            # L = covariant derivative of U along the N-normalised tangent.
            L = add(scale(c, k), scale(s*dot(k, n), u), scale(t*l*s, u), scale(t*l*c, n))
            D = -dot(X, U)
            E = add(scale(1/D, X), scale(-1, U))
            check(D > 0 and dot(U, L) == dot(U, E) == 0, "boosted direction")
            ZC = dot(E, L)/D
            KC = add(scale(1/D, L), scale(-ZC, E))
            check(dot(U, KC) == dot(E, KC) == 0, "target screen")
            # Horizontal X rate and finite vertical Jacobian, computed separately.
            A = add(k, scale(H, u))
            dD = -dot(A, U)-dot(X, L)
            R = add(scale(1/D, A), scale(-dD/D**2, X), scale(-1, L))
            Z = add(R, scale(dot(U, R), U))
            push = add(scale(1/D, KN), scale(dot(KN, U)/D**2, X))
            check(add(Z, scale(-1, push), scale(D, KC)) == (0, 0, 0), "full angular balance")
            counts["samples"] += 1
            counts["fibre"] += push != KN
            # D >= 1/3, |D-1| <= 2|t| and |sinh(rapidity)| <= 2|t|.
            # Apply these bounds to each term in the vertical Jacobian.
            check(D >= Q(1, 3) and abs(D-1) <= 2*abs(t) and abs(s) <= 2*abs(t),
                  "finite boost bounds")
            error = max(abs(r-k0) for r, k0 in zip(push, KN))
            check(error <= 24*abs(a)*t**2 and abs(t)*error <= 24*abs(a)*abs(t)**3,
                  "fibre error and first-order anisotropy")
            counts["double"] += Z != (0, 0, 0)
            # Along the geodesic the tangent rate is H X instead of A.
            rd = (H*D - dot(X, L))/D
            check(rd == H-D*ZC, "logarithmic Doppler rate")
            counts["wrong_path"] += rd != dD/D
            # Clear the rational denominators. At t=0 all four readings
            # vanish and each clearing factor equals one.
            lift[i] = B**2*D*Z[2]
            vertical[i] = B**2*D*(D*KC[2]-push[2])
            red[i] = B**2*D**2*(ZC-H)
            log_rate[i] = B*D*rd
        change = l+H*m
        check(slope(lift) == -change*nu and slope(vertical) == change*nu, "one shift")
        check(slope(red) == change*mu and slope(log_rate) == -l*mu, "redshift and Doppler")
        counts["families"] += 1
        counts["double_linear"] += slope(lift) != 0
        counts["missing_Hw"] += slope(red) != l*mu
        counts["constant"] += l == 0 and slope(red) != 0
        counts["varying"] += slope(log_rate) != 0
    check(counts == dict(samples=2268, fibre=864, double=1452, wrong_path=648, families=324,
                         double_linear=180, missing_Hw=108, constant=36, varying=162),
          "lift cancellation controls")
    print("PASS: lift cancellation checks", dict(counts))


def horizontal_lift():
    # Minkowski frame (u,e,y), with the boost axis n = mu e + nu y.
    # Differentiate the rapidity along X at rate t*l. t varies the tilt.
    from itertools import product

    def scale(a, v):
        return tuple(a*x for x in v)

    def add(*vs):
        return tuple(map(sum, zip(*vs)))

    def dot(x, y):
        return -x[0]*y[0] + x[1]*y[1] + x[2]*y[2]

    def connection(x, v):
        return scale(x[0], (0, -v[2], v[1]))

    def slope(values):
        # Exact on polynomials of degree <= 6 at spacing 1/8.
        return Q(8, 60)*sum(w*(values[i]-values[-i])
                            for i, w in enumerate((0, 45, -9, 1)))

    axes = [(1, 0), (0, 1), (Q(3, 5), Q(4, 5)), (Q(-4, 5), Q(3, 5))]
    u, e, X = (1, 0, 0), (0, 1, 0), (1, 1, 0)
    counts = Counter()
    for (mu, nu), H, m, l in product(axes, (-2, 0, 3), (-1, 0, 1), (-3, 0, 2)):
        n = (0, mu, nu)
        exact, frozen = {}, {}
        for i in range(-3, 4):
            t = Q(i, 8)
            q = t*m/2
            B = 1-q*q
            c, s = (1+q*q)/B, 2*q/B
            U = add(scale(c, u), scale(s, n))
            L = add(scale(c*H, e), scale(s*H*mu, u), scale(t*l*s, u), scale(t*l*c, n))
            D = -dot(U, X)
            Y = scale(1/D, X)
            E = add(Y, scale(-1, U))
            check(dot(U, U) == -1 and dot(U, L) == dot(U, E) == 0
                  and dot(E, E) == 1 and D > 0, "boost frame")
            dD = H*D - dot(X, L)
            R = add(scale(H/D - dD/D**2, X), scale(-1, L))
            Z = add(R, scale(dot(U, R), U))
            check(dot(U, Z) == dot(E, Z) == 0, "CDM angular tangent")
            target = add(scale(dot(L, E)/D, U), scale(-1, connection(Y, E)))
            source = add(R, scale(-1, connection(X, E)))
            check(add(scale(D, target), Z) == source, "horizontal chart split")
            counts["samples"] += 1
            counts["lost_connection"] += add(scale(D, target), Z) != R
            counts["lost_ratio"] += add(target, Z) != source
            # Clear B times the numerator of D. Both are one at coincidence.
            # The transverse component vanishes there. Including the varying
            # angular probe (1+t) gives a numerator of degree at most six.
            weight = (1+t)*B**2*D
            exact[i], frozen[i] = weight*Z[2], weight*R[2]
        expected = -(l + H*m)*nu
        check(exact[0] == frozen[0] == 0 and slope(exact) == expected
              and slope(frozen) == -l*nu, "moving screen sign and expansion")
        counts["families"] += 1
        counts["frozen"] += slope(frozen) != expected
        counts["expansion_only"] += l == 0 and expected != 0
        counts["reversed"] += -slope(exact) != expected
    check(counts == dict(samples=756, lost_connection=756, lost_ratio=432,
                         families=108, frozen=36, expansion_only=12, reversed=60),
          "horizontal lift controls")
    print("PASS: horizontal lift checks", dict(counts))


def tilt_derivative():
    """Compare the derivative to exact finite transformations before projecting."""
    from itertools import product
    from math import comb

    def mul(A, B):
        return [[sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]

    def power(a, b, n):
        return [comb(n, j)*a**(n-j)*b**j for j in range(n+1)]

    def conv(p, q):
        r = [0]*(len(p)+len(q)-1)
        for i, a in enumerate(p):
            for j, b in enumerate(q):
                r[i+j] += a*b
        return r

    counts = Counter()
    # Inverse aberration fixes the C direction mu. With exp(rapidity)=1+t,
    # the transformed monomial is [2(1+t)]^k P^n / Q^(n+k).
    for mu, n, k in product((Q(-1), Q(-3, 5), Q(-1, 3), Q(0), Q(1, 3), Q(3, 5), Q(1)),
                            range(7), (3, 4)):
        def poly_pow(p, m):
            v = [1]
            for _ in range(m):
                v = conv(v, p)
            return v
        p = [2*mu, 2*(1+mu), 1+mu]
        q = [Q(2), 2*(1+mu), 1+mu]
        top = conv(power(2, 2, k), poly_pow(p, n))
        bottom = poly_pow(q, n+k)
        rate = (top[1]*bottom[0]-top[0]*bottom[1])/bottom[0]**2
        angle = n*mu**(n-1)*(1-mu**2) if n else Q(0)
        check(top[0] == mu**n*bottom[0] and rate == angle-k*mu**(n+1), "inverse aberration")
        counts["labels"] += 1
        counts["forward_sign"] += rate != -angle-k*mu**(n+1)

    # U=I+tG with G^2=0. D is diagonal. Form each exact rational entry of
    # D^3 U H U^-1 D^-4 and remove its constant and linear Taylor polynomial.
    for w, H, G in product(product((-1, 0, 1), repeat=2),
                           ([[1, 0], [0, 1]], [[0, 1], [0, 0]], [[0, 0], [1, 0]],
                            [[1, -2], [3, 1]], [[2, 1], [-1, 0]]),
                           ([[0, 0], [0, 0]], [[0, 1], [0, 0]], [[0, 0], [-2, 0]],
                            [[1, -1], [1, -1]])):
        check(mul(G, G) == [[0, 0], [0, 0]], "inverse pullback")
        B = [[G[i][j] - (4*w[i] if i == j else 0) for j in range(2)] for i in range(2)]
        for i, j in product(range(2), repeat=2):
            hij = H[i][j]
            bracket = mul(B, H)[i][j]-mul(H, B)[i][j]
            predicted = bracket+w[i]*hij
            middle = [hij, mul(G, H)[i][j]-mul(H, G)[i][j], -mul(mul(G, H), G)[i][j]]
            top = conv(power(1, -w[i], 3), middle)
            bottom = power(1, -w[j], 4)
            delta = [a-b for a, b in zip(top, conv([hij, predicted], bottom))]
            check(delta[:2] == [0, 0], "linear commutator coefficient")
            counts["entries"] += 1
            counts["reversed"] += bracket != 0
            counts["omitted"] += w[i]*hij != 0
            counts["wrong_side"] += w[i]*hij != hij*w[j]
            # |1-t*w_j| >= 3/4 throughout this interval.
            bound = sum(abs(x) for x in delta[2:])*Q(4, 3)**4
            for t in (Q(-1, 4), Q(-1, 16), Q(1, 16), Q(1, 4)):
                exact = sum(a*t**k for k, a in enumerate(top))/(1-t*w[j])**4
                check(abs(exact-hij-t*predicted) <= bound*t*t, "fixed component remainder")
                counts["remainders"] += 1
    check(counts == dict(labels=98, forward_sign=50, entries=720, reversed=324, omitted=264,
                         wrong_side=144, remainders=2880), "fixed-rank tilt checks")
    print("PASS: tilt derivative checks", dict(counts))


def figure():
    from xml.etree import ElementTree
    released = (ROOT / "history/Programme-I-figure.md").read_text(encoding="utf-8")
    edges = set(re.findall(r"    (C[1-8]) --> (C[1-8])", released))
    svg = ElementTree.parse(ROOT / "figures/claims.svg")
    paths = {p.get("id"): p.get("d") for p in svg.iterfind(".//{*}path[@id]")}
    check(len(edges) == 9 and set(paths) == {a+"-"+b for a, b in edges} | {"C2-C9", "C4-C10"},
          "Cumulative figure connections")
    check(paths["C2-C9"] == "M634.5 196 V401.5", "Vertical transport arrow")
    for i in range(1, 11):
        node = svg.find(f".//{{*}}g[@id='C{i}']")
        box = node.find("{*}rect")
        check(box.get("rx") is None and box.get("ry") is None, "Square claim corners")
        if i <= 8:
            check(box.get("stroke") == "#18713c" and box.get("stroke-dasharray") is None,
                  "Certified claim")
        else:
            check(box.get("stroke") == "#18713c" and box.get("stroke-width") == "2"
                  and box.get("stroke-dasharray") is None
                  and node.find("{*}title").text.endswith("· certified"), f"Certified claim C{i}")


def equation_numbers(field):
    """Read the numbered anchors in either edition's certificate table."""
    result = set()
    for item in re.split(r"[,;] ?", field):
        m = re.fullmatch(r"([A-Z]?)(\d+)(?:–([A-Z]?)(\d+))?", item)
        if m:
            prefix, first, end_prefix, last = m.groups()
            check(last is None or end_prefix == prefix and int(first) <= int(last), item)
            result.update(prefix + str(i) for i in range(int(first), int(last or first)+1))
    return result


def references(readme, audit):
    """Keep the two principal-anchor maps distinct, including unlabelled rows."""
    eqs = read(DATA / "equations.csv")
    pairs = {x["v4 equation"]: x["v5 equation"] for x in eqs if x["v4 equation"]}
    added = {x["v5 equation"] for x in eqs if not x["v4 equation"]}
    check(len(pairs) == 101 and len(eqs) == len(set(pairs.values()) | added) == 116,
          "edition inventories")
    check(added == {p + str(n) for p, end in (("H", 5), ("I", 10))
                    for n in range(1, end+1)}, "new v5 equations")
    labels = {x["Label"]: (x["v4 ref"], x["v5 ref"]) for x in read(DATA / "labels.csv")}
    check(labels["sec:residue"] == ("V H", "V G") and
          labels["eq:curvop"] == ("61", "50") and pairs["50"] == "J10", "moved anchors")
    for version, manuscript in (("v4", "1.1.6"), ("v5", "1.2.5")):
        check(f"arXiv {version} (manuscript v{manuscript})" in readme
              and f"9912072{version}]" in readme, "edition key")
    check("v4 Eq. (40)" in readme and "v5 Eq. (40)" in readme and
          "v4 Eq. (50) is v5 Eq. (J10)" in audit and
          "v4 Eq. (61), now v5 Eq. (50)" in audit, "cross-edition examples")
    body = readme.split("## Full certificate-group map\n")[-1].split("## Scientific boundary")[0]
    maps = body.split("### Programme II — Certificate groups\n")
    check(len(maps) == 2, "expected both certificate tables")
    groups = {x["group"]: x["claims"].split() for x in read(ROOT / "certificate-groups.csv")}
    for version, block in zip(("v4", "v5"), maps):
        check(f"| Group | Claims | {version} Equations / tables |" in block, version)
    def indexed(block):
        entries = {}
        for name, claims, field, status in table(block, 4):
            if name.startswith("T"):
                check(name in groups and name not in entries, name)
                entries[name] = (claims.split(), field, status)
        check(entries.keys() == groups.keys(), "missing group")
        return entries
    inherited, extension_block = maps[1].split("**New certificate groups · v5.**")
    v4, v5 = indexed(maps[0]), indexed(inherited)
    check("| Group | Claims | v5 Equations / tables | Current status |" in extension_block,
          "Extension table headings")
    check("/verification.json" not in extension_block, "Keep module evidence in Verification")
    verification = readme.split("### Verification evidence\n")[1].split("## Full certificate-group map")[0]
    reports = {row["axiom_report"].replace("axioms.json", "verification.json")
               for row in read(ROOT / "theorem-map.csv")
               if row["paper_version"] == "v1.2.5-arxiv" and row["proof_status"].startswith("LEAN BUILD PASS")}
    check(all(verification.count("](" + path + ")") == 1 for path in reports),
          "Each verified Programme II module must have one build link in Verification")
    for name, (_, _, status) in v5.items():
        check(status.startswith("**CERTIFIED** · [") and
              f"](CONTRACTS.md#{name.lower()}--" in status, name + " linked description")
    for name, claims in groups.items():
        check(v4[name][0] == claims == v5[name][0], name + " claims")
        check(v4[name][2].startswith("Certified ") and v5[name][2].startswith("**CERTIFIED**"),
              name + " inherited status")
        old = equation_numbers(v4[name][1])
        new = equation_numbers(v5[name][1])
        check(old <= pairs.keys() and {pairs[k] for k in old} == new,
              name + " equation correspondence")
    check("§V H" in v4["T20"][1] and "Sec. V G" in v5["T20"][1], "residual section")
    check("Tab. III" in v5["T01"][1] and "Tab. I" in v5["T04"][1]
          and "Tabs. II and IV" in v5["T20"][1], "table anchors")

    register = read(DATA / "v1.2.5-groups.csv")
    check([r["group"] for r in register] == [f"T{i}" for i in range(21, 31)], "v5 groups")
    extensions = [r for r in table(extension_block, 4) if r[0].startswith(("T", "[T"))]
    expected = []
    owner = {}
    doc = (ROOT / "PROOF-ORDER.md").read_text(encoding="utf-8")
    graph = {name: words(deps) for name, deps, *_ in table(doc, 5)}
    contracts = (ROOT / "CONTRACTS.md").read_text(encoding="utf-8")
    for row in register:
        g, refs, title = row["group"], row["v5_references"], row["title"]
        status = {"T21": "CERTIFIED", "T22": "CERTIFIED", "T23": "CERTIFIED", "T24": "CERTIFIED",
                  "T25": "CERTIFIED", "T26": "CERTIFIED", "T27": "CERTIFIED",
                  "T28": "CERTIFIED", "T29": "CERTIFIED", "T30": "CERTIFIED"}.get(g, "OPEN")
        expected.append([g, row["related_claims"], refs,
                         f"**{status}** · [{title}](CONTRACTS.md#{g.lower()})"])
        check(row["status"] == status and
              f"#### {g}\n\n**{title} · {status}.** " + row["obligation"] in contracts, g + " contract")
        other = {s.split(". ")[1] for s in refs.split(", ") if ". " in s}
        anchors = {labels[k][1] for k in words(row["labels"])}
        if g == "T30":
            # J3 and J4 share the align environment with J2 and J5.
            block = [(q["v4 equation"], q["v5 equation"], q["v5 labels"]) for q in eqs
                     if q["v5 opening line"] == "2403"]
            check(block == [("42", "J2", "eq:c1"), ("43", "J3", ""),
                            ("44", "J4", ""), ("45", "J5", "eq:c4")], "App. J aligned rows")
            anchors.update(number for _, number, key in block if not key)
        check(anchors == equation_numbers(refs) | other,
              g + " v5 anchors")
        for m in words(row["modules"]):
            check(m in graph and m not in owner, m + " ownership")
            owner[m] = g
    check(expected == extensions, "v5 extension table")
    for row in register:
        g = row["group"]
        needed = {owner[d] for m in words(row["modules"]) for d in graph[m] if owner[d] != g}
        check(needed == words(row["needs"]), g + " dependencies")
    current = readme.split("## Current situation")[1].split("## Future situation")[0]
    for module in ("FiniteVelocity", "LowVelocity", "SkyTails", "BrightnessMean", "ThomsonGain", "DensitySource",
                   "CollisionRanks", "TimeEnergy", "ObservationBounds", "ObserverKernel", "ForegroundWeights", "PotentialSplit",
                   "DistributedSky", "CoherentPower", "ShellCharts", "NormalisedFlow", "IncomingSky", "SpatialSlots", "EnergyRatio", "TransportMoment", "TiltDerivative", "HorizontalLift", "LiftCancellation", "BoostProjection", "SmallRanks", "TracePairs", "AxisProducts"):
        check(f"](CMBLean/{module}.lean" in current, module + " proof summary")
    c1 = readme.split("#### v5 C1\n")[1].split("\n#### ")[0]
    check("**Certified — T29 · Low CDM ranks.**" in c1 and "CMBLean/SmallRanks.lean#L" in c1
          and "28/495" in c1 and "226/495" in c1 and "T29 is CERTIFIED" in current
          and "**Programme II remains in development.**" in current,
          "Low CDM ranks and programme status")
    check("**Proved — T30 · TracePairs.**" in c1 and "CMBLean/TracePairs.lean#L" in c1
          and "2(2m-1)" in c1 and "2n+3" in c1 and "T30 is CERTIFIED" in current
          and "AxisProducts" in current and "**Certified — T30 · Aligned contractions.**" in c1
          and "CMBLean/AxisProducts.lean#L" in c1 and "(J3)" in c1 and "(J4)" in c1
          and "1/16" in c1 and "perpendicular" in c1, "Trace count and aligned products")
    c5 = readme.split("#### v5 C5\n")[1].split("\n#### ")[0]
    check("**T23 · CERTIFIED" in c5 and "**Proved — ObservationBounds." in c5
          and "CMBLean/TimeEnergy.lean#L" in c5 and "CMBLean/ObservationBounds.lean#L" in c5
          and c5.count("```math") >= 3,
          "C5 background and observation proofs")
    for claim, refs in (("C9", ("(I1)", "(I2)", "(I4)")), ("C10", ("(H4)", "(H5)"))):
        entry = readme.split("#### v5 " + claim + "\n")[1].split("\n#### ")[0].split("\n---")[0]
        check(entry.count("```math") >= 2 and all(r in entry for r in refs)
              and "**Physics." in entry and "**Proved" in entry
              and "**Scope." in entry,
              claim + " physics, equations and proof scope")
        if claim == "C9":
            check("**Proved — T26 · ShellCharts." in entry
                  and "CMBLean/ShellCharts.lean#L" in entry
                  and "**Proved — T26 · NormalisedFlow." in entry
                  and "CMBLean/NormalisedFlow.lean#L" in entry
                  and "IncomingSky" in entry and "normalised source" in entry
                  and "**Proved — T26 · IncomingSky." in entry
                  and "CMBLean/IncomingSky.lean#L" in entry
                  and "T26 is CERTIFIED" in current and "T21–T30 are CERTIFIED" in readme
                  and "**Proved — T27 · SpatialSlots." in entry
                  and "CMBLean/SpatialSlots.lean#L" in entry
                  and "**Proved — T27 · EnergyRatio." in entry
                  and "CMBLean/EnergyRatio.lean#L" in entry
                  and "**Proved — T27 · TransportMoment." in entry
                  and "CMBLean/TransportMoment.lean#L" in entry
                  and "**Proved — T28 · TiltDerivative." in entry
                  and "CMBLean/TiltDerivative.lean#L" in entry and "(I5)" in entry
                  and "**Proved — T28 · HorizontalLift." in entry
                  and "CMBLean/HorizontalLift.lean#L" in entry
                  and all(r in entry for r in ("(I6)", "(I7)", "(I8)", "(I10)"))
                  and "**Proved — T28 · LiftCancellation." in entry
                  and "CMBLean/LiftCancellation.lean#L" in entry and "(I9)" in entry
                  and "**Certified — T28 · BoostProjection." in entry
                  and "CMBLean/BoostProjection.lean#L" in entry and "4/9" in entry
                  and "Newtonian input" in entry and "**Open — T28." not in entry
                  and "(D4)" in entry and "(I3)" in entry
                  and "T27 is CERTIFIED" in current and "T28 is CERTIFIED" in readme
                  and "from C2 (certified)" in readme and entry.count("```math") >= 15,
                  "C9 affine proof, normalisation, common data, spatial projection, energy ratio, brightness transport, first variation, horizontal lifts, compensation and fixed-rank projection")
        if claim == "C10":
            check("**Proved — T24 · ObserverKernel." in entry and "CMBLean/ObserverKernel.lean#L" in entry
                  and all(r in entry for r in ("(H1)", "(H2)", "(H3)"))
                  and "**Proved — T24 · ForegroundWeights." in entry
                  and "CMBLean/ForegroundWeights.lean#L" in entry
                  and "**Proved — T24 · PotentialSplit." in entry
                  and "CMBLean/PotentialSplit.lean#L" in entry and "**Open — T25." not in entry
                  and "**Proved — T25 · DistributedSky." in entry and "CMBLean/DistributedSky.lean#L" in entry
                  and "**Proved — T25 · CoherentPower." in entry and "CMBLean/CoherentPower.lean#L" in entry
                  and "T24 is CERTIFIED" in current and "T25 is CERTIFIED" in current
                  and entry.count("```math") >= 8,
                  "C10 distance, remapping and power evidence")
    first, second = readme.split("### Programme II — Primary claims\n")
    original = list(table(first.split("### Programme I — Eight primary claims\n")[-1], 4))
    rows = list(table(second.split("## Future situation")[0], 4))
    check(len(original) == 8 and len(rows) == 10, "claim inventory")
    for number, (link, title, names, status) in enumerate(rows, 1):
        claim = f"C{number}"
        check(link == f"[{claim}](#v5-c{number})", claim)
        detail = readme.split(f"#### v5 {claim}\n")
        check(len(detail) == 2, claim + " section")
        if number <= 8:
            check(original[number-1][:3] == [claim, title, names] and
                  words(names) == {g for g in groups if claim in groups[g]}, claim + " identity")
            check(status.startswith("**CERTIFIED** under the original hypotheses.") and
                  detail[1].lstrip().startswith("**CERTIFIED within the original scope.**"),
                  claim + " scope")
        else:
            direct = "T26 T27 T28" if number == 9 else "T24 T25"
            state = "CERTIFIED"
            check(names == direct and status.startswith("**" + state + "**") and
                  detail[1].lstrip().startswith("**" + state + " · " + direct[:3] + "–" + direct[-3:]),
                  claim + " contract")
    print(f"PASS: 101 v4 and 116 v5 rows, 21 inherited groups, 10 newly certified groups, "
          f"{len(owner)} allocated modules and 10 v5 claim links.")


if __name__ == "__main__":
    references((ROOT / "README.md").read_text(encoding="utf-8"),
               (ROOT / "AUDIT.md").read_text(encoding="utf-8"))
    doc = (ROOT / "PROOF-ORDER.md").read_text(encoding="utf-8")
    routes = read(DATA / "gap-routing.csv")
    coverage = read(DATA / "coverage.csv")
    edges = plan(doc, routes, coverage)
    remaining_contracts(doc, routes)
    aligned_inputs()
    trace_pairs()
    axis_products()
    witnesses()
    low_velocity()
    sky_tails()
    brightness_mean()
    thomson_gain()
    density_source()
    collision_ranks()
    time_energy()
    observation_bounds()
    observer_kernel()
    foreground_weights()
    potential_split()
    distributed_sky()
    coherent_power()
    shell_charts()
    normalised_flow()
    incoming_sky()
    spatial_slots()
    energy_ratio()
    transport_moment()
    tilt_derivative()
    horizontal_lift()
    lift_cancellation()
    boost_projection()
    figure()
    print(f"PASS: {sparse_velocity()} exact sparse projections, four neighbour patterns.")
    print(f"PASS: 26 claim links, 232 rows, 146 comparisons, 40 planned modules, "
          f"{edges} dependencies, {angular()} exact angular projections")
