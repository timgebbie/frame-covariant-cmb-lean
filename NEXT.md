# Continue on main

## Current situation

**Programme II · Lean v2.0.40 · development.** [Step 4](CONTRACTS.md#independent-claim-reviews-and-comparison) covers the [opening](AUDIT.md#opening-claims-across-editions), [Sec. II](AUDIT.md#conventions-across-editions), [Sec. III](AUDIT.md#radiation-hierarchy-across-editions), [Sec. IV with App. J](AUDIT.md#weakly-nonlinear-transport-across-editions), [Sec. V](AUDIT.md#lensing-and-aberration-across-editions), [Sec. VI](AUDIT.md#frame-covariance-across-editions), [Sec. VII](AUDIT.md#quartic-lensing-across-editions), [Sec. VIII with the end matter](AUDIT.md#conclusions-across-editions), [Apps. A and B](AUDIT.md#harmonic-conventions-and-trace-counting-across-editions), [App. C](AUDIT.md#quartic-remainder-across-editions), [App. D](AUDIT.md#the-moving-projector-across-editions), [App. E](AUDIT.md#tensor-shear-and-intrinsic-curvature-across-editions), [App. F](AUDIT.md#signed-bending-and-source-displacement-across-editions), [App. G](AUDIT.md#emission-and-observer-maps-across-editions) and [App. H](AUDIT.md#source-distance-and-remapping-across-editions). The [ledger](evidence/programme-ii/coverage.csv) covers V4-001–164, V5-001–200 and V5-214–229, plus selected supporting passages. All 1,127 declaration links from the v1.1.6 reading have been compared. The citation discrepancy at V5-064 remains recorded. The independent readings are intact. No Programme II certificate has been assigned.

**Verified v2.0.39 comparison of App. G.** [Run 51907561058](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51907561058) at [68ef4926](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/68ef4926f7c8c1b17fa4086a2f9bc1fa76494697) restored 578 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51907561058/artifacts/17896667880) contains the source ZIP for that commit with SHA-256 `afd2b8698243384488995857cdc88790a28a5f4a4ac59015b384088e60d30883`. The subsequent documentation commit changes only AUDIT.md and NEXT.md.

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
python3 scripts/test-reconciliation.py
python3 scripts/test-reading.py
python3 scripts/test-coverage.py
python3 scripts/check-editions.py --extract ../paper1-intakes
python3 scripts/test-reading.py --source ../paper1-intakes/v1.2.5
python3 scripts/test-coverage.py --source ../paper1-intakes/v1.2.5 --source-v4 ../paper1-intakes/v1.1.6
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
| Reconciliation | 357 named exports, 139 dependencies, 42 separate results and 25 auxiliaries. Of 26 relations, 22 are direct, two reuse an existing proof, one compares coefficients and one checks normalisation. |
| Independent reading | 229 observations for v1.2.5, 116 numbered rows, 164 labels, three figures and four tables. The source option checks all 11 members. |
| Comparison through App. H and App. J | 378 comparisons, 1,127 original links and 357 distinct exports. The 12 App. H references reuse earlier links. Check 288 foreground cases, 384 cutoffs, 60 triangular integrals, 144 plane and slab tests and 15 Fourier power differences. |
| Source recovery | Eight source files in three manifests. For v1.1.6 expect 101 numbered rows and 146 labels. For v1.2.5 expect 116 rows and 164 labels. |

For the optional companion check, run `python3 scripts/test-interpretation.py --companion ../companion` with a [v1.0.0 checkout](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/12796a19f7a920608a0538f90bf7fdb7ef72e727) in that directory, preserving file bytes. Expect 122 manifest entries and ten verified files.

Choose a fresh extraction path on a second run. [Offline recovery and exact digests](SOURCE-RECOVERY.md#public-manuscript-intakes). Check [Lean pilots](https://github.com/timgebbie/frame-covariant-cmb-lean/actions?query=branch%3Amain) against the printed SHA before citing a build. [Full reproduction](README.md#reproduce) uses the pinned cloud toolchain. Source review can start without Lean or an earlier chat.

## Future situation

**Next task · App. I.** Complete step 4 with [V5-201–213](evidence/programme-ii/v1.2.5-claims.csv), Eqs. (I1)–(I10) and the adjoining text. Follow the [change of threading contract](CONTRACTS.md#sequential-lean-work-after-reconciliation). Separate the identity on the null shell from uniqueness along a chosen ray. Check the energy normalisation, the third and fourth Doppler powers, the commutator sign, horizontal and vertical compensation, the redshift derivative and both angular projections. Include zero and varying tilt, the dipole and rank two. Reconcile all 229 observations against the printed types, retaining the existing comparisons at V5-201 and V5-202. Reuse earlier links without increasing the original count. Report any gaps before step 5.

Record each relation to groups and declarations in `evidence/programme-ii/coverage.csv` under [§9.1](VERSION_POLICY.md#91-intake-and-gap-analysis). For each unresolved relation specify the missing argument, affected conclusion and next test. Keep C9 and C10 provisional. At step 5, once the claim inventory and proof contracts are accepted, apply the [README transition](VERSION_POLICY.md#11-scientific-documentation-and-visual-structure) even where proofs remain open. Preserve the released diagram pending separate review and approval.

**Audit order and rendering.** Prepend each new review directly below the [source review navigation](AUDIT.md#programme-ii-source-review). Keep its derivation, hypotheses, counterexamples, outstanding tests and build evidence together. Update the [audit index](AUDIT.md#programme-ii-audit-index) in descending version order. Retain earlier qualifications and failed checks. Inspect the GitHub preview in both programmes, including the last equations of Programme I. The v2.0.38 preview stopped rendering after 1,600 maths items. Use plain type for simple quantities, protect inline subscripts and stars, and separate displays from lists.

**README presentation.** The [V4 review table](README.md#current-situation) now summarises all 164 observations in manuscript order. Keep the opening Programme II paragraph separate, the six rows and links to the [full audit](AUDIT.md#programme-ii-source-review) intact and the accompanying summary to at most two paragraphs. Add the substantive Programme II proof detail as Lean development begins. Preserve Programme I. The agreed claim, certificate and diagram sequence in §11 is unchanged.

This is the sole live handoff. [Proof sequence](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Contribution workflow](CONTRIBUTING.md) · [Earlier history](history/HANDOFF.md)
