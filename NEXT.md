# Continue on main

## Current situation

**Programme II · Lean v2.0.0 · development.** The maintainer authorised opening the v1.2.5 line on 14 December 2026. Both public manuscript intakes and their equation and label inventories are recoverable from this checkout. The [source review](AUDIT.md#programme-ii-source-review) establishes provenance. The two independent scientific reviews are still to be done. No new claim or Lean theorem is certified at opening. No v2 tag or release has been made.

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

**First task · read v1.1.6 independently.** Open `../paper1-intakes/v1.1.6/FrameCovariantCMBR-v1.tex`. Record the paper’s stated scope and trace Eq. (1), Eqs. (16)–(22), the shear-sign footnote and Tab. I following the [review sequence](CONTRACTS.md#independent-claim-reviews-and-comparison). Start `evidence/programme-ii/v1.1.6-claims.csv`. Separate the geodesic split, energy integration, collision input, angular projection and rank limits. Each assertion needs a source span, hypotheses, order, conclusion and exclusions. Record the first unexamined anchor here when handing over.

Complete v1.1.6 and test its evidence, read v1.2.5 independently, then reconcile both with the Lean declarations. [Proof sequence](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Contribution workflow](CONTRIBUTING.md). Keep C9 and C10 provisional. Preserve the released diagram and add verified extensions below the existing physics entries. This is the sole live handoff. [Earlier history](history/HANDOFF.md)
