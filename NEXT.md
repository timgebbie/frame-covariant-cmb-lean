# Continue on main

## Current situation

**Programme II · Lean v2.0.7 · development.** The [v1.1.6 reading](AUDIT.md#programme-i-manuscript-reading) lists 164 observations. The [bulk and endpoint review](AUDIT.md#bulk-and-endpoint-terms) extends the comparison to 89. T14 gives the signed endpoint and remaining-distance weight. T12 separates conformal normalisation from the screen action. T10 fixes the receiver direction for a common selected ray and physical receiver. The Lean proofs, manuscripts and primary claim statuses are unchanged.

**Verified v2.0.6 checkpoint.** [Run 49917457352](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49917457352) at [0eb49ce7961fcf7cd0c22aa8da7428b70693eb6b](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/0eb49ce7961fcf7cd0c22aa8da7428b70693eb6b) restored 554 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all six test scripts passed, including the [curvature and bending checks](scripts/test-curvature.py). The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49917457352/artifacts/17053379282) includes `evidence/CMBLean-v2.0.6.zip` with SHA-256 `d9ec7c8e875bdf5fea3711b95e41c3ed4ce94674f3587edd84cb755d4ff87e21`. This handoff records the result without changing any proof, script, pin or evidence table.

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
python3 scripts/test-connection.py
python3 scripts/test-curvature.py
python3 scripts/test-endpoints.py
python3 scripts/check-editions.py --extract ../paper1-intakes
```

Expect 563 exports, 21 groups and 26 claim links, 89 observations with 419 evidence links, 37 exact sphere tests, 90 Legendre projections and 2,048 signed map variations plus the boost, bending and frame checks, 121 angular projections, 36 emission integrals and 60 pointwise kernel comparisons, 243 connection and normalisation checks and nine signed curvature integrals, 72 Gauss reductions, 12 kernel profiles, 124 nonzero modes with two stress cases each and nine point-mass checks, 84 endpoint and bulk pairings, 54 scale pairs and 36 fixed receiver comparisons, eight source files in three manifests, then 101 numbered rows and 146 labels for v1.1.6 and 116 rows and 164 labels for v1.2.5. Choose a fresh extraction path on a second run. [Offline recovery and exact digests](SOURCE-RECOVERY.md#public-manuscript-intakes). Check [Lean pilots](https://github.com/timgebbie/frame-covariant-cmb-lean/actions?query=branch%3Amain) against the printed SHA before citing a build. [Full reproduction](README.md#reproduce) uses the pinned cloud toolchain. Source review can start without Lean or an earlier chat.

## Future situation

**Next task · v1.1.6 evidence.** Continue [step 2](CONTRACTS.md#independent-claim-reviews-and-comparison) with V4-104–105 (lines 1876–1918). Compare Sec. V H with [T20](CONTRACTS.md#t20--conditional-enhanced-term-classification) and [T14](CONTRACTS.md#t14--line-of-sight-efficiency). Check which of the nine components can grow with rank, the bounds required for the other five and the efficiency for each emission distance. Separate the kernel comparison from a quantitative prediction for the angular power bias. Extend the [evidence](evidence/programme-ii/v1.1.6-evidence.csv) and [links](evidence/programme-ii/v1.1.6-links.csv) alongside the [source ledger](evidence/programme-ii/v1.1.6-claims.csv). Account for the remaining observations and unassigned exports before step 3.

Read v1.2.5 independently, then reconcile both editions with the Lean declarations. Keep C9 and C10 provisional. At step 5, once the claim inventory and proof contracts are accepted, apply the [README transition](VERSION_POLICY.md#11-scientific-documentation-and-visual-structure) even where proofs remain open. Preserve the released diagram pending separate review and approval.

This is the sole live handoff. [Proof sequence](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Contribution workflow](CONTRIBUTING.md) · [Earlier history](history/HANDOFF.md)
