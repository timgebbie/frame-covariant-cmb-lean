"""Check project references in the compiled environment against the export map."""
import argparse
import csv
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def read_graph(path):
    # Preserve the order of the Lean output. A dependency in a statement
    # need not be used to construct its proof, and conversely.
    graph = {}
    # Lean encodes M × Name × Types × Values as [M, [Name, [Types, Values]]].
    for module, (name, (in_type, in_value)) in json.loads(path.read_bytes()):
        # Two imports can generate the same equation helper. Preserve its
        # origins and only share the node if both reference sets agree.
        if name in graph:
            modules, types, values = graph[name]
            if module in modules or set(types) != set(in_type) or set(values) != set(in_value):
                raise ValueError(f"Repeated or conflicting compiled references: {name}")
            modules.add(module)
        else:
            graph[name] = ({module}, in_type, in_value)
    for name, (_, types, values) in graph.items():
        for ref in types + values:
            if ref not in graph:
                raise ValueError(f"Unresolved project reference: {name} -> {ref}")
    return graph


def check_exports(graph, exports):
    for name, module in exports.items():
        if name not in graph or graph[name][0] != {module}:
            raise ValueError(f"Missing, repeated or misplaced compiled export: {name}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--show", action="store_true", help="print one JSON row per constant")
    args = parser.parse_args()
    path = ROOT / "evidence/compiled-references.json"
    data = path.read_bytes()
    print(f"SHA256 {hashlib.sha256(data).hexdigest()}  {path.name}")
    if args.show:
        print("::group::Compiled references [module, [constant, [type, value]]]")
        for row in json.loads(data):
            print(json.dumps(row, ensure_ascii=False, separators=(",", ":")))
        print("::endgroup::")
    graph = read_graph(path)
    with (ROOT / "theorem-map.csv").open(encoding="utf-8", newline="") as f:
        exports = {r["theorem_name"]: r["module"] for r in csv.DictReader(f)}
    check_exports(graph, exports)
    print(f"PASS: {len(exports)} exports in {len(graph)} compiled project constants.")


if __name__ == "__main__":
    main()
