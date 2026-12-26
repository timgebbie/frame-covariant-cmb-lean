# Continue on main

## Current situation

**Programme II · Lean v2.1.0 · pinned build pending.** T21 has five proposed exports in [FiniteVelocity](CMBLean/FiniteVelocity.lean). Review the printed types and axiom sets before accepting any new result.

**Accepted v2.0.44 baseline.** The [register](README.md#programme-ii--certificate-groups) preserves the released C1–C8, T00–T20 and 26 links. C9 and C10 are OPEN. [T21–T28](CONTRACTS.md#programme-ii-certificate-groups) cover 24 of 40 planned modules. The [232 outstanding records](evidence/programme-ii/gap-routing.csv) remain in scope. There are 563 active declarations and no new Lean export.

**Paper 1 editions.** Programme I uses **arXiv v4 (manuscript v1.1.6)**. Programme II uses **arXiv v5 (manuscript v1.2.5)**. [Reference convention](VERSION_POLICY.md#paper-1-references) · [Audit](AUDIT.md#reuse-and-new-certificate-groups)

[Step 4](CONTRACTS.md#independent-claim-reviews-and-comparison) uses v5 numbering for the [opening](AUDIT.md#opening-claims-across-editions), [Sec. II](AUDIT.md#conventions-across-editions), [Sec. III](AUDIT.md#radiation-hierarchy-across-editions), [Sec. IV with App. J](AUDIT.md#weakly-nonlinear-transport-across-editions), [Sec. V](AUDIT.md#lensing-and-aberration-across-editions), [Sec. VI](AUDIT.md#frame-covariance-across-editions), [Sec. VII](AUDIT.md#quartic-lensing-across-editions), [Sec. VIII with the end matter](AUDIT.md#conclusions-across-editions), [Apps. A and B](AUDIT.md#harmonic-conventions-and-trace-counting-across-editions), [App. C](AUDIT.md#quartic-remainder-across-editions), [App. D](AUDIT.md#the-moving-projector-across-editions), [App. E](AUDIT.md#tensor-shear-and-intrinsic-curvature-across-editions), [App. F](AUDIT.md#signed-bending-and-source-displacement-across-editions), [App. G](AUDIT.md#emission-and-observer-maps-across-editions), [App. H](AUDIT.md#source-distance-and-remapping-across-editions) and [App. I](AUDIT.md#collisionless-transport-across-editions). The [ledger](evidence/programme-ii/coverage.csv) covers V4-001–164 and V5-001–229. Step 4 is complete. Of the revised observations, 127 have at least one open or conditional relation, including 68 with evidence for part of the statement. All 1,127 declaration links from the v1.1.6 reading have been compared. The citation discrepancy at V5-064 remains recorded. The independent readings are intact. No Programme II certificate has been assigned.

**Previous build and rendering.** The [final v2.0.43 run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51969505633) at [34b0f11b](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/34b0f11bd86c9374ca674f2e9fe310334d19fad6) restored 581 files. Its [source archive in the build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51969505633/artifacts/17921205659) matched the independently assembled ZIP with SHA-256 `a277fa8dadf56d6eda54f169c3a313cd90f9fb5ec33f2571c00fcd7248f3ab20`. All 563 printed types and axiom sets agreed.

**Accepted v2.0.42 Step 5 baseline.** [Run 51964610476](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51964610476) at [b5a2ae29](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/b5a2ae29270c7258999e45e51676fc1a777430cd) restored 581 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 27 test scripts passed. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51964610476/artifacts/17919445211) contains the source ZIP for that commit with SHA-256 `bfe562968106d7d976453d6b5ca9b7b1bc67dbfb3c000c55ace8fb9533df7582`. The [final v2.0.42 build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51965984561) verified the documentation revision at [9fb98c82](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/9fb98c827674205f806defa3a7e5955704780de2).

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
python3 scripts/test-proof-order.py
python3 scripts/test-export-register.py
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
| Edition checks | 101 v4 and 116 v5 numbered rows, 21 inherited groups, eight open groups, 24 allocated modules and ten v5 claim links. |
| Export register | 563 preserved, 563 active, one temporary extension and 16 rejected mutations. |
| Accepted proof order | 26 original claim links, 146 outstanding comparisons, 40 planned modules, 42 direct dependencies and 2,080 exact angular projections. |
| Complete comparison | 404 comparisons in 1,303 rows, 1,127 original links, 60 cross-references and 357 distinct exports. For v5 App. I expect 160 shell and brightness cases, 90 commutators, 96 lift variations and 510 angular coefficients. |
| Source recovery | Eight source files in three manifests. For v1.1.6 expect 101 numbered rows and 146 labels. For v1.2.5 expect 116 rows and 164 labels. |

For the optional companion check, run `python3 scripts/test-interpretation.py --companion ../companion` with a [v1.0.0 checkout](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/12796a19f7a920608a0538f90bf7fdb7ef72e727) in that directory, preserving file bytes. Expect 122 manifest entries and ten verified files.

Choose a fresh extraction path on a second run. [Offline recovery and exact digests](SOURCE-RECOVERY.md#public-manuscript-intakes). Check [Lean pilots](https://github.com/timgebbie/frame-covariant-cmb-lean/actions?query=branch%3Amain) against the printed SHA before citing a build. [Full reproduction](README.md#reproduce) uses the pinned cloud toolchain. Source review can start without Lean or an earlier chat.

## Future situation

**Next task · v2.1.x · T21.** Begin the [finite projection](AUDIT.md#first-finite-projection) in FiniteVelocity. Combine the neighbouring input ranks for a finite sky. At rank four with a = 1 and d = 0, v5 Eq. (40) gives 5/11. The 1/2 in v4 Eq. (40) is its limit. Check the hypotheses, printed statement, transitive axioms and [export record](PROOF-ORDER.md#before-the-first-export) before LowVelocity. Keep T21 open until evidence warrants a status change. Preserve the Programme I release. No tag or new release is planned at this step.

**Audit order and rendering.** Prepend each new review directly below the [source review navigation](AUDIT.md#programme-ii-source-review). Keep its derivation, hypotheses, counterexamples, outstanding tests and build evidence together. Update the [audit index](AUDIT.md#programme-ii-audit-index) in descending version order. Retain earlier qualifications and failed checks. Inspect the GitHub preview in both programmes, including the last equations of Programme I. The repaired v2.0.42 GitHub preview rendered all 1,065 expressions through the final Programme I equation. Earlier failures occurred at different counts. Use plain type for simple quantities, protect inline subscripts and stars, and separate displays from lists.

**README presentation.** Keep the six v4 review rows, Programme I entries, diagram and caption intact. Maintain the [four v5 sections](VERSION_POLICY.md#programme-ii-in-the-readme) together as proofs are accepted. Add printed declarations, hypotheses and evidence at each change. Review the cumulative diagram separately before integration.

This is the sole live handoff. [Proof sequence](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Contribution workflow](CONTRIBUTING.md) · [Earlier history](history/HANDOFF.md)
