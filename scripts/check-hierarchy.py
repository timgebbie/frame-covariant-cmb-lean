"""Validate the v1.1.6 evidence review and replay its exported dependency table."""
import argparse
import csv
import io
import json
import runpy
from export_register import released
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
INDEX = ROOT / "evidence/programme-ii"
BASE = ROOT / "evidence/sky-observation"
TABLE = INDEX / "v1.1.6-dependencies.csv"


def require(ok, message):
    if not ok:
        raise ValueError(message)


def rows(path):
    with path.open(newline="", encoding="utf-8") as stream:
        return list(csv.DictReader(stream))


def unique(records, key):
    index = {r[key]: r for r in records}
    require(len(index) == len(records), f"Repeated {key}")
    return index


def ledger(exports):
    sources = unique(rows(INDEX / "v1.1.6-claims.csv"), "key")
    reviews = unique(rows(INDEX / "v1.1.6-evidence.csv"), "key")
    links = rows(INDEX / "v1.1.6-links.csv")
    groups = unique(rows(ROOT / "certificate-groups.csv"), "group")
    types = json.loads((BASE / "exported-types.json").read_bytes())
    axioms = json.loads((BASE / "axioms.json").read_bytes())
    require({f"V4-{i:03}" for i in range(21, 27)} <= reviews.keys(),
            "Missing threading or Weyl comparison")
    require(all(reviews[k]["status"] == "input" for k in ("V4-021", "V4-024", "V4-025")),
            "The tilt laws, Weyl split and magnetic order are supplied inputs")
    require({f"V4-{i:03}" for i in range(14, 19)} <= reviews.keys(),
            "Missing scalar mode comparison")
    require(all(reviews[k]["status"] == "input" for k in ("V4-014", "V4-015", "V4-018")),
            "Order counting, scalar basis and phase convention are supplied inputs")
    require({f"V4-{i:03}" for i in range(7, 13)} <= reviews.keys(),
            "Missing introductory comparison")
    require(all(reviews[k]["status"] == "input" for k in ("V4-007", "V4-008", "V4-012")),
            "Gauge criterion, scale estimate and signature are supplied inputs")
    require({f"V4-{i:03}" for i in range(1, 7)} <= reviews.keys(),
            "Missing opening comparison")
    require({f"V4-{i:03}" for i in (13, 19, 20, *range(27, 77), *range(115, 124))} <= reviews.keys(),
            "Missing hierarchy observation")
    require({f"V4-{i:03}" for i in range(77, 86)} <= reviews.keys(),
            "Missing Table II or frame comparison")
    require({f"V4-{i:03}" for i in range(86, 91)} <= reviews.keys(),
            "Missing Newtonian pair or source-distance comparison")
    require({f"V4-{i:03}" for i in range(91, 95)} <= reviews.keys(),
            "Missing conformal connection comparison")
    require({f"V4-{i:03}" for i in range(95, 100)} <= reviews.keys(),
            "Missing curvature potential comparison")
    require(all(reviews[k]["status"] == "input" for k in ("V4-095", "V4-096")),
            "The scalar curvature and potential relations are supplied inputs")
    require({f"V4-{i:03}" for i in range(100, 104)} <= reviews.keys(),
            "Missing bulk or endpoint comparison")
    require({"V4-104", "V4-105"} <= reviews.keys(),
            "Missing nine-component or distributed emission comparison")
    require({f"V4-{i:03}" for i in range(106, 109)} <= reviews.keys(),
            "Missing Fig. 3 or CDM shear comparison")
    require({f"V4-{i:03}" for i in range(109, 115)} <= reviews.keys(),
            "Missing relabelling or moving-screen comparison")
    require({f"V4-{i:03}" for i in range(124, 129)} <= reviews.keys(),
            "Missing remapping or power comparison")
    require({f"V4-{i:03}" for i in range(129, 133)} <= reviews.keys(),
            "Missing squeezed or ensemble comparison")
    require({f"V4-{i:03}" for i in range(133, 138)} <= reviews.keys(),
            "Missing discussion or provenance comparison")
    require({f"V4-{i:03}" for i in range(138, 145)} <= reviews.keys(),
            "Missing convention or trace comparison")
    require(all(reviews[k]["status"] == "input" for k in ("V4-138", "V4-140")),
            "The order, metric and scalar conventions are supplied inputs")
    require({f"V4-{i:03}" for i in range(145, 149)} <= reviews.keys(),
            "Missing Appendix C comparison")
    require({f"V4-{i:03}" for i in range(149, 154)} <= reviews.keys(),
            "Missing Appendix D comparison")
    require({f"V4-{i:03}" for i in range(154, 157)} <= reviews.keys(),
            "Missing Appendix E comparison")
    require("V4-157" in reviews, "Missing Appendix F comparison")
    require({f"V4-{i:03}" for i in range(158, 165)} <= reviews.keys(),
            "Missing Appendix G comparison")
    require(reviews["V4-160"]["status"] == "input",
            "The uniform radial bound is a supplied input")
    # No released Lean declaration covers the gauge criterion, magnetic Weyl mixing,
    # energy-frame and growth assumptions, literature comparison or companion provenance.
    inputs = {"V4-007", "V4-025", "V4-074", "V4-075", "V4-076", "V4-134", "V4-137"}
    require(reviews.keys() == sources.keys() == {f"V4-{i:03}" for i in range(1, 165)}
            and {r["key"] for r in links} == reviews.keys() - inputs
            and all(reviews[k]["status"] == "input" for k in inputs),
            "Source, evidence and link keys disagree")
    seen, linked, results = set(), set(), set()
    for r in links:
        k, c, g, n = (r[f] for f in ("key", "claim", "group", "declaration"))
        require((k, c, g, n) not in seen, f"Duplicate relation: {k} {n}")
        seen.add((k, c, g, n))
        require(n in exports and exports[n]["module"] == r["module"]
                and exports[n]["claim_id"] == c and c in groups[g]["claims"].split(),
                f"Unknown declaration, module or claim edge: {k} {n}")
        require(types[n].startswith("theorem " + n) and n in axioms,
                f"Missing statement or axiom evidence: {n}")
        require(r["role"] in {"result", "support", "input", "boundary", "pilot"},
                f"Unknown role: {k} {n}")
        if r["role"] == "result":
            results.add(k)
        linked.add(n)
    for k, r in reviews.items():
        require(sources[k]["edition"] == "v1.1.6" and all(r.values()) and
                r["status"] in {"proved", "partial", "input"}, f"Invalid review: {k}")
        require(r["status"] != "proved" or k in results, f"No result for {k}")
    print(f"PASS: {len(reviews)} observations, {len(links)} links, {len(linked)} named exports.")
    return linked


