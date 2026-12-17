# Continue on main

## Current situation

**Programme II · Lean v2.0.9 · development.** The [v1.1.6 reading](AUDIT.md#programme-i-manuscript-reading) lists 164 observations. The [Fig. 3 and CDM shear review](AUDIT.md#fig-3-and-the-cdm-shear-triple) extends the comparison to 94. The inset gives the magnitude of the signed T16 residual. The first plotted rank has a separate dipole check. Eq. (71) has partial coverage. The angular weights in Eq. (72) agree with the mode tests on their common domain. The Lean proofs, manuscripts and primary claim statuses are unchanged.

**Verified v2.0.8 checkpoint.** [Run 49985452384](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49985452384) at [fa571c3cb6abdaa749e40bf0067a9a096932f2bf](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/fa571c3cb6abdaa749e40bf0067a9a096932f2bf) restored 556 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all eight test scripts passed, including the [map and distributed emission checks](scripts/test-distributed.py). The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49985452384/artifacts/17083624812) includes `evidence/CMBLean-v2.0.8.zip` with SHA-256 `8a90ebd11bb073599a2b1fc9390f5473a920cc749f6e47fc305fa7bd4296d252`. This handoff records the result without changing any proof, script, pin or evidence table.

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
python3 scripts/test-distributed.py
python3 scripts/test-cdm.py
python3 scripts/check-editions.py --extract ../paper1-intakes
```

Expect 563 exports, 21 groups and 26 claim links, 94 observations with 461 evidence links, 37 exact sphere tests, 90 Legendre projections and 2,048 signed map variations plus the boost, bending and frame checks, 121 angular projections, 36 emission integrals and 60 pointwise kernel comparisons, 243 connection and normalisation checks and nine signed curvature integrals, 72 Gauss reductions, 12 kernel profiles, 124 nonzero modes with two stress cases each and nine point-mass checks, 84 endpoint and bulk pairings, 54 scale pairs and 36 fixed receiver comparisons, 216 mixed coefficients, 20 controls without a uniform bound, 75 triangular integrals and four two-plane comparisons, 108 scalar gradients, a rotation control, 30 shear channels and 1,998 signed residuals, eight source files in three manifests, then 101 numbered rows and 146 labels for v1.1.6 and 116 rows and 164 labels for v1.2.5. Choose a fresh extraction path on a second run. [Offline recovery and exact digests](SOURCE-RECOVERY.md#public-manuscript-intakes). Check [Lean pilots](https://github.com/timgebbie/frame-covariant-cmb-lean/actions?query=branch%3Amain) against the printed SHA before citing a build. [Full reproduction](README.md#reproduce) uses the pinned cloud toolchain. Source review can start without Lean or an earlier chat.

## Future situation

**Next task · v1.1.6 evidence.** Continue [step 2](CONTRACTS.md#independent-claim-reviews-and-comparison) with V4-109–114 (lines 2015–2143). Trace Eqs. (73)–(76) through the [multipole relabelling](CONTRACTS.md#t09--multipole-relabelling), [fixed endpoints](CONTRACTS.md#t10--fixed-endpoint-frame-covariance) and [moving screen](CONTRACTS.md#t08--moving-screen-rate-shift). Distinguish the exact pointwise boost from the retained angular variation and compare both with transport on a common selected ray. Extend the [evidence](evidence/programme-ii/v1.1.6-evidence.csv) and [links](evidence/programme-ii/v1.1.6-links.csv) alongside the [source ledger](evidence/programme-ii/v1.1.6-claims.csv). Account for the remaining observations and unassigned exports before step 3.

Read v1.2.5 independently, then reconcile both editions with the Lean declarations. Keep C9 and C10 provisional. At step 5, once the claim inventory and proof contracts are accepted, apply the [README transition](VERSION_POLICY.md#11-scientific-documentation-and-visual-structure) even where proofs remain open. Preserve the released diagram pending separate review and approval.

This is the sole live handoff. [Proof sequence](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Contribution workflow](CONTRIBUTING.md) · [Earlier history](history/HANDOFF.md)
