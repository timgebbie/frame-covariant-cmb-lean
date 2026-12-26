# Frozen Paper 1 intake and source provenance

## Public manuscript intakes

**Paper 1 editions.** Programme I uses **arXiv v4 (manuscript v1.1.6)**. Programme II uses **arXiv v5 (manuscript v1.2.5)**. Use the edition directory to distinguish the two main files, which have the same name. [Equation correspondence](evidence/programme-ii/equations.csv) · [Section, figure and table labels](evidence/programme-ii/labels.csv)

The [pinned reproducibility tree](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source) contains both editions. The [source record](evidence/programme-ii/sources.json) gives the commit, three manifest hashes, archive paths and hashes for every member. From the Lean checkout use Git and Python 3.10 or newer.

```bash
python3 scripts/check-editions.py --extract ../paper1-intakes
```

The checker fetches only the pinned revision, reads the manifests and source files, and executes no program from that repository. It verifies all eight source files against the three manifests and checks the two archives, six and eleven members respectively, and the [numbered rows](evidence/programme-ii/equations.csv) and [source labels](evidence/programme-ii/labels.csv). The two extracted main files are `v1.1.6/FrameCovariantCMBR-v1.tex` and `v1.2.5/FrameCovariantCMBR-v1.tex` under the new directory. Omit `--extract` to check without writing them. To work offline with a local copy of the pinned tree, add `--source /path/to/frame-covariant-cmb-reproducibility`. If a digest differs, check the source revision and byte-preserving checkout settings before proceeding. Do not regenerate the pins to make the check pass.

| Public archive | Archive SHA-256 | TeX SHA-256 |
|---|---|---|
| [TG-FrameCovariantCMBR-v1.1.6-arxiv.zip](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source/source-v1.1.6/TG-FrameCovariantCMBR-v1.1.6-arxiv.zip) | `a8b026b37ff3ada242a88b0a7e5bf00a97abd2a0da8c1d9b654b0e801aa2c4c3` | `53950e2631523fffcfeb1db0e21da101a402b97e01bd2166d9ce6c8e4a67f2b1` |
| [TG-FrameCovariantCMBR-v1.2.5-arxiv.zip](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source/source-v1.2.5/TG-FrameCovariantCMBR-v1.2.5-arxiv.zip) | `d0f90d4536136f1212be47cd332ea5b556514c8a3ff3b091a1062e659e50e851` | `c79dc7e4ef3f7d5889735dbc35eaf633babe8102cae130c33e032c7509812c90` |

Both public packages use the suffix `-arxiv.zip`. The v1.1.6 public ZIP contains the main TeX, bibliography database, compiled bibliography and three figure PDFs. The original v1.1.6 Overleaf project includes build checks and figure-generation scripts. Its name identifies a different package of the same manuscript. For Programme II the public v1.2.5 ZIP is the intake. Its eleven members comprise the main TeX, bibliography database and compiled bibliography, four figure and style files and four table files. The independent checks and their results are stored alongside the archive. No v1.2.5 Overleaf ZIP is required, and no comparison to one is implied.

The [subsequent edition index](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/7e8f8a177719e12f0fc41d75f979bf1e0af77915/source/README.md) distinguishes the computational development lines in the reproducibility repository. Its version numbers are independent of the Lean package versions. Both manuscript ZIP hashes are unchanged. The offline check above expects the original pinned tree because the index and manifest files have since changed.

The public v1.1.6 TeX uses `\bibliography{FrameCovariantCMBR-v1}` at line 2600. Restoring `\bibliography{TG-FrameCovariantCMBR-v1.1.6-arxiv}` in memory reproduces the exact original TeX digest below. The bibliography database and three figure PDFs agree byte for byte. Packaging, names and auxiliary files differ. The public route is sufficient to resume the scientific review. Only the original Overleaf ZIP can pass the original archive check. Neither input is rewritten.

## Original Programme I intake

