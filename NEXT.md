# Continue on main

## Current situation

**Programme II · Lean v2.0.2 · development.** The maintainer authorised opening the v1.2.5 line on 14 December 2026. Both public manuscript intakes and their equation and label inventories are recoverable from this checkout. The [source review](AUDIT.md#programme-ii-source-review) establishes provenance. The [v1.1.6 manuscript reading](AUDIT.md#programme-i-manuscript-reading) covers all numbered rows and labels. The declaration review has begun. The independent v1.2.5 reading and the comparison remain open. No new claim or Lean theorem is certified at opening. No v2 tag or release has been made.

**Verified v2.0.1 build.** [Run 49716175375](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49716175375) at [6f45d6f8335a827395f422f75f99aabf7acc13df](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/6f45d6f8335a827395f422f75f99aabf7acc13df) passed the restored build, printed type and axiom comparison for 563 exports and [compiled dependency extraction](scripts/Dependencies.lean). The 543-file source archive had SHA-256 `3b232d54361a0591cc66ddfc6c96c50959fc70913251aaa2bbdf9e7a7f1c0bd2`.

**Pending v2.0.2 evidence.** [Run 49843844324](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49843844324) passed the restored Lean build, type, axiom and dependency extraction stages. The Python reader then failed on the nested pairs in Lean’s JSON. The [corrected reader](scripts/check-references.py) and [independent angular tests](scripts/test-hierarchy.py) now await the new run. The [source comparisons](evidence/programme-ii/v1.1.6-evidence.csv) and [links](evidence/programme-ii/v1.1.6-links.csv) record the printed evidence separately from the pending dependency table. No proof sources or pins changed.

**Programme I · Lean v1.8.0 · released.** [f3e2595924d2f6bcb24427d739ea39a8bb7cc04f](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/f3e2595924d2f6bcb24427d739ea39a8bb7cc04f) · [Final build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49239314136) · [DOI](https://doi.org/10.5281/zenodo.25182502). C1–C8 and T00–T20 retain their [recorded scope](CONTRACTS.md) for v1.1.6. The 563 printed types and axiom sets are unchanged. [Earlier restored build](evidence/programme-i/verification.json) · [Distribution identity](SOURCE-RECOVERY.md#programme-i-release-candidate)

### Resume from a fresh checkout

Use Git and Python 3.10 or newer. Start in a directory with room for two new folders. From an existing clean clone on main, begin at `git rev-parse HEAD`.

```bash
git clone --branch main https://github.com/timgebbie/frame-covariant-cmb-lean.git
cd frame-covariant-cmb-lean
git rev-parse HEAD
python3 scripts/check-release.py
python3 scripts/check-editions.py --extract ../paper1-intakes
```

Expect 563 exports, 21 groups and 26 claim links, eight source files in three manifests, then 101 numbered rows and 146 labels for v1.1.6 and 116 rows and 164 labels for v1.2.5. Choose a fresh extraction path on a second run. [Offline recovery and exact digests](SOURCE-RECOVERY.md#public-manuscript-intakes). Check [Lean pilots](https://github.com/timgebbie/frame-covariant-cmb-lean/actions?query=branch%3Amain) against the printed SHA before citing a build. [Full reproduction](README.md#reproduce) uses the pinned cloud toolchain. Source review can start without Lean or an earlier chat.

## Future situation

**Next task · v1.1.6 evidence.** Verify the current run at its exact commit. Recover `evidence/compiled-references.json` and run `python3 scripts/check-hierarchy.py --compiled evidence/compiled-references.json --write`. Inspect the dependency paths for `brightness_liouville` and the six projections of `hierarchy_coefficient_table` against the [evidence](evidence/programme-ii/v1.1.6-evidence.csv) before completing the [step 2](CONTRACTS.md#independent-claim-reviews-and-comparison) review of V4-032–068. Then continue with V4-069–076 and V4-115–123.

Finish the evidence comparison for all v1.1.6 records, read v1.2.5 independently, then reconcile both with the Lean declarations. [Proof sequence](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Contribution workflow](CONTRIBUTING.md). Keep C9 and C10 provisional. Preserve the released diagram and add verified extensions below the existing physics entries. This is the sole live handoff. [Earlier history](history/HANDOFF.md)
