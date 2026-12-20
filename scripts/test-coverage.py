"""Step 4. Check the opening comparisons in both directions and test their limits."""
import csv
import json
from collections import Counter
from fractions import Fraction as Q
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "evidence/programme-ii"
BASE = ROOT / "evidence/sky-observation"
STATUS = {
    "Inherited": "within scope", "Remapped": "within scope",
    "Strengthened or revised": "conditional", "New": "open",
    "Relocated, removed or editorial": "context", "Unresolved": "open",
}
# (old observation, revised observation, class) -> number of evidence records.
# Zero as an edition key means that no counterpart survives in that edition.
OPENING = {
    (1, 1, "Inherited"): 7, (1, 7, "Unresolved"): 1, (2, 1, "Inherited"): 12,
    (3, 3, "Inherited"): 11, (3, 3, "Remapped"): 2, (3, 3, "New"): 1,
    (3, 3, "Strengthened or revised"): 1, (4, 2, "Remapped"): 11,
    (5, 4, "Strengthened or revised"): 7, (5, 6, "Remapped"): 6,
    (6, 5, "Inherited"): 5, (6, 148, "Inherited"): 4, (7, 8, "Unresolved"): 1,
    (8, 10, "Unresolved"): 2, (8, 10, "Relocated, removed or editorial"): 1,
    (9, 10, "Remapped"): 3, (9, 112, "Strengthened or revised"): 7,
    (10, 152, "Remapped"): 5, (10, 153, "Remapped"): 7,
    (10, 0, "Relocated, removed or editorial"): 1, (11, 9, "Remapped"): 8,
    (11, 0, "Relocated, removed or editorial"): 1,
    (11, 11, "Relocated, removed or editorial"): 1,
    (105, 11, "Remapped"): 2, (105, 11, "New"): 1,
    (111, 3, "Remapped"): 2, (108, 9, "Remapped"): 1,
}
CHECKS = {"Linearisation", "Angular weights", "Receiver", "Tilt", "Transport", "Distance",
          "Moments", "Squeezed", "Sampling", "Gauge", "Redshift", "Provenance", "Radial"}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def rows(name):
    with (DATA / name).open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))


def local(v, i):
    return f"V{v}-{i:03d}" if i else "-"


def check(records):
    old, new = [{r["key"] for r in rows(v + "-claims.csv")} for v in ("v1.1.6", "v1.2.5")]
    links = {(r["key"], r["declaration"]): r for r in rows("v1.1.6-links.csv")}
    expected = {k for k in links if k[0] <= "V4-011"}
    expected.update((local(4, i), "CMBLean." + name) for i, name in [
        (105, "source_angular_efficiency"), (105, "distributed_source_swap"),
        (108, "shear_mixed_mode_test"), (111, "fixed_label_variation"), (111, "finite_relabelling_test")])
    types = json.loads((BASE / "exported-types.json").read_bytes())
    axioms = json.loads((BASE / "axioms.json").read_bytes())
    deps = {r["declaration"]: r for r in rows("v1.1.6-dependencies.csv")}
    targets = {(local(4, i), local(5, j), k): n for (i, j, k), n in OPENING.items()}
    groups, refs, seen, tests = Counter(), set(), set(), set()
    for r in records:
        require(None not in r and all(x and x.strip() for x in r.values()), "Empty coverage field")
        a, b, k, name = (r[key] for key in ("v4", "v5", "classification", "declaration"))
        require(a in old and (b in new or (b == "-" and k == "Relocated, removed or editorial")),
                f"Unknown source pair {a}, {b}")
        for v, keys in (("v4", old), ("v5", new)):
            require(set(r[v + "_derivation"].split()) <= keys, f"Unknown supporting passage {a}, {b}")
        require(k in STATUS and r["status"] == STATUS[k], f"Unsupported transfer at {a}, {b}")
        require((a, b, k, name) not in seen, f"Duplicate relation at {a}, {b}")
        seen.add((a, b, k, name))
        groups[a, b, k] += 1
        tests.add(r["independent_check"])
        for field in ("gap", "next_test"):
            if r["status"] in ("open", "conditional"):
                require(len(r[field]) > 20, f"Missing {field} at {a}, {b}")
            else:
                require(r[field] == "-", f"Unclassified gap at {a}, {b}")
        require(len(r["comparison"]) > 30, f"Missing comparison at {a}, {b}")
        if name == "-":
            require(r["status"] != "within scope" and
                    all(r[x] == "-" for x in ("claim", "group", "role", "module", "type_scope",
                                               "statement", "axioms", "dependencies")), "Invented evidence")
            continue
        pair = (a, name)
        require(pair in links and pair not in refs, f"Unexpected witness {pair}")
        refs.add(pair)
        require(all(r[f] == links[pair][f] for f in ("module", "claim", "group", "role")),
                f"Change of role at {pair}")
        require(types[name].startswith("theorem " + name) and
                set(axioms[name]) == {"propext", "Classical.choice", "Quot.sound"} and
                deps[name]["module"] == r["module"] and len(r["type_scope"]) > 30, f"Evidence mismatch {name}")
        require((r["statement"], r["axioms"], r["dependencies"]) ==
                ("exported-types.json", "axioms.json", "v1.1.6-dependencies.csv"), f"Wrong source for {name}")
        if a == "V4-005":
            squeezed = name.split(".")[-1] in {"sky_retained_cancellation", "sky_plane_squeezed_limit",
                        "circle_quartic", "sky_local_mean_error", "sky_tail_mean_error", "sky_plane_error_bound"}
            require(b == ("V5-006" if squeezed else "V5-004"), "Mixed spectral orders")
        if a == "V4-006":
            integrated = name.endswith(("integrated_change", "integral_zero", "zero_lag", "integrable"))
            require(b == ("V5-148" if integrated else "V5-005"), "Mixed sampling and spectra")
    require(groups == targets and tests == CHECKS, "Missing or misclassified opening comparison")
    require(refs == expected and len({n for _, n in refs}) == 71, "Incomplete opening witnesses")
    require(all(any(x == local(4, i) for x, _, _ in groups) and
                any(y == local(5, i) for _, y, _ in groups) for i in range(1, 12)), "Missing direction")
    return len(groups), len(refs)


