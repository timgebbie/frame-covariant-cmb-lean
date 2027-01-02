# Continue on main

## Current situation

**Programme II · Lean v2.4.3 · development.** All ten primary claims C1–C10 and T00–T30 are certified under their stated hypotheses. [AxisProducts](CMBLean/AxisProducts.lean) completes [T30](CONTRACTS.md#t30) for Paper 1 arXiv v5 (manuscript v1.2.5), Eqs. (J1)–(J6), (68)–(69) and (74). The common-axis products retain the finite-rank diagonal. The coefficient limits leave the integrated error estimates open. [Audit](AUDIT.md#common-axis-products-at-finite-rank). The 921 declarations comprise 563 Programme I and 358 Programme II results. The wider v5 programme has completed 27 of 40 modules.

**Proof checkpoint.** [Run 53319124146](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53319124146) at [3b958422](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/3b958422c2294185c37c431317f54dc8f0e3cff4) restored 692 files and checked all 921 declarations. [Build record](evidence/axis-products/verification.json) · [Printed types](evidence/axis-products/exported-types.json) · [Axioms](evidence/axis-products/axioms.json). Use the build of the exact evidence and documentation checkout for its archive digest.

**Accepted v2.4.2 baseline.** [Run 53282248884](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53282248884) at [1f2faee4](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/1f2faee42ef57c1f73bf76539fd091079a79267c) restored 691 files and checked 910 exports. [TracePairs](evidence/trace-pairs/verification.json) supplied the App. B count in T30.

**Accepted v2.4.1 baseline.** [Run 53175690434](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53175690434) at [14f03438](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/14f034384ab995fe0117dccc6a3aeaf4bc45a4ea) restored 687 files and checked 903 exports. [SmallRanks](evidence/small-ranks/verification.json) completed [T29](CONTRACTS.md#t29).

**Accepted v2.4.0 baseline.** [Run 53164499860](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53164499860) at [d9d50571](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/d9d50571b45c912ccf2ac1a296c11dd8762c08d5) restored 683 files and checked 895 exports. The [contract review](PROOF-ORDER.md#contract-review-at-v240) then recorded 16 modules, 48 comparisons and 93 records.

**Accepted v2.3.9 baseline.** [Run 53131806795](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53131806795) at [7362ef1a](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/7362ef1a8c66402ff3dbb2fcfdc043b771a1cfe8) restored 683 files. [BoostProjection](CMBLean/BoostProjection.lean) establishes Paper 1 arXiv v5 (manuscript v1.2.5), App. I, Eq. (I10) and the adjacent bolometric weights. [Audit](AUDIT.md#fixed-rank-projection-and-the-cutoff-at-three). [T28](CONTRACTS.md#t28) and [C9](README.md#v5-c9) are CERTIFIED under their fixed-rank and common-ray hypotheses. T21–T28 and C10 are CERTIFIED within their stated domains. The 895 exports comprise 563 Programme I results and 12, 49, 23, 46, 36, 46, 53 and 67 in T21–T28 respectively. C1–C8, T00–T20 and their 26 links are unchanged. At that checkpoint 24 modules were complete and 16 were unallocated.

**Proof checkpoint.** [Run 53129044767](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53129044767) at [5454a937](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/5454a937549d509d73e5040a6134eb4fa93fc484) restored 680 files. [Build record](evidence/boost-projection/verification.json) · [Printed types](evidence/boost-projection/exported-types.json) · [Axioms](evidence/boost-projection/axioms.json). The follow-up records certification and updates evidence, tests, the C9 outline and documentation with identical Lean inputs. Use the build for the exact checkout when comparing source digests.

**Accepted v2.3.8 baseline.** [Run 53100020327](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53100020327) at [1e9165f6](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/1e9165f6e89514dca05f642f0aef4d85d7283166) restored 679 files and checked 880 exports. [LiftCancellation](evidence/lift-cancellation/verification.json)

**Accepted v2.3.7 baseline.** [Run 52990072824](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52990072824) at [d88838ae](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/d88838aead816f66be21ec3ecbbeabcaae0b092d) restored 675 files and checked 860 exports. [HorizontalLift](evidence/horizontal-lift/verification.json)

**Accepted v2.3.6 baseline.** [Run 52910143352](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52910143352) at [84cc949d](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/84cc949d296b3cb6dc1fdcb01c54d6641c48f5ba) restored 671 files and checked 844 exports. [TiltDerivative](evidence/tilt-derivative/verification.json)

**Accepted v2.3.5 baseline.** [Run 52855667924](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52855667924) at [f7c87ea6](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/f7c87ea6bf31ec037a632dc12165f93227cbe3f3) restored 667 files and checked 828 exports. [TransportMoment](evidence/transport-moment/verification.json)

**Accepted v2.3.4 baseline.** [Run 52781377671](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52781377671) at [e647a85f](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/e647a85f832dc87f5c1604c0189d8b823311e4a8) restored 663 files and checked 814 exports. [EnergyRatio](evidence/energy-ratio/verification.json)

**Accepted v2.3.3 baseline.** [Run 52725098455](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52725098455) at [80d31008](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/80d31008beb2fc73f7a28bf9152d3069a74289b7) restored 659 files and checked 796 exports. [SpatialSlots](evidence/spatial-slots/verification.json)

**Accepted v2.3.2 baseline.** [Run 52718959693](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52718959693) at [a463d7b6](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/a463d7b6c1b60296c1bd6fe4efdb9c672fc34d1b) restored 655 files and checked 775 exports. [IncomingSky](evidence/incoming-sky/verification.json)

**Accepted v2.3.1 baseline.** [Run 52677237437](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52677237437) at [38f58b72](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/38f58b7293154af79ff528bc3e8c95ed7243dd50) restored 651 files and checked 759 exports. [NormalisedFlow](evidence/normalised-flow/verification.json)

**Accepted v2.3.0 baseline.** [Run 52563544649](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52563544649) at [a28b6ab6](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/a28b6ab692532a005b29e0924d353e600c4ae7a3) restored 647 files and checked 744 exports. [ShellCharts](evidence/shell-charts/verification.json)

**Accepted v2.2.6 baseline.** [Run 52509311664](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52509311664) at [49aad26e](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/49aad26e702b6a7da09156cdf7c831f58a882c62) restored 643 files and checked 729 exports. [CoherentPower](evidence/coherent-power/verification.json)

**Accepted v2.2.5 baseline.** [Run 52458145913](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52458145913) at [7e18948e](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/7e18948e7dc252ff32d677c0ce853da72cbb9ff7) restored 639 files and checked 708 exports. [DistributedSky](evidence/distributed-sky/verification.json)

**Accepted v2.2.4 baseline.** [Run 52356761591](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52356761591) at [f1044ba2](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/f1044ba20bc196b05d59d98c0bd3d74bc73635b2) restored 635 files and checked 693 exports. [PotentialSplit](evidence/potential-split/verification.json)

**Accepted v2.2.3 baseline.** [Run 52302739803](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52302739803) at [f03a4009](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/f03a4009c078cb3c1bffb0c815ee92ebc2e26d88) restored 631 files and checked 679 exports. [ForegroundWeights](evidence/foreground-weights/verification.json)

**Accepted v2.2.2 baseline.** [Run 52252303424](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52252303424) at [f62ceba4](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/f62ceba4e37bde37087ab92f04a4870dfbd6f35d) restored 627 files and checked 662 exports. [ObserverKernel](evidence/observer-kernel/verification.json)

**Accepted v2.2.1 baseline.** [Run 52214346436](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52214346436) at [64ec11b6](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/64ec11b66f457f801ffb5b597fe78d84020c01c6) restored 623 files and checked 647 exports. [ObservationBounds](evidence/observation-bounds/verification.json)

**Accepted v2.2.0 baseline.** [Run 52140273245](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52140273245) at [8fbd5deb](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/8fbd5deb1ee2e55c9d0c60dae0e62b7cc404e211) restored 619 files and checked 633 exports. [TimeEnergy](evidence/time-energy/verification.json)

**Accepted v2.1.6 baseline.** [Run 52134901464](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52134901464) at [f24d0a1b](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/f24d0a1b55d2b969e79181bc12c58300bb564b8a) restored 615 files and checked 624 exports. [CollisionRanks](evidence/collision-ranks/verification.json)

**Accepted v2.1.5 baseline.** [Run 52121569810](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52121569810) at [e74df02d](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/e74df02d148d62e04430849bb1cd0420a040a97b) restored 611 files and checked 615 exports. [DensitySource](evidence/density-source/verification.json)

**Accepted v2.1.4 baseline.** [Run 52117218037](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52117218037) at [c95e18d6](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/c95e18d6a3a2a700e7503986792a90666bcf2ece) restored 607 files and checked 605 exports. [ThomsonGain](evidence/thomson-gain/verification.json)

**Accepted v2.1.3 baseline.** [Run 52064372250](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52064372250) at [87d7c486](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/87d7c4860cda90e22538ee6154f0e5622ee73313) restored 603 files and checked 592 exports. [BrightnessMean](evidence/brightness-mean/verification.json)

**Accepted v2.1.2 baseline.** [Run 52058568801](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52058568801) at [bc53f52e](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/bc53f52ee2f714bd6ad607d2f297359d2ccecc53) restored 599 files and checked 580 exports. [SkyTails](evidence/sky-tails/verification.json)

**Accepted v2.1.1 baseline.** [Run 51980790063](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51980790063) at [71738ca6](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/71738ca6c41fffb01deb1e74ddd41b6a37aaf1c8) restored 595 files and checked 575 exports. [FiniteVelocity](evidence/finite-velocity/verification.json) · [LowVelocity](evidence/low-velocity/verification.json) · [Approved figure](figures/claims.svg)

**Paper 1 editions.** Programme I uses **arXiv v4 (manuscript v1.1.6)**. Programme II uses **arXiv v5 (manuscript v1.2.5)**. [Reference convention](VERSION_POLICY.md#paper-1-references) · [Audit](AUDIT.md#electron-density-modulation)

[Step 4](CONTRACTS.md#independent-claim-reviews-and-comparison) uses v5 numbering for the [opening](AUDIT.md#opening-claims-across-editions), [Sec. II](AUDIT.md#conventions-across-editions), [Sec. III](AUDIT.md#radiation-hierarchy-across-editions), [Sec. IV with App. J](AUDIT.md#weakly-nonlinear-transport-across-editions), [Sec. V](AUDIT.md#lensing-and-aberration-across-editions), [Sec. VI](AUDIT.md#frame-covariance-across-editions), [Sec. VII](AUDIT.md#quartic-lensing-across-editions), [Sec. VIII with the end matter](AUDIT.md#conclusions-across-editions), [Apps. A and B](AUDIT.md#harmonic-conventions-and-trace-counting-across-editions), [App. C](AUDIT.md#quartic-remainder-across-editions), [App. D](AUDIT.md#the-moving-projector-across-editions), [App. E](AUDIT.md#tensor-shear-and-intrinsic-curvature-across-editions), [App. F](AUDIT.md#signed-bending-and-source-displacement-across-editions), [App. G](AUDIT.md#emission-and-observer-maps-across-editions), [App. H](AUDIT.md#source-distance-and-remapping-across-editions) and [App. I](AUDIT.md#collisionless-transport-across-editions). The [ledger](evidence/programme-ii/coverage.csv) covers V4-001–164 and V5-001–229. Step 4 is complete. Of the revised observations, 127 have at least one open or conditional relation, including 68 with evidence for part of the statement. All 1,127 declaration links from the v1.1.6 reading have been compared. The citation discrepancy at V5-064 remains recorded. The independent readings are intact. These are the intake counts before the T21 proofs. See the [live register](evidence/programme-ii/v1.2.5-groups.csv) for current certification.

**Accepted v2.0.44 baseline.** [Run 51971315216](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51971315216) restored 585 files at [3247da7e](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/3247da7e6c96dcba6efb68c6f93fb71653e8c98b). All 563 Programme I declarations and their transitive axiom sets agreed. [Identifier and edition policy](VERSION_POLICY.md#universal-claim-and-certificate-identifiers)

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
| Release and evidence | 563 released exports, 921 active, 21 released groups, 26 claim links, 164 observations and 1,127 evidence links |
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
| Edition checks | 101 v4 and 116 v5 numbered rows, 21 inherited groups, ten newly certified groups, 27 allocated modules and ten v5 claim links. |
| Export register | 563 preserved, 921 active, one temporary extension and 90 rejected mutations. |
| Density modulation | 600 reconstructions, 360 detected duplications and 360 omissions, 360 cubic residual checks. |
| Thomson gain | 1,210 exact angular tests through rank ten, 40 mixed-sky evaluations and 30 finite tilt checks. |
| Brightness and mean | 45 exact cap tests at ranks 0–8, six streaming balances with zero and nonzero collision means. |
| Sky series | 700 projected tails and first derivatives, 537 nonzero derivative tails. |
| High-rank scattering | 290 signed projections at ranks 4–32 with 58 growing inputs, 116 temperature conversions and 210 exact Doppler residuals. |
| Time and energy | 405 Taylor paths, 108 mixed-term omissions detected, 162 energy-only checks, 1,215 map separations and 85 boosted moments. |
| Observation bounds | 2,605 signed map and tilt checks, 185 sharp bounds, 27 finite bands and nine compact spectra. |
| Observer endpoint | 84 weights, 20 excluded denominators, 576 exact angular projections and 96 cutoff comparisons. |
| Foreground weights | 24 screen pairs, 768 ratios, 24 excluded endpoints, 320 near-source checks and 20 integration-range controls. |
| Signed potential difference | 528 exact profile comparisons and 1,584 shared cutoffs. |
| Distributed sky | 100 continuous cases including 36 zeros, 300 finite shells and 300 signed plane pairs. |
| Coherent power | 625 complex mode comparisons, 540 detected omissions, 625 phase and amplitude cases and 320 nonzero reversals. |
| Shell charts | 480 affine checks including 120 constant boosts. Omitting the energy rate changes 306 derivatives and omitting the direction rate changes 360. |
| Energy normalisation | 336 exact rates and 1,008 supplied sources. Each incorrect energy factor fails in 180 cases. The controls include 48 zero rates and 120 equal-energy pairs. |
| Incoming sky | 168 rays with 117 shifted emission times, 840 samples, 426 wrong-energy disagreements, 126 changes of brightness under a different receiver and six section controls. |
| Spatial projection | 108 fixed inputs, 90 variations missed by freezing the projector, 84 slot tests and 720 exact ray cases. Dropping the connection changes 675 contractions and confusing the parameters changes 376. |
| Logarithmic energy ratio | 1,008 moving-frame cases at three energies each, 84 coincident histories, 166 crossings with unit ratio and nonzero rate, 438 failures each for omission and reversal, 360 for frozen direction |
| Brightness transport | 1,296 spectral pairs, 216 zero residuals, 720 quartic errors, 240 constant nonunit comparisons with nonzero residuals, 936 missing Doppler derivatives and 864 nonzero boundary corrections |
| Tilt derivative | 98 inverse aberration checks, 50 forward-sign failures, 720 matrix entries, 324 bracket reversals, 264 omitted and 144 misplaced normalisations detected, 2,880 finite remainders |
| Horizontal lift | 108 families, 756 exact samples, 36 frozen-projector failures including 12 from expansion alone, 60 sign reversals, 756 connection and 432 energy-ratio omissions detected |
| Lift cancellation | 324 families, 2,268 exact samples, 864 changed vertical tangents, 1,452 doubled shifts, 648 wrong ray derivatives, 180 doubled first variations, 108 missing expansion terms including 36 constant longitudinal cases, 162 varying longitudinal cases |
| Boost projection | 364 exact axial projections including 314 non-neighbours, 25 changed weights, 12 nonzero dipole corrections, 154 cutoff comparisons including 21 lost contributions |
| Accepted proof order | 26 original claim links, 146 original routed comparisons, 40 planned modules, 42 direct dependencies, 2,080 exact angular projections and 864 further sparse cases. |
| Contract review at v2.4.0 | 16 modules, 11 contracts, 48 comparisons and 93 records. Direct CDM rows at two and three, the signed inset and 64 pairs of shear weights. |
| Low CDM ranks | 54 exact superpositions, both low rows and the full and truncated first inset values. |
| Trace pairs | 203 component placements and three nonzero trace controls. |
| Axis products | 32 exact radial projections, 16 diagonal controls, four limit samples and the perpendicular shift. |
| Low ranks | 1,400 dipoles, 175 quadrupole shifts (95 nonzero) and three octupole orders. |
| Complete comparison | 404 comparisons in 1,303 rows, 1,127 original links, 60 cross-references and 357 distinct exports. For v5 App. I expect 160 shell and brightness cases, 90 commutators, 96 lift variations and 510 angular coefficients. |
| Source recovery | Eight source files in three manifests. For v1.1.6 expect 101 numbered rows and 146 labels. For v1.2.5 expect 116 rows and 164 labels. |

For the optional companion check, run `python3 scripts/test-interpretation.py --companion ../companion` with a [v1.0.0 checkout](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/12796a19f7a920608a0538f90bf7fdb7ef72e727) in that directory, preserving file bytes. Expect 122 manifest entries and ten verified files.

Choose a fresh extraction path on a second run. [Offline recovery and exact digests](SOURCE-RECOVERY.md#public-manuscript-intakes). Check [Lean pilots](https://github.com/timgebbie/frame-covariant-cmb-lean/actions?query=branch%3Amain) against the printed SHA before citing a build. [Full reproduction](README.md#reproduce) uses the pinned cloud toolchain. Source review can start without Lean or an earlier chat.

## Future situation

**Next task · v2.4.4 · StencilBounds.** Open the [integrated stencil contract](CONTRACTS.md#aligned-local-sources) with the T16 split in Paper 1 v5 (v1.2.5), [Eq. (71)](evidence/programme-ii/v1.2.5-claims.csv#L134). For a C³ interpolation on the four-rank interval, bound the second difference and centred slope error for steps one and two. Test linear data and alternating samples. Reserve the integral limit in Eqs. (J7)–(J8) for IntegratedAxis in the same group.

**Release path.** Five modules remain in the aligned sequence, starting with StencilBounds. Eight more, including FiniteLens, belong to the joint review. Review all qualifications, independently recover the sources and run the [release checks](VERSION_POLICY.md#12-reproducibility-release-integrity-and-tagging) at the exact accepted revision. The closing family is provisionally v2.5.x. No tag or publication is authorised by this checkpoint.

**Audit order and rendering.** Prepend each new review directly below the [source review navigation](AUDIT.md#programme-ii-source-review). Keep its derivation, hypotheses, counterexamples, outstanding tests and build evidence together. Update the [audit index](AUDIT.md#programme-ii-audit-index) in descending version order. Retain earlier qualifications and failed checks. Inspect the GitHub preview in both programmes, including the last equations of Programme I. The repaired v2.0.42 GitHub preview rendered all 1,065 expressions through the final Programme I equation. Earlier failures occurred at different counts. Use plain type for simple quantities, protect inline subscripts and stars, and separate displays from lists.

**README presentation.** Keep the six v4 review rows, Programme I entries, diagram and caption intact. Maintain the [four v5 sections](VERSION_POLICY.md#programme-ii-in-the-readme) together as proofs are accepted. For each new proof, add a short physical result, its assumptions, v5 reference and Lean link in Current situation. Update the affected claim, detailed proof, group table, verification links and future work. Retain the displayed equations and distinguish proved results from open work. In both v5 group tables use plain T identifiers and a bold status followed by the linked contract description. Keep individual module records in Verification. The [cumulative figure](figures/claims.svg) uses approved revision 3. Preserve its spacing and the [released Mermaid source](history/Programme-I-figure.md).

This is the sole live handoff. [Proof sequence](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Contribution workflow](CONTRIBUTING.md) · [Earlier history](history/HANDOFF.md)
