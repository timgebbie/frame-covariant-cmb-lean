# Continue on main

## Current situation

**Programme II · Lean v2.0.1 · development.** The maintainer authorised opening the v1.2.5 line on 14 December 2026. Both public manuscript intakes and their equation and label inventories are recoverable from this checkout. The [source review](AUDIT.md#programme-ii-source-review) establishes provenance. The [v1.1.6 manuscript reading](AUDIT.md#programme-i-manuscript-reading) covers all numbered rows and labels. The declaration review has begun. The independent v1.2.5 reading and the comparison remain open. No new claim or Lean theorem is certified at opening. No v2 tag or release has been made.

**Last verified checkpoint.** [Run 49712723077](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49712723077) at [ff2e489f58d27b47f2bd0a53b559d455937c78e8](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/ff2e489f58d27b47f2bd0a53b559d455937c78e8) reproduced all 563 printed statements and transitive axiom sets. The restored 542-file v2.0.0 archive had SHA-256 `eef2473a2fee9ab0d05ec74bc9fbb8f2817fcacb2fab37510b0d1570d41b28a4`.

**Pending v2.0.1 evidence.** The [dependency audit](scripts/Dependencies.lean) reads the types and values of compiled project constants. Check the new cloud run at the exact working revision and recover `evidence/compiled-references.json` before attributing any dependency. No proof sources or dependency pins have changed.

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

**Next task · v1.1.6 evidence.** Use the [source ledger](evidence/programme-ii/v1.1.6-claims.csv) beside `../paper1-intakes/v1.1.6/FrameCovariantCMBR-v1.tex`. Begin step 2 of the [review sequence](CONTRACTS.md#independent-claim-reviews-and-comparison) with V4-032–060. Trace the inputs to `CMBLean.brightness_liouville` and the six projections in `CMBLean.hierarchy_coefficient_table` through T00–T05, including the low ranks and any convergence assumptions. Record dependencies and missing implications in the evidence ledger. The [initial comparisons](AUDIT.md#programme-i-manuscript-reading) do not close this task.

Finish the evidence comparison for all v1.1.6 records, read v1.2.5 independently, then reconcile both with the Lean declarations. [Proof sequence](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Contribution workflow](CONTRIBUTING.md). Keep C9 and C10 provisional. Preserve the released diagram and add verified extensions below the existing physics entries. This is the sole live handoff. [Earlier history](history/HANDOFF.md)
