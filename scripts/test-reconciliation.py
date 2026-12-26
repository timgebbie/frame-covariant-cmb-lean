"""Replay the v1.1.6 export accounting and all 26 Programme I contract links."""
import argparse
import csv
import json
import runpy
from export_register import released
from collections import Counter, deque
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "evidence/programme-ii"
BASE = ROOT / "evidence/sky-observation"
PREFIX = "v1.1.6-"


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def read(path):
    with path.open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))


def index(records, *keys):
    out = {}
    for row in records:
        k = tuple(row[field] for field in keys)
        if len(k) == 1:
            k = k[0]
        require(k not in out and all(k0 and k0.strip() for k0 in (row[f] for f in keys)),
                f"Duplicate or empty key: {k}")
        out[k] = row
    return out


def paths(seeds, graph, stop=()):
    """One reproducible shortest path per export. Follow references towards premises."""
    found = {}
    queue = deque((x,) for x in sorted(seeds))
    while queue:
        path = queue.popleft()
        x = path[-1]
        if x in found or x in stop:
            continue
        found[x] = path
        queue.extend(path + (n,) for n in sorted(graph[x]) if n not in found)
    return found


def partition(named, values, combined):
    primary = paths(named, values)
    require(primary.keys() == paths(named, combined).keys(), "Type-only reachability changed")
    rest = values.keys() - primary.keys()
    heads = rest - {y for x in rest for y in combined[x]}
    parallel = paths(heads, values, primary)
    require(parallel.keys() == rest, "Unaccounted component in supplementary results")
    for x, p in primary.items():
        yield x, "named" if x in named else "dependency", p
    for x, p in parallel.items():
        yield x, "separate" if x in heads else "auxiliary", p


def check_exports(exports, links, records, deps):
    types = json.loads((BASE / "exported-types.json").read_bytes())
    axioms = json.loads((BASE / "axioms.json").read_bytes())
    require(len(exports) == 563 and exports.keys() == records.keys() == deps.keys()
            == types.keys() == axioms.keys(), "Export inventories disagree")
    values = {x: set(r["from_value"].split()) for x, r in deps.items()}
    combined = {x: values[x] | set(r["from_type"].split()) for x, r in deps.items()}
    require(all(targets <= exports.keys() for targets in combined.values()), "Unknown dependency")
    roles = {}
    for r in links:
        x = r["declaration"]
        require(x in exports and exports[x]["claim_id"] == r["claim"]
                and exports[x]["module"] == r["module"], f"Invalid observation link: {x}")
        roles.setdefault(x, set()).add(r["role"])
    counts = Counter()
    for x, kind, path in partition(roles, values, combined):
        r, original = records[x], exports[x]
        require(r["class"] == kind and r["path"].split() == list(path), f"Wrong proof path: {x}")
        require(r["module"] == deps[x]["module"] == original["module"]
                and r["claim"] == original["claim_id"] and r["anchor"] == original["paper_label"],
                f"Changed Programme I attribution: {x}")
        require(types[x].startswith("theorem " + x) and
                set(axioms[x]) == {"propext", "Quot.sound", "Classical.choice"},
                f"Missing statement or changed axiom set: {x}")
        require(r["roles"] == (" ".join(sorted(roles[x])) if x in roles else "-"),
                f"Observation role mismatch: {x}")
        if kind in ("separate", "auxiliary"):
            require(r["claim"] == "C1" and len(r["scope"]) > 20, f"Missing separate scope: {x}")
        else:
            require(r["scope"] == "-", f"Unexpected separate scope: {x}")
        counts[kind] += 1
    require(counts == {"named": 357, "dependency": 139, "separate": 42, "auxiliary": 25},
            f"Changed export partition: {counts}")
    return values


# A group may serve more than one claim while a declaration keeps one recorded claim.
# Only the two reuse entries assert an arrow in the exported proof graph.
SHARED = {
    ("C2", "T16"): ("comparison", "aligned_scaled_residual_limit", "-"),
    ("C4", "T15"): ("normalisation", "point_mass_magnitude", "-"),
    ("C8", "T03"): ("reuse", "t03_angular_reductions", "CMBLean.sky_shear_operator"),
    ("C8", "T10"): ("reuse", "fixed_endpoint_arrival", "CMBLean.sky_frame_variation"),
}


def check_groups(links, groups, values, claims, certificates):
    by_claim = {(c, g) for c, r in claims.items() for g in r["groups"].split()}
    by_group = {(c, g) for g, r in certificates.items() for c in r["claims"].split()}
    require(len(claims) == 8 and len(certificates) == 21 and len(groups) == 26
            and groups.keys() == by_group == by_claim, "Claim and group inventories disagree")
    direct = {(r["claim"], r["group"]) for r in links}
    require(direct == by_claim - SHARED.keys(), "Unexpected direct claim links")
    witnesses = {(r["claim"], r["group"], r["key"], r["declaration"]): r["role"] for r in links}
    for pair, r in groups.items():
        c, g = pair
        owner, x, consumer = r["recorded_claim"], r["witness"], r["consumer"]
        role = witnesses.get((owner, g, r["key"], x))
        require(role and len(r["scope"]) > 20, f"Missing group witness: {pair}")
        if pair in SHARED:
            relation, name, use = SHARED[pair]
            require(owner != c and (r["relation"], x, consumer) ==
                    (relation, "CMBLean." + name, use), f"Wrong shared role: {pair}")
            if relation == "reuse":
                require(x in values[consumer] and any(a["claim"] == c and a["group"] == "T20"
                        and a["declaration"] == consumer and a["role"] == "result" for a in links),
                        f"Missing compiled reuse: {pair}")
        else:
            require(owner == c and role == "result" and r["relation"] == "direct" and consumer == "-",
                    f"Invalid direct witness: {pair}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--compiled", type=Path, help="compare with the freshly compiled project")
    args = parser.parse_args()
    exports = released(index(read(ROOT / "theorem-map.csv"), "theorem_name"))
    links = read(DATA / (PREFIX + "links.csv"))
    records = index(read(DATA / (PREFIX + "exports.csv")), "declaration")
    groups = index(read(DATA / (PREFIX + "groups.csv")), "claim", "group")
    dep_file = DATA / (PREFIX + "dependencies.csv")
    deps = index(read(dep_file), "declaration")
    if args.compiled:
        refs = runpy.run_path(str(ROOT / "scripts/check-references.py"))
        hierarchy = runpy.run_path(str(ROOT / "scripts/check-hierarchy.py"))
        graph = refs["read_graph"](args.compiled)
        refs["check_exports"](graph, {n: r["module"] for n, r in exports.items()})
        require(hierarchy["table"](graph, exports) == dep_file.read_text(encoding="utf8"),
                "Compiled export references differ")
    values = check_exports(exports, links, records, deps)
    check_groups(links, groups, values, index(read(ROOT / "claim-coverage.csv"), "claim"),
                 index(read(ROOT / "certificate-groups.csv"), "group"))
    print("PASS: 563 exports (357 named, 139 dependencies, 42 separate, 25 auxiliary), "
          "26 claim links (22 direct, 2 reuse, 1 comparison, 1 normalisation).")


if __name__ == "__main__":
    main()
