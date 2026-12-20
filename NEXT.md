# Continue on main

## Current situation

**Programme II · Lean v2.0.23 · development.** The [threading and Weyl review](AUDIT.md#threading-and-weyl-projections) completes all 164 observations in the [v1.1.6 reading](AUDIT.md#programme-i-manuscript-reading). There are 92 results proved within scope, 48 partial results and 24 inputs. Step 2 remains open for export and claim reconciliation. The Lean proofs, manuscripts and primary claim statuses are unchanged.

**Verified v2.0.22 checkpoint.** [Run 50622354729](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50622354729) at [7fde6b8bdee96fcbfa73230e7f98d19cad695fcc](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/7fde6b8bdee96fcbfa73230e7f98d19cad695fcc) restored 570 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all twenty-two test scripts passed, including the [scalar mode checks](scripts/test-scalar-modes.py). The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50622354729/artifacts/17364529867) includes `evidence/CMBLean-v2.0.22.zip` with SHA-256 `d3269a7d4dbd7b4792d906fbe1c9255832f85d86a63d86dafc043768ce0510c1`. This handoff records the result without changing any proof, script, pin or evidence table.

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
python3 scripts/test-appendix-d.py
python3 scripts/test-appendix-e.py
python3 scripts/test-appendix-f.py
python3 scripts/test-appendix-g.py
python3 scripts/test-opening.py
python3 scripts/test-introduction.py
python3 scripts/test-scalar-modes.py
python3 scripts/test-threading.py
python3 scripts/check-editions.py --extract ../paper1-intakes
```

Expected results for the restored source

| Check | Expected result |
|---|---|
| Release and evidence | 563 exports, 21 groups, 26 claim links, 164 observations and 1,127 evidence links |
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
| App. D | 60 finite boosts, 360 paired ray variations and 72 nonzero fixed-projector discrepancies |
| App. E | 140 tensor shear projections, 124 nonzero divergence tests and 72 projected Gauss comparisons |
| App. F | 36 signed bending cases, 192 finite rays and 273 aligned projections |
| App. G | 144 coupled map variations, 60 distance tests, 200 intrinsic slopes, 25 lost-bound cases, 81 background pairs and 12 two-plane tests |
| Opening claims | 96 angular variations, 48 receiver comparisons, 75 scalar rays, 36 quartic coefficients, 36 kernel checks and 256 maps with 248 changed spectra |
| Introduction and metric | 20 pullbacks, 32 rank tests, 24 remappings, 48 shear projections and 35 boosted screens |
| Scalar harmonics | 16 order checks, 54 gradient and divergence pairs, 12 scalar sign pairs, 162 scale checks, 144 phase conversions and zero-mode rejection |
| Threading and Weyl projections | 165 rate shifts, 48 endpoint paths, 75 scalar cases, 27 Weyl projections and 240 tensor derivatives |
| Source recovery | Eight source files in three manifests. For v1.1.6 expect 101 numbered rows and 146 labels. For v1.2.5 expect 116 rows and 164 labels. |

For the optional companion check, run `python3 scripts/test-interpretation.py --companion ../companion` with a [v1.0.0 checkout](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/12796a19f7a920608a0538f90bf7fdb7ef72e727) in that directory, preserving file bytes. Expect 122 manifest entries and ten verified files.

Choose a fresh extraction path on a second run. [Offline recovery and exact digests](SOURCE-RECOVERY.md#public-manuscript-intakes). Check [Lean pilots](https://github.com/timgebbie/frame-covariant-cmb-lean/actions?query=branch%3Amain) against the printed SHA before citing a build. [Full reproduction](README.md#reproduce) uses the pinned cloud toolchain. Source review can start without Lean or an earlier chat.

## Future situation

**Next task · v1.1.6 reconciliation.** Complete [step 2](CONTRACTS.md#independent-claim-reviews-and-comparison). Check the 67 [exports](theorem-map.csv) outside the current [dependency closure](evidence/programme-ii/v1.1.6-dependencies.csv) and record the role and limits of each. Reconcile all 26 [claim links](claim-coverage.csv) against the 21 [groups](certificate-groups.csv), including C2–T16, C4–T15, C8–T03 and C8–T10. Keep the original claim assignment of each declaration intact. Verify the [evidence](evidence/programme-ii/v1.1.6-evidence.csv) and [links](evidence/programme-ii/v1.1.6-links.csv) against the [source ledger](evidence/programme-ii/v1.1.6-claims.csv) and compiled dependencies before step 3.

Read v1.2.5 independently, then reconcile both editions with the Lean declarations. Keep C9 and C10 provisional. At step 5, once the claim inventory and proof contracts are accepted, apply the [README transition](VERSION_POLICY.md#11-scientific-documentation-and-visual-structure) even where proofs remain open. Preserve the released diagram pending separate review and approval.

**README presentation at the end of the review.** Under [Current situation](README.md#current-situation), keep the opening Programme II paragraph separate. Condense only the older review summaries after it and before “Programme I is complete” into at most two paragraphs. Link to the [full stage records](AUDIT.md#programme-ii-source-review) and retain the evidence and recovery links. Leave Programme I intact. The agreed table and diagram sequence in §11 is unchanged.

This is the sole live handoff. [Proof sequence](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Contribution workflow](CONTRIBUTING.md) · [Earlier history](history/HANDOFF.md)
