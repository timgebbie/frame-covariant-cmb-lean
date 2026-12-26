"""Reconcile the proposed order with both readings and test its first projection."""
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
          and "DistributedSky" in route("V5-199")
          and "NormalisedFlow" in route("V5-203"), "candidate routes")
    return sum(len(d) for d in graph.values())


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


if __name__ == "__main__":
    doc = (ROOT / "PROOF-ORDER.md").read_text(encoding="utf-8")
    routes = read(DATA / "gap-routing.csv")
    coverage = read(DATA / "coverage.csv")
    edges = plan(doc, routes, coverage)
    witnesses()
    print(f"PASS: 26 claim links, 232 rows, 146 comparisons, 40 proposed modules, "
          f"{edges} dependencies, {angular()} exact angular projections")
