"""Check the repository indices against the archived Paper 1 TeX source."""

import argparse
import hashlib
import json
import re
from itertools import groupby
from pathlib import Path
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
ARCHIVE_SHA = "bf58004fc640f9c55f4eb2853f2124f01f300d24fe6efaf15fcabf76b929635f"
TEX = "TG-FrameCovariantCMBR-v1.1.6-arxiv/TG-FrameCovariantCMBR-v1.1.6-arxiv.tex"
BEGIN = re.compile(r"\\begin\{(align|equation|gather|multline|eqnarray)\}")
LABEL = re.compile(r"\\label\{([^}]+)\}")
BREAK = re.compile(r"\\\\(?:\[[^\]]*\])?")


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def numbered_rows(body, env):
    if env != "align":
        return [body]
    rows, pieces = [], []
    for segment in BREAK.split(body):
        if not segment.strip():
            continue
        pieces.append(segment)
        if not re.search(r"\\(?:nonumber|notag)\b", segment):
            rows.append(r"\\".join(pieces))
            pieces = []
    require(not pieces, "Unexpected final unnumbered align row")
    return rows


def normalize(text):
    return re.sub(r"\s+", "", BREAK.sub("", text))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    archive = parser.parse_args().archive
    require(hashlib.sha256(archive.read_bytes()).hexdigest() == ARCHIVE_SHA, "Wrong intake archive")
    with ZipFile(archive) as bundle:
        source = bundle.read(TEX)
    labels = json.loads((ROOT / "equation-map.json").read_text(encoding="utf-8"))
    inventory = json.loads((ROOT / "numbered-equations.json").read_text(encoding="utf-8"))
    require(hashlib.sha256(source).hexdigest() == labels["source_sha256"] == inventory["source_sha256"],
            "Wrong inner TeX digest")
    lines = source.decode("utf-8").splitlines()
    source_labels = [(m[1], i) for i, line in enumerate(lines, 1)
                     for m in LABEL.finditer(re.split(r"(?<!\\)%", line)[0])]
    indexed = labels["anchors"] + labels["source_only_figure_labels"]
    require(sorted(source_labels) == sorted((a["label"], a["source_line"]) for a in indexed),
            "Source labels or their lines disagree")
    compiled = {a["label"]: a["number"] for a in labels["anchors"]}
    figures = [n for n, _ in source_labels if n.startswith("fig:")]
    for row in labels["source_only_figure_labels"]:
        require(figures[row["figure_source_order"] - 1] == row["label"], "Figure order mismatch")
    equations = inventory["equations"]
    for i, row in enumerate(equations):
        if not row["labels"]:
            previous = equations[i - 1]["number"]
            require(i > 0 and previous.isdecimal() and row["number"] == str(int(previous) + 1),
                    f"Unlabelled equation sequence breaks at {row['number']}")
    starts = [i for i, line in enumerate(lines, 1) if BEGIN.search(line)]
    groups = [(p, list(rows)) for p, rows in groupby(equations, key=lambda r: r["source_line"])]
    require(starts == [pos for pos, _ in groups], "Numbered display inventory is incomplete")
    for pos, rows in groups:
        env = BEGIN.search(lines[pos - 1])[1]
        end = next(i for i in range(pos, len(lines)) if rf"\end{{{env}}}" in lines[i])
        actual = numbered_rows("\n".join(lines[pos:end]).strip(), env)
        require(len(actual) == len(rows), f"Wrong number of equations at line {pos}")
        for row, tex in zip(rows, actual):
            require(normalize(tex) == normalize(row["latex"]), f"Changed equation ({row['number']})")
            names = LABEL.findall(tex)
            require(names == row["labels"] and all(compiled[n] == row["number"] for n in names),
                    f"Equation label or compiled number mismatch at line {pos}")
    print(f"Verified both hashes, {len(source_labels)} source labels and {len(equations)} equations.")


if __name__ == "__main__":
    main()