The baseline is the archived file `TG-FrameCovariantCMBR-v1.1.6-arxiv-overleaf.zip`. Its SHA-256 is `bf58004fc640f9c55f4eb2853f2124f01f300d24fe6efaf15fcabf76b929635f`. The manuscript member is `TG-FrameCovariantCMBR-v1.1.6-arxiv/TG-FrameCovariantCMBR-v1.1.6-arxiv.tex`, SHA-256 `84a05e1d8a0485abc99f9fec0a6b5a4bc312376c7a95c6e9f79cccad8c5182d3`. The theorem maps record this inner digest. [Public paper, v4](https://arxiv.org/abs/astro-ph/9912072v4)

The [equation inventory](numbered-equations.json) gives the opening line of each display. Several numbered rows can share one display. Nine unlabelled equation numbers are inferred from source order. The [label index](equation-map.json) gives each label line and the number/page retained from the original REVTeX build. Three figure labels are separately recorded in source order. For example, (20) begins on line 694 and its label is on line 701. Table I is labelled on line 915, its coefficient rows occupy lines 921–940, and Table III is labelled on line 2620. Lines are one-based.

Run `python scripts/check-intake.py PATH_TO_FROZEN_ZIP` from the checkout to verify both hashes, all source labels and the complete numbered displays. [Stage audit](AUDIT.md)

## Programme I release candidate

The closing candidate became the [immutable v1.8.0 release](https://github.com/timgebbie/frame-covariant-cmb-lean/releases/tag/v1.8.0) at `f3e2595924d2f6bcb24427d739ea39a8bb7cc04f`. [Final build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49239314136) · [Zenodo](https://doi.org/10.5281/zenodo.25182502). The [published ZIP](https://github.com/timgebbie/frame-covariant-cmb-lean/releases/download/v1.8.0/CMBLean-v1.8.0.zip) has SHA-256 `d34278aafc5dc6413276150478d2e6fcb0dfed77663639e6280587a630a4919e`. Use that commit in a separate checkout for the v1.8.0 instructions below. On development main the same script names the ZIP from the current package version and records the current commit.

The Git source revision and the distribution are different identifiers. The source ZIP generated by [the release check](scripts/check-release.py) contains only the tracked files, with the full Git commit in the ZIP comment. The build log records the file count and the SHA-256 of that ZIP. Use the checksum supplied with the same revision. GitHub's automatically generated source download has different archive metadata.

1. In a clean checkout of the exact commit, run `python3 scripts/check-release.py --rebuild`. This regenerates `evidence/CMBLean-v1.8.0.zip` and its `.sha256` file. It compares every restored byte with the checkout, then builds inside the restored tree. Run `(cd evidence && sha256sum -c CMBLean-v1.8.0.zip.sha256)` to check the ZIP against its sidecar. Compare this digest independently with the one recorded for the chosen commit.
2. With the distribution alone, verify the sidecar from its directory and extract the ZIP into a new empty directory. The files start at the archive root. Run `python3 scripts/check-release.py` and `bash scripts/ci-build.sh` there. The second command needs Elan, the pinned toolchain and access to Mathlib and its cache. The original Git history and temporary Actions artifacts are unnecessary. The source ZIP excludes the toolchain, dependency cache and manuscript.
3. The [accepted type and axiom records](evidence/sky-observation/) are the comparison baseline. Fresh outputs appear directly in `evidence/`, including `build.log`, `types-and-axioms.log`, `exported-types.json`, `axioms.json` and `axiom-policy.log`. A manual run outside Git may report an unknown source commit unless `GITHUB_SHA` is provided. The ZIP comment can be inspected with `unzip -z CMBLean-v1.8.0.zip`.
4. For the independent manuscript comparison, use the original Overleaf archive identified above with `python3 scripts/check-intake.py PATH_TO_FROZEN_ZIP`. Do not substitute a repackaged arXiv source. The Lean build can run without the manuscript. See [the closing audit](AUDIT.md) for the historical log qualification.

## Historical Lean source recovery at v1.3.22

The reconstructed modules came from the preserved source ZIP. The new cloud run reproduced the proofs for the exact committed bytes. The release evidence comes from run 41674624713, artifact 13250453136, SHA-256 4c865a3df7761e02b835298b078e0105a68e51ce61829f0a50256f62c6179ba0. The full artifact is retained in DR.
