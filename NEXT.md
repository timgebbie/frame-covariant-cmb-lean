# Continue on main

## Current situation

**Programme II · Lean v2.0.15 · development.** The [v1.1.6 reading](AUDIT.md#programme-i-manuscript-reading) lists 164 observations. The [App. C review](AUDIT.md#fourier-substitution-and-angular-average) brings the comparison to 125. T18 gives the Fourier substitution, exact kernel and retained angular average. The geometric bound in Eq. (C3) is checked separately from the Taylor estimate for the composed spectrum. The Lean proofs, manuscripts and primary claim statuses are unchanged.

**Verified v2.0.14 checkpoint.** [Run 50036051814](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50036051814) at [74023dcd7711a9d6cf582b6f8f5db27155b6fcdf](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/74023dcd7711a9d6cf582b6f8f5db27155b6fcdf) restored 562 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all fourteen test scripts passed, including the [convention and trace checks](scripts/test-conventions.py). The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50036051814/artifacts/17106982709) includes `evidence/CMBLean-v2.0.14.zip` with SHA-256 `46b8ab8f0b6c437ffb6ba4062b79c90bcf9337d78e602432b27585ab48ac8a0d`. This handoff records the result without changing any proof, script, pin or evidence table.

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
python3 scripts/test-relabelling.py
python3 scripts/test-remapping.py
python3 scripts/test-squeezed.py
python3 scripts/test-interpretation.py
python3 scripts/test-conventions.py
python3 scripts/test-appendix-c.py
python3 scripts/check-editions.py --extract ../paper1-intakes
```

Expected results for the restored source

| Check | Expected result |
|---|---|
| Release and evidence | 563 exports, 21 groups, 26 claim links, 125 observations and 807 evidence links |
| Hierarchy and alignment | 37 exact sphere tests and 90 Legendre projections |
| Observation and efficiency | 2,048 signed map variations, 121 angular projections, 36 emission integrals and 60 pointwise comparisons |
| Connection and curvature | 243 normalisation checks, nine signed integrals, 72 Gauss reductions, 12 kernel profiles, 124 nonzero modes and nine point-mass cases |
| Endpoints and distributed sources | 84 pairings, 54 scale pairs, 36 receiver comparisons, 216 mixed coefficients, 20 controls without a uniform bound, 75 triangular integrals and four two-plane comparisons |
| CDM shear | 108 scalar gradients, a rotation control, 30 shear channels and 1,998 signed residuals |
| Relabelling | 40 boost cases, 130 angular projections and 36 moving screens |
| Remapping | 72 potential derivatives, 21 annuli, 2,304 phase tuples, 372 mode comparisons and cubic moment controls |
| Squeezed spectrum and sampling | 37 slopes, 36 radial cases, 27 maps including 21 non-injective maps and eight geometry controls |
| Interpretation | Five changed modes, 72 frame comparisons and 17 truncation checks |
| Conventions | 18 photon splits, 27 Gauss components, 60 real mode checks, 121 angular integrals, 286 trace components and a nonzero double-trace control |
| App. C | 25 plane substitutions, 625 vector kernels, 900 radius bounds and 96 circle averages |
| Source recovery | Eight source files in three manifests. For v1.1.6 expect 101 numbered rows and 146 labels. For v1.2.5 expect 116 rows and 164 labels. |

For the optional companion check, run `python3 scripts/test-interpretation.py --companion ../companion` with a [v1.0.0 checkout](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/12796a19f7a920608a0538f90bf7fdb7ef72e727) in that directory, preserving file bytes. Expect 122 manifest entries and ten verified files.

Choose a fresh extraction path on a second run. [Offline recovery and exact digests](SOURCE-RECOVERY.md#public-manuscript-intakes). Check [Lean pilots](https://github.com/timgebbie/frame-covariant-cmb-lean/actions?query=branch%3Amain) against the printed SHA before citing a build. [Full reproduction](README.md#reproduce) uses the pinned cloud toolchain. Source review can start without Lean or an earlier chat.

## Future situation

**Next task · v1.1.6 evidence.** Continue [step 2](CONTRACTS.md#independent-claim-reviews-and-comparison) with V4-149–153 (lines 2766–2845). Check Eqs. (D1)–(D5) in App. D against T06–T08. Follow the energy and direction of the same photon through both projections. Separate the exact change of observer from the linear rate comparison and account for the sign of the Hubble term. Extend the [evidence](evidence/programme-ii/v1.1.6-evidence.csv) and [links](evidence/programme-ii/v1.1.6-links.csv) alongside the [source ledger](evidence/programme-ii/v1.1.6-claims.csv). Account for the remaining observations and unassigned exports before step 3.

Read v1.2.5 independently, then reconcile both editions with the Lean declarations. Keep C9 and C10 provisional. At step 5, once the claim inventory and proof contracts are accepted, apply the [README transition](VERSION_POLICY.md#11-scientific-documentation-and-visual-structure) even where proofs remain open. Preserve the released diagram pending separate review and approval.

This is the sole live handoff. [Proof sequence](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Contribution workflow](CONTRIBUTING.md) · [Earlier history](history/HANDOFF.md)
