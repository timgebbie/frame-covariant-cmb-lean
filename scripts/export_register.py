"""Cross-check the fixed v4 register and the complete active theorem maps."""
import csv
import hashlib
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "evidence/programme-ii"
BASE = ROOT / "evidence/sky-observation"
# Canonical JSON of released rows and evidence, independent of CSV line endings.
RELEASED = "d6b7b67353c9abbe73a1f522510da7cc0c47d1786cc2df6cd5ae83a25bc5cd7f"


def require(condition, message):
    if not condition:
        raise ValueError(message)


def rows(path):
    with path.open(encoding="utf8", newline="") as f:
        return list(csv.DictReader(f))


def unique(items, field):
    result = {r[field]: r for r in items}
    require(len(result) == len(items), f"Repeated {field}")
    return result


def baseline():
    return (json.loads((BASE / "exported-types.json").read_bytes()),
            json.loads((BASE / "axioms.json").read_bytes()))


def released(active):
    types, axioms = baseline()
    require(len(types) == 563 and types.keys() == axioms.keys() <= active.keys(),
            "Released declarations missing")
    fixed = {n: active[n] for n in types}
    items = [fixed, types, axioms, rows(ROOT / "claim-coverage.csv"),
             rows(ROOT / "certificate-groups.csv"), rows(DATA / "v1.1.6-groups.csv")]
    identity = hashlib.sha256(json.dumps(items, sort_keys=True).encode()).hexdigest()
    require(identity == RELEASED, "Released claims, groups, links, statements or metadata changed")
    return fixed


def reports(active, types, axioms):
    previous, prior_axioms = baseline()
    require(types.keys() == axioms.keys() == active.keys(), "Incomplete active evidence")
    require(previous.keys() <= active.keys(), "Missing original name")
    for name in previous:
        require(previous[name].split() == types[name].split(), "Changed type " + name)
        require(prior_axioms[name] == sorted(axioms[name]), "Changed axioms " + name)
    # Compare each accepted v5 module with its own inspected evidence.
    for module in ("finite-velocity", "low-velocity", "sky-tails", "brightness-mean", "thomson-gain", "density-source", "collision-ranks", "time-energy", "observation-bounds", "observer-kernel", "foreground-weights", "potential-split", "distributed-sky", "coherent-power", "shell-charts", "normalised-flow", "incoming-sky", "spatial-slots", "energy-ratio", "transport-moment", "tilt-derivative", "horizontal-lift", "lift-cancellation", "boost-projection", "small-ranks", "trace-pairs", "axis-products"):
        folder = ROOT / "evidence" / module
        accepted = json.loads((folder / "exported-types.json").read_bytes())
        used = json.loads((folder / "axioms.json").read_bytes())
        for name in accepted:
            require(name in types and accepted[name].split() == types[name].split()
                    and sorted(axioms[name]) == used[name], "Changed Programme II result " + name)
    for name in types:
        require(re.match(r"theorem " + re.escape(name) + r"(?:\.|\s|:)", types[name])
                and set(axioms[name]) <= {"Classical.choice", "Quot.sound", "propext"},
                "Invalid evidence for " + name)


def extensions(active, sources, links, imports, audit):
    fixed = released(active)
    require(active.keys() == sources.keys(), "Unmapped declaration")
    require(set(sources.values()) <= imports, "Source module outside import closure")
    for prefix in ("#print ", "#print axioms "):
        printed = re.findall("^" + prefix + r"(CMBLean\.\w+)$", audit, re.M)
        require(sorted(printed) == sorted(active), "Missing or repeated " + prefix)
    groups = unique(rows(DATA / "v1.2.5-groups.csv"), "group")
    labels = {r["Label"]: r["v5 ref"] for r in rows(DATA / "labels.csv") if r["v5 ref"]}
    source = json.loads((DATA / "sources.json").read_bytes())
    sha = source["editions"]["1.2.5"]["members"]["FrameCovariantCMBR-v1.tex"]
    added = active.keys() - fixed.keys()
    new_links = unique(links, "declaration")
    require(added == new_links.keys(), "New group links disagree with active set")
    for name in added:
        r, link = active[name], new_links[name]
        require(link["group"] in groups, "Unknown group for " + name)
        g = groups[link["group"]]
        require(all(r.values()) and sources[name] == r["module"] and r["module"] in imports
                and r["module"] in {"CMBLean." + m for m in g["modules"].split()},
                "Missing import or incorrect module for " + name)
        require(link["claim"] == r["claim_id"] and link["claim"] in g["related_claims"].split(),
                "Wrong claim for " + name)
        keys = r["paper_label"].split()
        require(r["paper_version"] == "v1.2.5-arxiv" and r["paper_sha256"] == sha
                and keys and set(keys) <= set(g["labels"].split()) <= labels.keys()
                and {labels[k] for k in keys} == set(r["equation_number"].split("; ")),
                "Wrong edition or anchor for " + name)
        require(r["proof_status"] == "Pending pinned Lean build" or
                (r["proof_status"].startswith("LEAN BUILD PASS")
                 and re.fullmatch(r"https://github\.com/timgebbie/frame-covariant-cmb-lean/actions/runs/\d+",
                                  r["build_log"]) and (ROOT / r["axiom_report"]).is_file()
                 and name in json.loads((ROOT / r["axiom_report"]).read_bytes())),
                "Missing build evidence for " + name)
    return fixed


def inputs():
    records = rows(ROOT / "theorem-map.csv")
    require(records == json.loads((ROOT / "theorem-map.json").read_bytes()), "Theorem maps differ")
    sources = {}
    for path in (ROOT / "CMBLean").glob("*.lean"):
        for short in re.findall(r"^theorem\s+(\w+)", path.read_text(encoding="utf8"), re.M):
            name = "CMBLean." + short
            require(name not in sources, "Duplicate declaration " + name)
            sources[name] = "CMBLean." + path.stem
    imports = set(re.findall(r"^import (CMBLean\.\w+)$",
                             (ROOT / "CMBLean.lean").read_text(encoding="utf8"), re.M))
    # Two released modules enter through other imports. Follow the full closure.
    todo = list(imports)
    while todo:
        mod = todo.pop()
        path = ROOT / (mod.replace(".", "/") + ".lean")
        for dep in re.findall(r"^import (CMBLean\.\w+)$", path.read_text(encoding="utf8"), re.M):
            if dep not in imports:
                imports.add(dep)
                todo.append(dep)
    return (unique(records, "theorem_name"), sources, rows(DATA / "v1.2.5-links.csv"),
            imports, (ROOT / "Audit.lean").read_text(encoding="utf8"))
