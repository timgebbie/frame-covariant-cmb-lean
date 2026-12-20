"""Check the independent v1.2.5 inventory against the revised source coordinates."""
import argparse
import csv
import hashlib
import json
from pathlib import Path

DATA = Path(__file__).resolve().parents[1] / "evidence" / "programme-ii"
TEX = "FrameCovariantCMBR-v1.tex"
# Physical lines within the unlabelled rows. J2–J5 share one align environment.
UNLABELLED = {"34": 718, "35": 723, "77": 1653, "J3": 2410, "J4": 2415, "J9": 2478}
DISPLAYS = {
    "tab:coefficients": "tables/coefficients.tex",
    "tab:physics": "tables/physics.tex",
    "fig:halves": "figures/two_halves.tex",
    "fig:efficiency": "figures/efficiency.tex",
    "fig:threadings": "figures/threadings_residual.tex",
    "tab:conventions": "tables/conventions.tex",
    "tab:enumeration": "tables/enumeration.tex",
}


def require(ok, message):
    if not ok:
        raise SystemExit(message)


def table(name):
    with (DATA / name).open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, help="verified v1.2.5 directory from check-editions.py")
    args = parser.parse_args()
    spec = json.loads((DATA / "sources.json").read_text(encoding="utf-8"))["editions"]["1.2.5"]
    require(spec["members"][TEX] == "c79dc7e4ef3f7d5889735dbc35eaf633babe8102cae130c33e032c7509812c90",
            "Unexpected manuscript")
    labels = {r["Label"]: int(r["v5 label line"]) for r in table("labels.csv") if r["v5 label line"]}
    equations = {r["v5 equation"]: r["v5 labels"] for r in table("equations.csv") if r["v5 equation"]}
    require(len(labels) == 164 and len(equations) == 116, "Revised source index incomplete")
    require({n for n, lab in equations.items() if not lab} == set(UNLABELLED), "Unlabelled rows changed")
    require({k for k in labels if k.startswith(("tab:", "fig:"))} == set(DISPLAYS), "Display labels changed")
    if args.source:
        for name, digest in spec["members"].items():
            require(hashlib.sha256((args.source / name).read_bytes()).hexdigest() == digest,
                    f"Source mismatch in {name}")
        lines = (args.source / TEX).read_text(encoding="utf-8").splitlines()
        for lab, pos in labels.items():
            require("\\label{" + lab + "}" in lines[pos - 1], f"Source label mismatch at {pos}")
        for path in DISPLAYS.values():
            require(any("\\input{" + path + "}" in line for line in lines), f"Missing input {path}")
        print(f"PASS: {len(spec['members'])} frozen members, label locations and display inputs.")

    claims = table("v1.2.5-claims.csv")
    require(len(claims) == 229, "Incomplete v1.2.5 reading")
    seen_labels, seen_numbers, sections, statements = set(), set(), set(), set()
    previous = 0
    for number, row in enumerate(claims, 1):
        key = f"V5-{number:03d}"
        require(row["key"] == key and row["edition"] == "1.2.5" and row["file"] == TEX, f"Bad identity {key}")
        lo, hi = map(int, row["lines"].split("-"))
        require(previous <= lo <= hi <= 2535 and lo >= 69, f"Bad position {key}")
        previous = lo
        require(None not in row and all(row[k].strip() for k in ("section", "topic", "statement", "evidence_required")),
                f"Missing statement or evidence requirement at {key}")
        require(row["statement"] not in statements, f"Repeated statement {key}")
        statements.add(row["statement"])
        sections.add(row["section"])
        # Assign each label once, to the first observation spanning it.
        local = [k for k, pos in labels.items() if lo <= pos <= hi and k not in seen_labels]
        require(sorted(row["labels"].split()) == sorted(local), f"Wrong label at {key}")
        nums = [n for n, label in equations.items() if n not in seen_numbers and
                (label in local or (not label and lo <= UNLABELLED[n] <= hi))]
        require(row["equations"].split() == nums, f"Wrong equation at {key}")
        seen_labels.update(local)
        seen_numbers.update(nums)
        attachment = row["included_source"]
        require(not attachment or attachment in DISPLAYS.values(), f"Unknown input at {key}")
        for lab, path in DISPLAYS.items():
            if lab in local:
                require(attachment == path, f"Wrong display at {key}")
    require(seen_numbers == set(equations) and seen_labels == set(labels), "Unassigned source coordinates")
    expected = set("Abstract I II III IV V VI VII VIII Reproducibility".split())
    require(sections == expected | {f"App. {a}" for a in "ABCDEFGHIJ"}, "Section missing")
    print("PASS: 229 v1.2.5 observations, 116 numbered rows, 164 labels, 3 figures, 4 tables.")


if __name__ == "__main__":
    main()
