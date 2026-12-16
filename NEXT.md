# Continue on main

## Current situation

**Programme II · Lean v2.0.4 · development.** The [v1.1.6 reading](AUDIT.md#programme-i-manuscript-reading) lists 164 observations. The [Newtonian pair and source-distance review](AUDIT.md#newtonian-pair-and-source-distance) extends the comparison to 76. The signed angular coefficients and primary emission terms in Eqs. (53)–(56) agree within their stated domains. Fig. 2 compares geometric weights. Its ratio identities have independent arithmetic checks and partial formal coverage. The Lean proofs, manuscripts and primary claim statuses are unchanged.

**Verified v2.0.3 checkpoint.** [Run 49865618316](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49865618316) at [5638486885a46049dd42b4f38ca0adf8e3cf28cf](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/5638486885a46049dd42b4f38ca0adf8e3cf28cf) restored all 551 files. The 563 printed types and transitive axiom sets agree with Programme I. The [compiled reference check](AUDIT.md#compiled-proof-paths), 37 sphere tests, 90 Legendre projections and [observation checks](AUDIT.md#tab-ii-and-changes-of-frame) passed. The tested source ZIP has SHA-256 `73bae75c8970e534156c7ec5fd03a63adfd52deda76d6b2fcff5451a891b8da3`. The v2.0.4 checks passed locally. Verify the restored cloud run for the new revision before citing it.

**Programme I · Lean v1.8.0 · released.** [f3e2595924d2f6bcb24427d739ea39a8bb7cc04f](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/f3e2595924d2f6bcb24427d739ea39a8bb7cc04f) · [Final build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49239314136) · [DOI](https://doi.org/10.5281/zenodo.25182502). C1–C8 and T00–T20 retain their [recorded scope](CONTRACTS.md) for v1.1.6. The 563 printed types and axiom sets are unchanged. [Earlier restored build](evidence/programme-i/verification.json) · [Distribution identity](SOURCE-RECOVERY.md#programme-i-release-candidate)

### Resume from a fresh checkout

Use Git and Python 3.10 or newer. Start in a directory with room for two new folders. From an existing clean clone on main, begin at `git rev-parse HEAD`.

```bash
git clone --branch main https://github.com/timgebbie/frame-covariant-cmb-lean.git
cd frame-covariant-cmb-lean
git rev-parse HEAD
python3 scripts/check-release.py
python3 scripts/check-hierarchy.py
python3 scripts/test-hierarchy.py
python3 scripts/test-aligned.py
python3 scripts/test-observation.py
python3 scripts/test-efficiency.py
python3 scripts/check-editions.py --extract ../paper1-intakes
```

Expect 563 exports, 21 groups and 26 claim links, 76 observations with 319 evidence links, 37 exact sphere tests, 90 Legendre projections and 2,048 signed map variations plus the boost, bending and frame checks, 121 angular projections, 36 emission integrals and 60 pointwise kernel comparisons, eight source files in three manifests, then 101 numbered rows and 146 labels for v1.1.6 and 116 rows and 164 labels for v1.2.5. Choose a fresh extraction path on a second run. [Offline recovery and exact digests](SOURCE-RECOVERY.md#public-manuscript-intakes). Check [Lean pilots](https://github.com/timgebbie/frame-covariant-cmb-lean/actions?query=branch%3Amain) against the printed SHA before citing a build. [Full reproduction](README.md#reproduce) uses the pinned cloud toolchain. Source review can start without Lean or an earlier chat.

## Future situation

**Next task · v1.1.6 evidence.** Continue [step 2](CONTRACTS.md#independent-claim-reviews-and-comparison) with V4-091–094 (lines 1606–1688). Trace Eqs. (57)–(62) through [T11](CONTRACTS.md#t11--conformal-spatial-connection) and [T12](CONTRACTS.md#t12--conformal-normalisation-cancellation). Check the connection sign on each upper slot, the longitudinal term, its cancellation and the surviving screen gradient. Keep the identification of the curvature potential separate. Extend the [evidence](evidence/programme-ii/v1.1.6-evidence.csv) and [links](evidence/programme-ii/v1.1.6-links.csv) alongside the [source ledger](evidence/programme-ii/v1.1.6-claims.csv). Account for the remaining observations and unassigned exports before step 3.

Read v1.2.5 independently, then reconcile both editions with the Lean declarations. Keep C9 and C10 provisional. At step 5, once the claim inventory and proof contracts are accepted, apply the [README transition](VERSION_POLICY.md#11-scientific-documentation-and-visual-structure) even where proofs remain open. Preserve the released diagram pending separate review and approval.

This is the sole live handoff. [Proof sequence](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Contribution workflow](CONTRIBUTING.md) · [Earlier history](history/HANDOFF.md)
