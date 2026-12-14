"""Recover both public Paper 1 intakes and check the Programme II source index."""
import argparse
import csv
import hashlib
import json
import re
import runpy
import subprocess
import tempfile
from pathlib import Path
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
INDEX = ROOT / "evidence/programme-ii"
PINS = json.loads((INDEX / "sources.json").read_text(encoding="utf-8"))
INTAKE = runpy.run_path(str(ROOT / "scripts/check-intake.py"))
require = INTAKE["require"]
LABEL = INTAKE["LABEL"]
TEX = "FrameCovariantCMBR-v1.tex"


def digest(value):
    return hashlib.sha256(value).hexdigest()


def rows(name):
    with (INDEX / name).open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))


def fetch(dest):
    """Only fetch the pinned commit. No upstream code is run."""
    def git(*args):
        subprocess.run(["git", "-C", str(dest), *args], check=True)

    git("init", "-q")
    git("fetch", "-q", "--no-tags", "--depth=1", PINS["repository"], PINS["commit"])
    git("checkout", "-q", PINS["commit"], "--", "source", *PINS["manifests"])


def verify_sources(root):
    paths = {p.relative_to(root).as_posix(): digest(p.read_bytes())
             for p in (root / "source").rglob("*") if p.is_file()}
    for name, sha in PINS["manifests"].items():
        data = (root / name).read_bytes()
        require(digest(data) == sha, f"Wrong manifest revision: {name}")
        listed = {p: h for h, p in (line.split("  ", 1) for line in data.decode().splitlines())
                  if p.startswith("source/")}
        require(listed == paths, f"Source files disagree with {name}")
    print(f"PASS: {len(paths)} source files in all three manifests.")

    result = {}
    for edition, spec in PINS["editions"].items():
        path = spec["archive"]
        require(paths[path] == spec["sha256"], f"Archive mismatch: {edition}")
        with ZipFile(root / path) as z:
            require(sorted(z.namelist()) == sorted(spec["members"]), f"Member list: {edition}")
            result[edition] = {name: z.read(name) for name in z.namelist()}
        for name, data in result[edition].items():
            require(digest(data) == spec["members"][name], f"Bad member: {edition}/{name}")
    return result


def source_index(tex):
    """Read numbered rows and label locations in the two pinned REVTeX files."""
    lines = [re.split(r"(?<!\\)%", line)[0] for line in tex.decode().splitlines()]
    text = "\n".join(lines)
    labels = [(name, str(i)) for i, line in enumerate(lines, 1) for name in LABEL.findall(line)]
    require(len(dict(labels)) == len(labels), "Duplicate manuscript label")
    displays = {}
    previous, number = "", 0
    for match in re.finditer(r"\\begin\{(align|equation|gather|multline|eqnarray)\}(.*?)\\end\{\1\}",
                             text, re.S):
        prefix = text[:match.start()]
        appendix = prefix.partition(r"\appendix")[2]
        section = chr(64 + appendix.count(r"\section{")) if appendix else ""
        if section != previous:
            previous, number = section, 0
        for part in INTAKE["numbered_rows"](match[2].strip(), match[1]):
            number += 1
            key = section + str(number)
            displays[key] = (str(prefix.count("\n") + 1), " ".join(LABEL.findall(part)))
    return displays, dict(labels)


def check_maps(editions):
    # Compare the public TeX with the original Lean intake in memory only.
    tex = editions["1.1.6"][TEX]
    public = rb"\bibliography{FrameCovariantCMBR-v1}"
    original = rb"\bibliography{TG-FrameCovariantCMBR-v1.1.6-arxiv}"
    require(tex.count(public) == 1, "Unexpected v4 bibliography command")
    inventory = json.loads((ROOT / "numbered-equations.json").read_text(encoding="utf-8"))
    anchors = json.loads((ROOT / "equation-map.json").read_text(encoding="utf-8"))
    require(digest(tex.replace(public, original)) == inventory["source_sha256"] ==
            anchors["source_sha256"], "Cannot recover the frozen v4 TeX member")
    print("PASS: recovered v4 TeX digest after restoring the bibliography argument.")

    pairs, labels = rows("equations.csv"), rows("labels.csv")
    require(len(pairs) == 116 and len(labels) == len({r["Label"] for r in labels}) == 169,
            "Missing or duplicate cross-edition row")
    for v, edition in [("v4", "1.1.6"), ("v5", "1.2.5")]:
        actual, locations = source_index(editions[edition][TEX])
        expected = [(r[v+" equation"], (r[v+" opening line"], r[v+" labels"]))
                    for r in pairs if r[v+" equation"]]
        require(len(expected) == len(actual) and dict(expected) == actual,
                f"Check {v} numbered rows, labels or line numbers")
        require({r["Label"]: r[v+" label line"] for r in labels if r[v+" label line"]}
                == locations, f"Check {v} label locations")
        refs = {r["Label"]: r[v+" ref"] for r in labels}
        require(all(refs[label] == k for k, (_, names) in actual.items() for label in names.split()),
                f"Check {v} equation references")
        if v == "v4":
            require({r["number"]: (str(r["source_line"]), " ".join(r["labels"]))
                     for r in inventory["equations"]} == actual, "Original inventory mismatch")
            require({r["label"]: str(r["source_line"]) for r in
                     anchors["anchors"] + anchors["source_only_figure_labels"]} == locations,
                    "Original label index mismatch")
        print(f"PASS: {edition}, {len(actual)} numbered rows and {len(locations)} labels.")
    require(all(r["v4 labels"] == r["v5 labels"] for r in pairs if r["v4 labels"]),
            "Paired equations have different stable labels")
    # Unlabelled rows need independent pairing checks even when both inventories pass.
    unlabelled = {"34": "34", "35": "35", "38": "38", "40": "40", "43": "J3",
                  "44": "J4", "49": "J9", "86": "J12", "89": "77"}
    require({r["v4 equation"]: r["v5 equation"] for r in pairs
             if r["v4 equation"] and not r["v4 labels"]} == unlabelled,
            "Check unlabelled v4 equation correspondence")
    additions = {f"H{i}" for i in range(1, 6)} | {f"I{i}" for i in range(1, 11)}
    require({r["v5 equation"] for r in pairs if not r["v4 equation"]} == additions,
            "Check v5-only numbered equations")
    print("Source checks only. Physical correspondence requires a separate claim review.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, help="local pinned reproducibility tree instead of Git")
    parser.add_argument("--extract", type=Path, help="write both verified editions to a new directory")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        root = args.source or Path(tmp)
        if not args.source:
            fetch(root)
        editions = verify_sources(root)
        check_maps(editions)
        if args.extract:
            require(not args.extract.exists(), "Choose a new extraction directory")
            for version, members in editions.items():
                for name, data in members.items():
                    path = args.extract / ("v" + version) / name
                    require(path.resolve().is_relative_to(args.extract.resolve()), "Invalid member")
                    path.parent.mkdir(parents=True, exist_ok=True)
                    path.write_bytes(data)
            print(f"Editions available in {args.extract}")


if __name__ == "__main__":
    main()
