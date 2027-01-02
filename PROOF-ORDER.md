# Programme II proof order

**Step 5 · v2.0.42 scope accepted · v2.0.44 group register · v2.3.9 fixed-rank projection and certification of T28 and C9 · v2.4.0 [contract review](#contract-review-at-v240) · v2.4.1 [low CDM ranks](AUDIT.md#the-cdm-quadrupole-and-octupole) · v2.4.2 [trace count](AUDIT.md#labelled-traces-and-the-mixed-shear-coefficient) · v2.4.3 [axis products](AUDIT.md#common-axis-products-at-finite-rank).** [Comparison](AUDIT.md#step-4-reconciliation) · [Decision record](AUDIT.md#paper-1-editions-and-accepted-proof-order) · [Detailed contracts](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Next action](NEXT.md#future-situation)

**Paper 1 editions.** Programme I uses **arXiv v4 (manuscript v1.1.6)**. Programme II uses **arXiv v5 (manuscript v1.2.5)**. All manuscript references in the module tables use v5. Reuse names the v4 groups. [Reference convention](VERSION_POLICY.md#paper-1-references)

## Claim inventory

**One register for both programmes.** Each C number identifies one physical claim. Each T number identifies one certificate group with a fixed statement, domain and hypotheses. A different equation number changes the reference only. A stronger conclusion or wider domain requires a new contract and a new T number. A distinct primary physical conclusion also requires a new C number. [New groups](CONTRACTS.md#programme-ii-certificate-groups) · [Register](evidence/programme-ii/v1.2.5-groups.csv)

Retain the eight claims in their [released form](claim-coverage.csv). The second column below reproduces the [26 links](evidence/programme-ii/v1.1.6-groups.csv), including their restricted uses. The third column gives the further work for v1.2.5. Only the evidence within the old hypotheses transfers. The [README](README.md#programme-ii--primary-claims) distinguishes the proved parts from the remaining obligations.

| Claim | v4 released groups | v5 question and boundary |
|---|---|---|
| C1 | T00 T01 T02 T03 T04 T05 T16 | Eqs. (15)–(22), (36)–(40), Tab. I and App. J. Extend the finite hierarchy to the two velocity products and conditional scattering projections. Keep the common-axis estimates separate from the general projection. |
| C2 | T06 T07 T08 T09 T10 T16 | Sec. VI and App. D. Match the selected characteristic and physical endpoint data. T16 compares aligned coefficients only. The operator statement belongs to C9 below. |
| C3 | T11 T12 T13 T15 | Eq. (50), Tab. III and App. F. Recover both scalar gradients using the same kernel restriction and field inputs. Check the signed finite path separately. |
| C4 | T14 T15 | Sec. V and App. H. Retain efficiency at a specified distance. T15 fixes normalisation only. Moving the remapping through a source integral is C10 below. |
| C5 | T20 | App. G. Extend the background to time and energy. Require uniform bounds for all five residual components and baryon-frame tight coupling. |
| C6 | T17 T18 | Sec. VII and App. C. Keep independent fields, spectral identification almost everywhere and fixed-rank concentration. Isolate the weaker cubic symmetry statement. |
| C7 | T19 | Sec. VII. Keep common moments and independent sampling. Require absolute integrability for the integrated power identity. |
| C8 | T03 T10 T20 | Tab. II and App. E. T20 reuses T03 through sky_shear_operator and T10 through sky_frame_variation. Test the nonzero-mode obstruction to scalar representation. No tensor amplitude follows. |

The two additional primary claims are C9 and C10. C9 is CERTIFIED on the common domain of T26–T28. T26 establishes v5 Eqs. (I1)–(I2) and the common-data consequence between them. T27 compares the two redshift rates in Eq. (I3) and transports brightness in Eq. (I4). T28 gives the commutator and energy normalisation in Eq. (I5) and the lift comparison in Eqs. (I6)–(I7). The angular cancellation and redshift shift in Eqs. (I8)–(I9) now follow at fixed rank. Eq. (I10) and the bolometric projection use Newtonian input modes. Truncation can remove a required neighbour. C10 is CERTIFIED under the T24 and T25 hypotheses. The scattering and aligned estimates build on C1. T23 builds on C5. None needs a separate primary claim at present.

* **C9, collisionless transport** (V5-201–213, App. I). Derive the operator identities on the common shell for arbitrary fields. Deduce equality for common incoming data at fixed physical endpoints. At first order compare the lifts and the retained multipoles at fixed rank. Agreement on one solution in C2 alone cannot determine an operator on test fields.
* **C10, source-distance bias** (V5-193–200, App. H). Determine the signed difference of potentials, evaluate the geometrical ratios and decide when a common remapping is valid. A continuous counterexample and the coherent cross term distinguish this from C4 and from the independent primary power in C6.

### Proof obligations for C9 and C10

Each T identifies a group of results. The five obligations below retain the calculations for C9 and C10. The module names refer to the ordered tables below. T24–T28 are CERTIFIED under their recorded hypotheses. T28 also depends on the shared finite projection T21.

* **T26 · C9 · Common flow and incoming data, v5 Eqs. (I1)–(I2).** ShellCharts proves the change of affine spray on arbitrary differentiable fields. NormalisedFlow gives the inverse energy factor and the corresponding source transformation. IncomingSky derives the common distribution and fixed-receiver moments from a unique transverse hit and common incoming data. ShellCharts, NormalisedFlow and IncomingSky extend the use of T00, T06 and T10. The changed-receiver control uses T07. Test a nonzero residual, since an equality between zero residuals hides the factor.
* **T27 · C9 · Brightness transport, v5 Eqs. (I3)–(I4).** SpatialSlots proves the projection rules of Sec. II A and the local coefficient in Eqs. (17) and (D4). EnergyRatio derives Eq. (I3) in the CDM parameter. TransportMoment uses energy domination, vanishing boundary terms and the T07 brightness transformation to derive the D³ transport factor. A constant nonunit Doppler factor with nonzero residual distinguishes the two weights.
* **T28 · C9 · First variation and projection, v5 Eqs. (I5)–(I10).** TiltDerivative, HorizontalLift, LiftCancellation and BoostProjection use the fixed-rank tests shared with C1 and C2. Derive the streaming compensation, then project with the Newtonian inputs. Require one cancellation of the vertical shift and exhibit a cutoff that loses a neighbouring mode. No uniform rank limit follows.
* **T24 · C10 · Distance dependence, v5 Eqs. (H1)–(H4).** ObserverKernel, ForegroundWeights and PotentialSplit start with the T14 weight from C4. The [T24 review](AUDIT.md#the-signed-difference-of-lensing-potentials) establishes the observer prescription, foreground ratios and signed difference. Equal distances give zero difference without division by a vanishing efficiency.
* **T25 · C10 · Distributed sources, v5 Eq. (H5) and adjoining text.** DistributedSky proves equality for common shifts on source support and gives a continuous counterexample to universal commutation. CoherentPower retains the cross term and gives opposite signs for the same lens. T14 allows an integral exchange and T17 supplies a power expansion. Neither fixes the sign of a correlated correction.

## Reading the order

The [routing table](evidence/programme-ii/gap-routing.csv) gives one row per open or conditional comparison. Join on v4, v5 and classification in [coverage.csv](evidence/programme-ii/coverage.csv). The records column lists one-based CSV records including the header. The join retains **every** witness, printed statement, premise, gap and next test. Follow each key into the [earlier](evidence/programme-ii/v1.1.6-claims.csv) and [revised](evidence/programme-ii/v1.2.5-claims.csv) readings for domains, exclusions and line references. A dash means no item in that column. A row may need several kinds of work.

* **proofs** names the planned modules below. **input** specifies physical data or analytical assumptions that must be supplied independently.
* **limit** records what the proposed proof leaves outside its scope. **source** specifies an attribution, convention, figure or numerical check. Neither closes a proof. Where proofs is empty the substantive issue stays in the comparison ledger.

Read down the tables. Each name abbreviates a planned flat file under CMBLean with extension .lean. Needs lists direct predecessors. Reuse lists existing groups to consult with the hypotheses in the linked contracts and ledger. The agreed order records mathematical prerequisites. Compiled imports will be checked independently. The last column gives a falsification test. A failed test stops the affected inference. Passing a test leaves the proof open.

## Contract review at v2.4.0

**v2.4.3.** All ten primary claims are certified. [T29](CONTRACTS.md#t29) and [T30](CONTRACTS.md#t30) are complete. Of the 40 planned modules, 27 are complete. Five remain in the aligned calculation and eight in the joint review.

**Review at v2.4.0.** The table records the 16 modules then outstanding, grouped into eleven [contracts](CONTRACTS.md#remaining-programme-ii-contracts). The first five cover the aligned calculation, including the deferred App. B trace count. The other six cover the deferred App. F calculation and the joint review. The original module tables below retain the source order. [Audit](AUDIT.md#low-ranks-and-the-remaining-contracts)

Each observation number below has prefix V5- in the [v1.2.5 reading](evidence/programme-ii/v1.2.5-claims.csv). The last two columns count distinct [comparisons](evidence/programme-ii/gap-routing.csv) and [evidence records](evidence/programme-ii/coverage.csv) within each contract. Across contracts there are 48 comparisons and 93 records after removing overlaps. Preserved evidence can support a new proof without adding a gap row. For example, V5-228 records the two acceleration weights in Eq. (J12). V5-227 and V5-229 record the extra assumptions for sampling and cancellation.

| Stage | Contract | Modules in order | V5 observations | Comparisons | Records |
|---|---|---|---|---:|---:|
| v2.4.x | Low CDM ranks | SmallRanks | 113 131 | 2 | 3 |
| v2.4.x | Aligned contractions | TracePairs AxisProducts | 131 162 214 222 | 4 | 5 |
| v2.4.x | Integrated stencil | StencilBounds IntegratedAxis | 133 221 222 227 | 4 | 4 |
| v2.4.x | Growth weighting | MatterFlux GrowthWeight | 223 224 225 226 | 5 | 5 |
| v2.4.x | Sample cancellation | SampleWeights | 227 229 | 2 | 2 |
| v2.5.x | Signed finite ray | FiniteLens | 082 184 185 | 3 | 3 |
| v2.5.x | Scalar modes and kernel | ScalarModes ScalarKernel | 016 017 018 019 024 039 068 098 099 100 103 154 155 158 159 160 | 16 | 44 |
| v2.5.x | Tensor exclusion | TensorExclusion | 181 | 2 | 4 |
| v2.5.x | Scalar Born curl | ScalarCurl | 069 192 | 2 | 3 |
| v2.5.x | Taylor remainders | TaylorSky | 141 165 | 2 | 2 |
| v2.5.x | Moments and translation | OddMoments TranslatedPower | 004 083 125 142 145 148 150 153 | 9 | 21 |

**Before release.** Check the external inputs, source comparisons and exclusions even for the 31 comparisons with no proof module. Reconcile the two editions and the actual compiled dependencies. Reproduce the accepted scope from a clean pinned checkout, verify recovery and distribution digests, then submit the exact revision and release notes for [maintainer approval](VERSION_POLICY.md#12-reproducibility-release-integrity-and-tagging).

## v2.1 · Finite hierarchy and scattering

| Proposed module | Needs | Reuse | Statement and hypotheses | Test and failure |
|---|---|---|---|---|
| FiniteVelocity | - | T01 T02 T04 T09 | For a finite PSTF sky in three dimensions with common orthonormal basis, project multiplication and screened differentiation together at ℓ ≥ 2. Use the weights derived in the audit and prove the v5 Eq. (40) deficit and limit for ℓ > 3. | Upper 5/11 at four. Reject leakage from any non-neighbour. |
| LowVelocity | FiniteVelocity | T04 T09 | Separate the monopole product into rank one and the vanishing angular derivative. Include the rank-two input to the dipole and project the velocity square to its trace-free part. | Angular weight 6/5 at one. Reject loss of the dipole shift at two. |
| SkyTails | - | T01 T02 | For finite partial sums converging with summable uniform bounds on first derivatives in transported frames, commute projection with differentiation and passage to the limit. | A mode of amplitude 1/n and frequency n defeats an amplitude-only derivative bound. |
| BrightnessMean | SkyTails | T00 T01 T07 | For positive mean bounded away from zero, integrable energy moments and a bounded second variation, expand the fourth root to first order. With zero linear collision monopole derive the mean and subtract it in Eq. (37). | Require positive one-third dipole divergence after subtraction. Reject a linear identity at quadratic order. |
| ThomsonGain | LowVelocity | T01 T04 T06 T07 T09 T16 | Project the supplied normalised rest kernel 3(1+μ²)/4 and subtract loss. With the first-order baryon boost obtain dipole relaxation and quadrupole damping. | Gains 1, 0, 1/10. Reject damping 1 at rank two. |
| DensitySource | ThomsonGain BrightnessMean | T00 T01 T09 | Expand the rate once in the fractional density and separate the velocity-density source from the remaining modulation at retained order. | Zero perturbation recovers the mean rate. Reject a doubled velocity-density term. |
| CollisionRanks | DensitySource FiniteVelocity | T03 T04 T05 | Under the supplied boosted intensity law derive the two high-rank velocity products. Bound each weight uniformly and compare with signed Tab. I terms for bounded inputs at the stated order. | Linearisation about isotropy removes both products. Reject an angular derivative on the monopole or a uniform estimate for unbounded inputs. |
| TracePairs | - | T01 T03 | Count surviving labelled contractions against a symmetric trace-free test, including the multiplicities for the two shear slots. | Enumerate the first admissible ranks. Reject any internal trace. |

## v2.2 · Observation and distance

| Proposed module | Needs | Reuse | Statement and hypotheses | Test and failure |
|---|---|---|---|---|
| TimeEnergy | - | T07 T10 T20 | For a twice differentiable isotropic background B(t,E) on a compact neighbourhood obtain the two first variations, zero angular derivative and mixed Taylor term. | B=tE detects a missing mixed term. Time-independent B must recover T20. |
| ObservationBounds | TimeEnergy CollisionRanks | T00 T10 T20 | Decompose the nine first-order components at fixed endpoints. Bound the five outside the transverse pairs by a rank-independent sum under the App. G response, radial and tight-coupling bounds. | A bounded sine with radial frequency ℓ violates a derivative estimate from amplitude alone. |
| FiniteLens | - | T11 T12 T15 | For positive impact parameter differentiate the specified scalar profile and integrate each signed transverse force from the incoming limit to finite radius. | At closest approach require half the full-line bend. Reject the reversed incoming sign. |
| ObserverKernel | - | T11 T12 T13 T14 | Extend the efficiency by zero from the source onwards and by one at the observer. Prove differentiation of the reference-subtracted potential with an integrable majorant on a common angular neighbourhood. | A constant observer value can give a divergent absolute integral. Reject division by zero. |
| ForegroundWeights | ObserverKernel | T14 | For 0 < s < b, compare weights on 0 ≤ r < s, the maximum of rW(r;s), the areas and the first moments. Derive the left limit of the ratio at s. | At s=b/2 require 3/2 at the nearer peak and 2 for first moments. Reject a finite endpoint ratio. |
| PotentialSplit | ObserverKernel | T14 | Under a common subtraction and integrability, split the distant potential minus the nearer potential at s, retaining the minus sign in H1 for both. | Coincident planes give zero. A profile confined behind s tests the far term alone. |
| DistributedSky | PotentialSplit | T14 | For integrable remapped sources prove equality when the shifts agree almost everywhere on source support. Bound the difference by the integral of the local Lipschitz bound times shift mismatch and prove the H5 example. | For S=θ and F=u r²θ²/2 require uθb³/9. Reject universal equality, check u=0. |
| CoherentPower | DistributedSky ForegroundWeights | T17 | Expand the squared modulus of a mode plus its remapping error. Retain twice the real cross product. | Opposite small real errors on a unit mode reverse the sign. Reject a sign fixed by geometry. |

## v2.3 · Transport and change of threading

| Proposed module | Needs | Reuse | Statement and hypotheses | Test and failure |
|---|---|---|---|---|
| SpatialSlots | - | T00 T08 | Differentiate orthogonality to a varying unit observer, project all free spatial slots and contract the normalised photon derivative with the observer using metric compatibility. | Vary the observer with a fixed derivative direction. Reject a surviving temporal output in the spatial projection. |
| ShellCharts | - | T00 T06 | On overlapping differentiable charts of one future null shell, reconstruct the same momentum and push the affine spray through the transition by the chain rule. | Use a field varying in position and energy. Agreement on constants alone fails to test the lift. |
| NormalisedFlow | ShellCharts | T00 T06 | Divide each spray by its positive energy. Prove I1–I2 on arbitrary test fields and the corresponding source scaling for a supplied right-hand side. | A nonzero residual at D ≠ 1 detects omission of 1/D. |
| IncomingSky | NormalisedFlow | T07 T10 | Given unique transverse incoming intersections along the common flow, integrate the collisionless derivative and evaluate common data at the same emitter and receiver. | A ray missing the incoming surface or a changed receiver invalidates the inference. |
| EnergyRatio | NormalisedFlow SpatialSlots | T00 T07 | Differentiate log D along the normalised ray, with D positive and independent of photon energy, to obtain I3. | Zero tilt gives zero. Reject a missing inverse energy ratio for unequal rates. |
| TransportMoment | EnergyRatio | T00 T07 | With integrable derivatives and vanishing energy boundary apply the product rule to D⁴ times the pulled-back brightness on arbitrary inputs and derive I4. | At constant nonunit D test a nonzero residual. Require D³ on the transported value. |
| TiltDerivative | TransportMoment | T06 T07 T09 | Differentiate the identity at zero tilt at fixed rank with bounded second variation for a quadratic remainder. Use AB−BA for the bracket. | Noncommuting operators test the sign. A nonzero residual tests the extra wH term. |
| HorizontalLift | SpatialSlots NormalisedFlow | T00 T08 | Construct horizontal transport from a metric connection, derive the FLRW rates and differentiate the moving projector in I6–I7. | With expansion and transverse tilt retain −Hv perpendicular to the ray. Reject freezing the projector. |
| LiftCancellation | HorizontalLift EnergyRatio TiltDerivative | T08 | Identify the base and fibre differentials, add the vertical rate to the transformed lift once and derive the redshift shift X(w)+Hw in I8–I9. | Vary the tilt along the ray. Constant longitudinal tilt still tests Hw. Reject double counting. |
| BoostProjection | LiftCancellation IncomingSky LowVelocity | T03 T04 T09 T10 | Apply I10 to the Newtonian input for angular and bolometric weights separately. Exhibit a finite cutoff that fails to commute with the boost. | Upper bolometric weight zero at two. Cutting at three loses 4/9 from rank four. |

## v2.4 · Aligned estimates

| Proposed module | Needs | Reuse | Statement and hypotheses | Test and failure |
|---|---|---|---|---|
| SmallRanks | - | T03 T04 T16 | Assemble low-rank CDM rows directly, including the dipole at three, separately projecting the monopole at two. | Compare inputs 1, 3, 5 at three. Reject extrapolation below the combined theorem's domain. |
| AxisProducts | SmallRanks TracePairs | T01 T16 | On a common unit axis recover J1–J6 and the diagonal shear term, keeping the radial amplitude measure explicit. | Upper weights divided by rank tend to 1/4 and 1/16. Perpendicular modes refute radial replacement in general. |
| StencilBounds | AxisProducts | T16 | For smooth rank interpolation bound the centred differences on the four-step interval by derivative suprema. | Linear data give zero second difference. Alternating samples invalidate an unqualified smooth limit. |
| IntegratedAxis | StencilBounds | T16 | Given an integrable envelope for the scaled amplitude and remainder with pointwise decay of the latter, pass J7–J8 through the indicated time and radial integrals. | Concentration of height n on width 1/n defeats pointwise decay alone. |
| MatterFlux | - | T00 | In the linear energy frame solve the two-fluid flux balance for positive matter density. Bound the velocity discrepancy by the radiation fraction times the radiation velocity bound. | Removing radiation gives zero. Reject exact coincidence at nonzero flux. |
| GrowthWeight | MatterFlux | T16 | With the stated shear, Poisson, growth and no-slip inputs at fixed comoving label, derive aσ dη=−Δ dD and the finite emission fraction in J9–J11. | At emission scale factor 1/4 require 2/3 for nonzero total weight. Reject reversed limits. |
| SampleWeights | IntegratedAxis | T16 | Derive the two acceleration limits in J12 and both shear limits in the adjoining text after division by √ℓ. Bound the residual by coefficient errors, differences of damped source samples and the supplied Bessel tail error. | Each acceleration magnitude tends to 1 and each shear magnitude to 1/2. Halving one sample defeats cancellation. |

## v2.5 · Joint review

| Proposed module | Needs | Reuse | Statement and hypotheses | Test and failure |
|---|---|---|---|---|
| ScalarModes | SpatialSlots SkyTails | T01 T02 T11 | Under commuting flat spatial derivatives and the FLRW time commutator derive the normalised nonzero scalar mode recurrence, divergence and transported time factor for fixed comoving label. | Check sine and cosine phases and the sign of the upper streaming mode. Reject a zero wave number. |
| ScalarKernel | ScalarModes | T11 T12 T13 | Given the scalar curvature and field identities restrict the trace-free Hessian kernel on the stated domain, then recover the two bending gradients with the specified signs. | A uniform gradient defeats unrestricted uniqueness. Test the signed sum on the restricted modes. |
| TensorExclusion | ScalarModes | T03 T20 | Compute the divergence symbol of a trace-free scalar Hessian in three flat dimensions and prove its image has trivial transverse intersection at nonzero wave number. | A harmonic trace-free quadratic violates an unrestricted local extension. |
| ScalarCurl | ScalarKernel ObserverKernel | T11 T12 | With commuting screen derivatives and dominated second derivatives prove zero curl for the scalar Born displacement. | Mixed derivatives of a quadratic cancel. Reject a conclusion about a general tensor or post-Born curl. |
| TaylorSky | - | T17 T18 | Away from the origin bound the radial norm remainder uniformly on a small displacement ball. For a smooth sky bound the quadratic Taylor error by a third derivative bound times displacement cubed divided by six. | A cubic tests the constant. Reject a uniform radial expansion through the origin. |
| OddMoments | - | T17 | Under joint sign symmetry and absolute third moments prove the odd products integrate to zero. Separate this from the product rule for independent fourth moments. | A shared symmetric sign has nonzero cross moment and zero cubic. A shifted law can give a nonzero cubic. |
| TranslatedPower | TaylorSky OddMoments | T17 T18 T19 | For a constant shift prove unit Fourier phase modulus and recover the independent common-moment variance result. Keep the fixed-rank concentration and absolute integral hypotheses for the two spectral cancellations separate. | Exact translation leaves each power unchanged. Reject treating a random correlated sampling location as independent. |

## Before the first export

Run the [evidence checks](CONTRACTS.md#proof-and-evidence-checks). Preserve the frozen 563-name Programme I register with its statements, axiom sets and edition anchors. Validate that subset and independently check the entire active set against the root imports, both print commands, theorem maps, group and claim maps and edition keys. Test deletion, changed type, changed axiom set, an unlisted export and a false edition anchor against a temporary extension. Replay a clean restored build and the compiled dependency check. The [extension test](scripts/test-export-register.py) exercises these checks on a temporary record. The [reference test](scripts/test-proof-order.py) checks group ownership and dependencies for the 27 allocated modules, including AxisProducts. The other 13 modules remain in the plan without assigned group numbers.

**v2.1.1.** Both T21 modules passed review. [FiniteVelocity](AUDIT.md#finite-velocity-projection) treats the neighbouring inputs for ℓ ≥ 2. [LowVelocity](AUDIT.md#dipole-and-velocity-square) treats the dipole and the velocity square.

**v2.1.2.** [SkyTails](AUDIT.md#sky-tails-and-projection) establishes the fixed-test convergence step.

**v2.1.3.** [BrightnessMean](AUDIT.md#brightness-and-the-temperature-mean) bounds the difference of the temperature means and proves the linear subtraction in Paper 1 v5 Eqs. (15) and (36)–(37).

**v2.1.4.** [ThomsonGain](AUDIT.md#thomson-gain-and-loss) establishes the linear source in v5 Eq. (38) and the collision monopole used in the preceding step. The reuse column includes the photon energy variation, common-label tests and angular rank-two identity used in this proof.

**v2.1.5.** [DensitySource](AUDIT.md#electron-density-modulation) reconstructs the collision term at the physical density and isolates the Ostriker–Vishniac product in the paragraph following v5 Eq. (38). T01 supplies angular tests and T09 the common-label dipole identity.

**v2.1.6.** [CollisionRanks](AUDIT.md#high-rank-thomson-scattering) projects the supplied boosted intensity law for ℓ ≥ 4. The two explicit velocity weights are bounded. The five modules complete T22 under its stated hypotheses.

**v2.2.0.** [TimeEnergy](AUDIT.md#time-and-energy-at-observation) separates the quadratic background response in v5 App. G from the first-order field evaluated along a displaced map. T10 identifies the common receiver brightness before T07 supplies its change of energy label. T20 gives the energy-only test and the retained field variation.

**v2.2.1.** [ObservationBounds](AUDIT.md#bounds-on-the-observation-map) completes T23 for C5 under the uniform response hypotheses of v5 App. G and Tab. IV. The spectral result holds at fixed positive energy. The brightness result uses T00 with domination and vanishing energy endpoints. T10 compares receiver totals and T20 separates the transverse pairs. The T22 products require their own bounds.

**v2.2.2.** [ObserverKernel](AUDIT.md#the-observer-endpoint-in-the-lensing-potential) establishes the reference prescription, angular derivative and efficiency endpoints in v5 App. H, Eqs. (H1)–(H2). T24 is PARTIAL.

**v2.2.3.** [ForegroundWeights](AUDIT.md#foreground-efficiencies-and-distance-moments) proves the foreground ratio and its endpoint behaviour in v5 Eq. (H3), the unique nearer peak and both integrated ratios in the footnote. T24 was PARTIAL at this checkpoint.

**v2.2.4.** [PotentialSplit](AUDIT.md#the-signed-difference-of-lensing-potentials) proves v5 Eq. (H4) with a common cutoff and with one reference ray. T24 is CERTIFIED under the stated hypotheses. C10 is PARTIAL. The next question concerns a common remapping.

**v2.2.5.** [DistributedSky](AUDIT.md#remapping-a-distributed-source) proves the support criterion, shell bounds and continuous counterexample for v5 Eq. (H5). T25 and C10 were PARTIAL at this checkpoint.

**v2.2.6.** [CoherentPower](AUDIT.md#coherent-power-at-fixed-geometry) determines the signed mode-power change, including the coherent cross term. The T25 and C10 reviews are complete within the stated hypotheses.

**v2.3.0.** [ShellCharts](AUDIT.md#affine-transport-on-one-null-shell) proves Paper 1 v5 App. I, Eq. (I1) and tests both terms in a mixed position and energy derivative. T26 and C9 are PARTIAL.

**v2.3.1.** [NormalisedFlow](AUDIT.md#energy-normalisation-and-the-source) gives the two-way source transformation and homogeneous equivalence in Paper 1 v5 Eq. (I2). T26 and C9 remain PARTIAL.

**v2.3.2.** [IncomingSky](AUDIT.md#common-incoming-data-at-one-receiver) establishes V5-202 between Eqs. (I1) and (I2). The three modules certify T26 under the [recorded hypotheses](CONTRACTS.md#t26). C9 remains PARTIAL.

**v2.3.3.** [SpatialSlots](AUDIT.md#spatial-projection-and-the-redshift-coefficient) differentiates orthogonality, projects every spatial slot and distinguishes affine from normalised contractions. T27 moves to PARTIAL. C9 remains PARTIAL.

**v2.3.4.** [EnergyRatio](AUDIT.md#the-logarithmic-energy-ratio) proves v5 Eq. (I3) using [NormalisedFlow](CMBLean/NormalisedFlow.lean), [SpatialSlots](CMBLean/SpatialSlots.lean), T00 and T07.

**v2.3.5.** [TransportMoment](AUDIT.md#transport-of-the-brightness-moment) establishes v5 Eq. (I4) and completes T27. C9 remains PARTIAL.

**v2.3.8.** [LiftCancellation](AUDIT.md#angular-cancellation-and-the-redshift-shift) cancels the transverse shift once and recovers the longitudinal expansion term in v5 Eqs. (I8)–(I9). [HorizontalLift](AUDIT.md#horizontal-transport-and-the-moving-screen) gives the moving-screen derivative and the horizontal streaming comparison in v5 Eqs. (I6)–(I7). [TiltDerivative](AUDIT.md#first-variation-of-the-brightness-operator) derives v5 Eq. (I5) at fixed input and bounds the remainder at fixed rank. T28 and C9 were PARTIAL at that checkpoint.

**v2.3.9.** [BoostProjection](AUDIT.md#fixed-rank-projection-and-the-cutoff-at-three) establishes Eq. (I10) and the adjoining bolometric weights. The rank-four example loses 4/9 at cutoff three. T28 and C9 are CERTIFIED at fixed rank under the recorded hypotheses. The 24 modules assigned to T21–T28 are complete. Review the remaining 16 module contracts before extending the group register, including TracePairs before AxisProducts and the separate FiniteLens calculation. Revisit the [joint review](CONTRACTS.md#v25x--joint-review) after all required branches. A qualification or an external input still missing at that point keeps the corresponding conclusion partial.

**v2.4.0.** The [review](#contract-review-at-v240) separates reuse under T16 from low-rank projection and new analytical hypotheses. SmallRanks was the first proposed extension. [Audit](AUDIT.md#low-ranks-and-the-remaining-contracts)

**v2.4.1.** [SmallRanks](CMBLean/SmallRanks.lean) proves the two missing aligned rows against arbitrary PSTF tests. The first Fig. 3 inset value is +28/495. The [App. B trace count](#v21--finite-hierarchy-and-scattering) precedes the App. J axis products. [Audit](AUDIT.md#the-cdm-quadrupole-and-octupole)

**v2.4.2.** [TracePairs](CMBLean/TracePairs.lean) counts unordered placements and both shear terms in App. B. T30 still requires the common-axis products in App. J. [Audit](AUDIT.md#labelled-traces-and-the-mixed-shear-coefficient)

**v2.4.3.** [AxisProducts](CMBLean/AxisProducts.lean) completes T30 under the common-axis and radial integrability hypotheses. The next calculation bounds the errors in the centred differences of v5 Eq. (71). [Audit](AUDIT.md#common-axis-products-at-finite-rank)
