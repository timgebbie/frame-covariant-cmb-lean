"""Exercise an isolated extra row without adding any Lean declaration to the project."""
import json
from export_register import DATA, baseline, extensions, inputs, reports, require


def reject(fn, *args):
    try:
        fn(*args)
    except ValueError:
        return
    raise ValueError("Invalid extension passed")


def main():
    active, sources, links, imports, audit = inputs()
    prior = extensions(active, sources, links, imports, audit)
    # Add a synthetic pending record only to copies of the inputs. Never persist it.
    name = "CMBLean.fixture_for_register"
    require(name not in active, "Fixture name in use")
    module = "CMBLean.FiniteVelocity"
    sha = json.loads((DATA / "sources.json").read_bytes())["editions"]["1.2.5"]["members"]
    row = dict.fromkeys(next(iter(active.values())), "fixture")
    row.update(theorem_name=name, module=module, paper_version="v1.2.5-arxiv",
               paper_sha256=sha["FrameCovariantCMBR-v1.tex"], paper_label="eq:thomson-high",
               equation_number="40", claim_id="C1", proof_status="Pending pinned Lean build")
    trial = {**active, name: row}
    src = {**sources, name: module}
    new = links + [dict(declaration=name, group="T21", claim="C1")]
    loaded = imports | {module}
    printed = audit + f"\n#print {name}\n#print axioms {name}\n"
    args = (src, new, loaded, printed)
    require(extensions(trial, *args) == prior, "Original subset changed")
    first = next(iter(prior))
    reject(extensions, {n: r for n, r in trial.items() if n != first}, *args)
    reject(extensions, active, *args)
    reject(extensions, trial, src, links, loaded, printed)
    reject(extensions, trial, src, new, loaded - {module}, printed)
    reject(extensions, trial, src, new, loaded, audit)
    reject(extensions, trial, src, new, loaded, printed + f"#print {name}\n")
    reject(extensions, trial, src, links + [dict(new[-1], group="T24")], loaded, printed)
    reject(extensions, trial, src, links + [dict(new[-1], claim="C10")], loaded, printed)
    for key, value in (("paper_version", "v1.1.6-arxiv"), ("paper_label", "eq:sd-order"),
                       ("equation_number", "41"), ("paper_sha256", "0"*64)):
        reject(extensions, {**trial, name: dict(row, **{key: value})}, *args)
    types, ax = baseline()
    fixture = {**prior, name: row}
    t = {**types, name: "theorem " + name + " : True"}
    a = {**ax, name: []}
    reports(fixture, t, a)
    reject(reports, fixture, {**t, first: t[first] + " changed"}, a)
    reject(reports, fixture, t, {**a, first: [] if a[first] else ["propext"]})
    reject(reports, fixture, t, {**a, name: ["sorryAx"]})
    reject(reports, fixture, types, a)
    print(f"PASS: {len(prior)} retained, {len(active)} active, temporary extension and 16 rejections.")


if __name__ == "__main__":
    main()