def first_exports(graph, exports, refs):
    """Stop at each first export. Follow both fields of intermediate helpers."""
    todo, seen, found = list(refs), set(), set()
    while todo:
        name = todo.pop()
        if name in seen:
            continue
        seen.add(name)
        if name in exports:
            found.add(name)
        else:
            _, types, values = graph[name]
            todo.extend(types)
            todo.extend(values)
    return found


def table(graph, exports):
    out = io.StringIO()
    writer = csv.writer(out, lineterminator="\n")
    writer.writerow(["declaration", "module", "from_type", "from_value"])
    for name in sorted(exports):
        _, types, values = graph[name]
        writer.writerow([name, exports[name]["module"]] + [
            " ".join(sorted(first_exports(graph, exports, refs))) for refs in (types, values)])
    return out.getvalue()


def check_table(exports, linked):
    records = unique(rows(TABLE), "declaration")
    require(records.keys() == exports.keys(), "Incomplete export graph")
    for name, row in records.items():
        require(row["module"] == exports[name]["module"], f"Wrong module: {name}")
        for field in ("from_type", "from_value"):
            refs = row[field].split()
            require(refs == sorted(set(refs)) and set(refs) <= exports.keys(),
                    f"Invalid dependency list: {name} {field}")
    reached, todo = set(), list(linked)
    while todo:
        n = todo.pop()
        if n not in reached:
            reached.add(n)
            for field in ("from_type", "from_value"):
                todo.extend(records[n][field].split())
    print(f"PASS: {len(records)} export rows, {len(reached)} reachable exports including roots.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--compiled", type=Path, help="replay the original Lean JSON")
    parser.add_argument("--write", action="store_true", help="regenerate the table from --compiled")
    args = parser.parse_args()
    if args.write and not args.compiled:
        parser.error("--write requires --compiled")
    exports = released(unique(rows(ROOT / "theorem-map.csv"), "theorem_name"))
    linked = ledger(exports)
    if args.compiled:
        audit = runpy.run_path(str(ROOT / "scripts/check-references.py"))
        graph = audit["read_graph"](args.compiled)
        audit["check_exports"](graph, {n: r["module"] for n, r in exports.items()})
        generated = table(graph, exports)
        if args.write:
            TABLE.write_bytes(generated.encode("utf-8"))
        require(TABLE.read_text(encoding="utf-8") == generated, "Compiled reference table changed")
        print("PASS: regenerated dependency table agrees with compiled Lean references.")
    check_table(exports, linked)


if __name__ == "__main__":
    main()