def controls():
    # Same observer velocity at the origin, different trace-free spatial derivatives.
    for shear in range(1, 13):
        v = lambda x, y: (shear*x, -shear*y)
        require(v(0, 0) == (0, 0) and v(1, 0)[0] - v(0, 1)[1] == 2*shear, "Rest vs shear")
        # Transverse scale n² and radial scale n. Their ratio tends to zero while n grows.
        require(Q(shear, shear**2) == Q(1, shear), "Radial scaling")
    # D^4 on brightness leaves D^3 after normalisation.
    # A ray with generator X=d/dt, E_N=1, E_C=D and Z_C=−D'/D² tests a non-solution.
    for d in (Q(1, 3), Q(2, 3), Q(3, 2), Q(4)):
        for rate in (-2, 1, 3):
            x, dx = Q(5), Q(7)
            transport = (4*d**3*rate*x + d**4*dx)/d
            shift = -4*rate*d**2*x
            require(transport + shift == d**3*dx != d**4*dx, "Normalised Doppler weight")
            require(transport != d**3*dx, "Missing redshift control")
    # Two linear sky profiles, two source distances, a single positive lens kick.
    count = 0
    for s in range(2, 8):
        for t in range(s+1, 10):
            for r in range(1, t):
                near = max(Q(0), 1-Q(r, s))
                far = 1-Q(r, t)
                each = near + 2*far
                common = 3*far
                excess = Q(r, s)-Q(r, t) if r < s else far
                require(common-each == excess > 0, "Source-dependent remapping")
                require(far + 2*far == common, "Coincident planes")
                count += 1
    # Independent, uncentred displacement and uncorrelated, dependent displacement.
    xs = [-1, 0, 1]
    avg = lambda f: sum(f(x) for x in xs)/3
    a = lambda x: x*x-Q(2, 3)
    require(avg(a) == avg(lambda x: a(x)*x) == 0 and avg(lambda x: a(x)*x*x) == Q(2, 9),
            "Zero covariance alone")
    require(avg(lambda x: Q(x*x)) == Q(2, 3), "Unit displacement with nonzero mean")
    # At a fixed rank, varying the quadratic term leaves the first variation alone.
    for n in range(4, 36):
        h = Q(1, n)
        source = lambda t: 3*t + n*t*t
        require((source(h)-source(-h))/(2*h) == 3 and source(h)+source(-h) == 2*n*h*h,
                "First and second orders")
        # Gauge example: t(x+tu)^2 has a common linear coefficient x².
        x, u = 2, n
        pull = lambda t: t*(x+t*u)**2
        require((pull(h)+pull(-h))/(2*h*h) == 2*x*u and
                (pull(h)-pull(-h))/(2*h)-h*h*u*u == x*x, "Gauge order")
        # A receiver at rest can see a different dipole after a physical boost.
        # For a collinear boost along the photon, D=(1-v)/sqrt(1-v²) on the outgoing ray.
        v = Q(n*n-1, n*n+1)
        require((1-v)**2/(1-v*v) == Q(1, n*n) != 1, "Changed receiver")
    return count


if __name__ == "__main__":
    n, m = check(rows("coverage.csv"))
    print(f"PASS: {n} opening comparisons, {m} declaration links, 71 distinct exports, "
          f"12 tilt cases, 12 transport cases and {controls()} source-plane cases.")
