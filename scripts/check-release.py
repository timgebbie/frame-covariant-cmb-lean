"""Validate the Programme I maps and reproduce a release candidate from Git."""
import argparse
import csv
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parents[1]
BASE = Path("evidence/sky-observation")


def require(ok, message):
    if not ok:
        raise SystemExit(message)


def read_json(path):
    return json.loads(Path(path).read_text(encoding="utf-8"))


def rows(path):
    with open(path, encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def index(records, field):
    result = {r[field]: r for r in records}
    require(len(result) == len(records), f"Duplicate {field}")
    return result


def check():
    source = read_json("equation-map.json")
    anchors = index(source["anchors"], "label")
    inventory = read_json("numbered-equations.json")
    equations = index(inventory["equations"], "number")
    require(inventory["source_sha256"] == source["source_sha256"] and
            len(equations) == 101 and len(anchors) + len(source["source_only_figure_labels"]) == 146,
            "Incomplete or inconsistent source inventory")
    claims = index(rows("claim-coverage.csv"), "claim")
    groups = index(rows("certificate-groups.csv"), "group")
    require(set(groups) == {f"T{i:02}" for i in range(21)} and
            set(claims) == {f"C{i}" for i in range(1, 9)}, "Programme I coverage changed")
    contracts = Path("CONTRACTS.md").read_text(encoding="utf-8")
    left = [(c, g) for c, r in claims.items() for g in r["groups"].split()]
    right = [(c, g) for g, r in groups.items() for c in r["claims"].split()]
    require(sorted(left) == sorted(right) and len(set(left)) == len(left) == 26,
            "Claims and certificates disagree")
    for c, r in claims.items():
        require(r["groups"] and r["coverage"].startswith("certified"), f"Unresolved {c}")

    types = read_json(BASE / "exported-types.json")
    axioms = read_json(BASE / "axioms.json")
    for g, r in groups.items():
        labels = r["labels"].split()
        lines = "; ".join(str(anchors[k]["source_line"]) for k in labels)
        numbers = "; ".join(k + "=" + anchors[k]["number"] for k in labels)
        title = re.search(r"^## (" + g + r" .+)$", contracts, re.M)
        require(title and r["contract"] == "CONTRACTS.md#" +
                re.sub(r"[^\w -]", "", title[1].lower()).replace(" ", "-"),
                f"Broken contract link for {g}")
        require(labels and lines == r["source_lines"] and numbers == r["compiled_numbers"]
                and r["status"].startswith("certified"), f"Check {g} against manuscript")
        record = Path(r["evidence"])
        evidence = read_json(record)
        old = read_json(record.with_name("axioms.json"))
        additions = evidence.get("new_exports", evidence.get("new_supporting_results"))
        require(evidence.get("contract", g) == g and additions and set(additions) <= set(old)
                and len(old) == evidence["exports"] and set(old) <= set(axioms)
                and re.fullmatch("[0-9a-f]{40}", evidence["tested_commit"]),
                f"Inconsistent evidence for {g}")
    records = rows("theorem-map.csv")
    require(records == read_json("theorem-map.json"), "Theorem maps differ")
    mapped = index(records, "theorem_name")
    require(len(mapped) == 563 and mapped.keys() == types.keys() == axioms.keys(),
            "Programme I export set changed")
    sources = {}
    for path in Path("CMBLean").glob("*.lean"):
        for short in re.findall(r"^theorem\s+(\w+)", path.read_text(encoding="utf-8"), re.M):
            name = "CMBLean." + short
            require(name not in sources, f"Duplicate declaration {name}")
            sources[name] = "CMBLean." + path.stem
    require(sources.keys() == mapped.keys(), "Unmapped declarations")
    audit = Path("Audit.lean").read_text(encoding="utf-8")
    for command in ("#print ", "#print axioms "):
        require(sorted(re.findall("^" + command + r"(CMBLean\.\w+)$", audit, re.M))
                == sorted(mapped), f"Missing or duplicate {command}entries")
    reports = {}
    for name, r in mapped.items():
        require(all(r.values()) and sources[name] == r["module"] and r["claim_id"] in claims
                and r["paper_sha256"] == source["source_sha256"]
                and r["paper_version"] == "v1.1.6-arxiv"
                and r["proof_status"].startswith("LEAN BUILD PASS")
                and types[name].startswith("theorem " + name), f"Check metadata for {name}")
        labels = r["paper_label"].split()
        expected = {anchors[k]["number"].replace(r"\,", " ") for k in labels}
        actual = set(r["equation_number"].split("; "))
        # Eq. (89) is unlabelled. Its stable anchor is the section containing it.
        if "89" in actual:
            row = equations["89"]
            require("sec:quartic" in labels and not row["labels"] and row["source_line"] == 2371,
                    f"Misplaced Eq. (89) for {name}")
            expected.add("89")
            if "VII" not in actual:
                expected.remove("VII")
        require(expected == actual, f"Check source numbers for {name}")
        path = r["axiom_report"]
        if path not in reports:
            reports[path] = read_json(path)
        require(name in reports[path] and sorted(reports[path][name]) == sorted(axioms[name]),
                f"Check historical dependencies for {name}")
        log = r["build_log"]
        require(Path(log).is_file() or re.fullmatch(
            r"https://github\.com/timgebbie/frame-covariant-cmb-lean/actions/runs/\d+", log),
            f"Check build reference for {name}")
    print(f"PASS: {len(records)} exports, {len(reports)} historical axiom reports, "
          f"{len(claims)} claims, {len(groups)} groups, {len(left)} links.", flush=True)


def git(*args):
    return subprocess.check_output(["git", *args])


def bundle(rebuild):
    """Only package committed files. Fixed ZIP metadata avoids host time and mode drift."""
    commit = git("rev-parse", "HEAD").decode().strip()
    require(not os.environ.get("GITHUB_SHA") or os.environ["GITHUB_SHA"] == commit,
            "The checkout does not match the requested revision")
    require(not git("diff", "--name-only", "HEAD", "--"), "Commit tracked changes before packaging")
    files = sorted(p.decode() for p in git("ls-files", "-z").split(b"\0") if p)
    version = re.search(r'^version = "([0-9.]+)"$', Path("lakefile.toml").read_text(), re.M)[1]
    output = ROOT / "evidence"
    output.mkdir(exist_ok=True)
    archive = output / f"CMBLean-v{version}.zip"
    with zipfile.ZipFile(archive, "w") as z:
        z.comment = commit.encode("ascii")
        for name in files:
            path = Path(name)
            require(path.is_file() and not path.is_symlink() and path.resolve().is_relative_to(ROOT),
                    f"Expected a regular source file at {name}")
            item = zipfile.ZipInfo(name)
            item.create_system = 3
            item.external_attr = 0o100644 << 16
            z.writestr(item, path.read_bytes())
    with tempfile.TemporaryDirectory() as tmp:
        dest = Path(tmp)
        with zipfile.ZipFile(archive) as z:
            require(z.namelist() == files and z.comment.decode() == commit, "ZIP index mismatch")
            z.extractall(dest)
        for name in files:
            require((dest / name).read_bytes() == Path(name).read_bytes(), f"Restore failed for {name}")
        digest = hashlib.sha256(archive.read_bytes()).hexdigest()
        line = f"{digest}  {archive.name}\n"
        archive.with_suffix(".zip.sha256").write_text(line, encoding="ascii")
        print(f"Restored {len(files)} tracked files from {commit}", flush=True)
        print("SHA256 " + line, flush=True)
        if rebuild:
            try:
                subprocess.run(["bash", "scripts/ci-build.sh"], cwd=dest,
                               env=dict(os.environ, GITHUB_SHA=commit), check=True)
            finally:
                for path in (dest / "evidence").iterdir():
                    if path.is_file() and f"evidence/{path.name}" not in files:
                        shutil.copyfile(path, output / path.name)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--bundle", action="store_true", help="Package and test extraction from Git")
    mode.add_argument("--rebuild", action="store_true", help="Also run the pinned build inside the restored ZIP")
    args = parser.parse_args()
    os.chdir(ROOT)
    check()
    if args.bundle or args.rebuild:
        bundle(args.rebuild)
