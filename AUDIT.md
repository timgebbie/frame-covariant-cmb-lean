# Programme II · v2.4.3 development

## Programme II source review

[Latest review](#common-axis-products-at-finite-rank) · [Audit index](#programme-ii-audit-index) · [v1.2.5 reading](#independent-reading-of-v125) · [v1.1.6 reconciliation](#reconciliation-of-exports-and-claim-links) · [Opening checks](#opening-source-checks) · [Programme I](#scientific-scope)

## Common-axis products at finite rank

**v2.4.3 · T30 · CERTIFIED.** [AxisProducts](CMBLean/AxisProducts.lean) completes [Aligned contractions](CONTRACTS.md#t30) with the [App. B count](#labelled-traces-and-the-mixed-shear-coefficient). These eleven results concern Paper 1 **arXiv v5 (manuscript v1.2.5)**, [App. J](evidence/programme-ii/v1.2.5-claims.csv#L215), lines 2378–2441, and [Sec. VI](evidence/programme-ii/v1.2.5-claims.csv#L131). All ten primary claims retain their certified statements.

**1. Scope and editions.** In Paper 1 **arXiv v4 (manuscript v1.1.6)**, the contractions and products are Eqs. (41)–(46). The Newtonian and CDM rows are Eqs. (79)–(80) and the diagonal is Eq. (85). The corresponding v5 references are Eqs. (J1)–(J6), (68)–(69) and (74). The approximate signs in App. J mark the restriction to a local aligned model. Within that model the finite-rank identities are exact. They do not establish an error bound for replacing an arbitrary pair of modes by aligned modes.

**2. Radial measure.** Fix one unit axis in the real three-dimensional rest space. For a nonnegative target radius and source X equal to the acceleration or shear amplitude, the [profile](CMBLean/AxisProducts.lean) requires integrability of the density at each input rank. The direction stays fixed while the radius varies. With the common angular phase suppressed, write

```math
M_j[X]=\int_0^\infty \frac{4\pi r^2}{(2\pi)^3}
 X(r)\,\tau_j\!\left(\left|k^\ast-r\right|\right)\,dr .
```

The [common-ray identity](CMBLean/AxisProducts.lean#L31) justifies the modulus. At equal unit radii the squared separation is zero on the same ray and two for [perpendicular directions](CMBLean/AxisProducts.lean#L36). The radial data alone therefore cannot determine the three-dimensional convolution. No time integration, independence assumption or stochastic average enters this argument.

**3. Which terms survive.** T01 supplies the [single and double contractions](CMBLean/AngularContractions.lean) in [v5 Eq. (J1)](evidence/programme-ii/v1.2.5-claims.csv#L216). For an arbitrary target PSTF test, moving one raised slot to the test leaves its diagonal on the common axis. For two slots, the shear acts as the axial dyad minus one third of the metric. Equality of symmetric tensors follows from equality on all diagonals. The metric term pairs to zero with a trace-free test. In the lowering calculation the same metric term contracts with the trace of the incoming tensor. These are different uses of trace-freeness. The [longitudinal comparison](CMBLean/AxisProducts.lean#L229) checks the App. B count against the T04 mixed mode test, with equal mixed contractions and zero internal traces.

Let the target pairing with the rank-ℓ axis tensor be common to each row. The following amplitudes multiply that pairing. The input rank, including its shift in the radial profile, is shown explicitly.

| Paper 1 v5 | Operation | Input rank | Radial amplitude | Weight |
|---|---|---:|---|---|
| [Eq. (J2)](CMBLean/AxisProducts.lean#L165) | Raise by acceleration | ℓ − 1 | Mℓ₋₁[A] | 1 |
| [Eq. (J3)](CMBLean/AxisProducts.lean#L179) | Contract once | ℓ + 1 | Mℓ₊₁[A] | (ℓ + 1)/(2ℓ + 1) |
| [Eq. (J4)](CMBLean/AxisProducts.lean#L188) | Raise by shear | ℓ − 2 | Mℓ₋₂[σ] | 1 |
| [Eq. (J5)](CMBLean/AxisProducts.lean#L204) | Contract twice | ℓ + 2 | Mℓ₊₂[σ] | (ℓ + 1)(ℓ + 2)/[(2ℓ + 1)(2ℓ + 3)] |

All input ranks must be nonnegative. [Eq. (J3)](evidence/programme-ii/v1.2.5-claims.csv#L218) and [Eq. (J4)](evidence/programme-ii/v1.2.5-claims.csv#L219) have no individual source labels. The theorem maps use the enclosing labels for (J2) and (J5) and identify the unlabelled rows in the restrictions.

**4. Hierarchy weights.** Multiply the two lowering factors by the corresponding magnitudes in the angular column of Tab. I, with the signs of the source side of Eqs. (68)–(69). The [factorisation](CMBLean/AxisProducts.lean#L219) in [Eq. (J6)](evidence/programme-ii/v1.2.5-claims.csv#L221) gives

```math
\begin{aligned}
a_\ell&=\frac{(\ell+1)^2(\ell+2)}{(2\ell+1)(2\ell+3)},\\
s_\ell&=\frac{(\ell+1)^2(\ell+2)^2(\ell+3)}
{(2\ell+1)(2\ell+3)^2(2\ell+5)} .
\end{aligned}
```

**5. Finite-rank check.** The independent [T16 Newtonian calculation](CMBLean/AlignedNewtonian.lean) and [T16 CDM calculation](CMBLean/AlignedCDM.lean) project the angular derivative on the sphere. With the same PSTF test and radial moments, the [Newtonian row](CMBLean/AxisProducts.lean#L250) and [CDM row](CMBLean/AxisProducts.lean#L263) at target rank two and above are

```math
\begin{aligned}
N_\ell &= a_\ell M_{\ell+1}[A]-(\ell-1)M_{\ell-1}[A],\\
C_\ell &= s_\ell M_{\ell+2}[\sigma]-(\ell-2)M_{\ell-2}[\sigma]
 +\frac{\ell(\ell+1)}{(2\ell-1)(2\ell+3)}M_\ell[\sigma].
\end{aligned}
```

The final coefficient is [Eq. (74)](evidence/programme-ii/v1.2.5-claims.csv#L137). [T29](#the-cdm-quadrupole-and-octupole) supplies the first two CDM rows. The monopole has zero angular response and the dipole enters the octupole with coefficient −1. The [limits](CMBLean/AxisProducts.lean#L289) of the upper weights divided by ℓ are 1/4 and 1/16. The diagonal coefficient itself tends to 1/4. Dropping it before forming the finite-rank row changes the answer.

**6. Independent tests.** The [rational checks](scripts/test-proof-order.py) use the interval [0, 2], target radius one, acceleration 3 − r, shear 2r − 1 and shifted sky amplitudes (−1)ʲ[j + 1 + (j + 2)|1 − r|]. After removing the common factor 1/(2π²), integrate the factored moments by elementary antiderivatives. Independently apply the screened derivative and the extra direction cosine for shear in the Legendre basis. Integrate the projected rows by Boole’s rule on each side of the kink at one. The integrands have degree at most four on either side. All 32 rows at ranks 2–17 agree. All 16 CDM rows change if the diagonal is omitted. Four further ranks test the scaled weights and the orthogonal example tests the angular restriction.

**7. Remaining scope.** The limits concern coefficients. Passing a large-rank approximation through a radial or time integral requires bounds on the profiles and the remainder. The [integrated stencil](CONTRACTS.md#aligned-local-sources) addresses Eq. (71) and Eqs. (J7)–(J8) separately. The original [v2.4.0 review](#low-ranks-and-the-remaining-contracts) and all earlier qualifications remain in force.

**8. Verification.** The [initial run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53286206962) stopped on an unresolved slot case, an implicit tensor in the double contraction and missing sphere-measure instances. The revised proof uses explicit finite cases, the incoming angular tensor and the same Borel and finite-dimensional hypotheses as T16 and T29. [Run 53319124146](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53319124146) at [3b958422](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/3b958422c2294185c37c431317f54dc8f0e3cff4) restored 692 files and checked 921 exports among 2,751 compiled project constants. All 910 earlier statements and transitive axiom sets agree. The proof archive has SHA-256 `bf937099122306e89ca5bca1fb0d2748afc0fbd8c641c5ddbb1b8022c511121a`. The documentation and evidence checkout has identical Lean inputs and a separate archive digest. [Build record](evidence/axis-products/verification.json) · [Printed types](evidence/axis-products/exported-types.json) · [Axioms](evidence/axis-products/axioms.json)

## Programme II audit index

Each entry records the evidence available at that version. The two independent readings cover [164 observations in v1.1.6](evidence/programme-ii/v1.1.6-claims.csv) and [229 in v1.2.5](evidence/programme-ii/v1.2.5-claims.csv). For the earlier edition, follow the [review index](#v4-review-index) to the [assessments](evidence/programme-ii/v1.1.6-evidence.csv), [declaration links](evidence/programme-ii/v1.1.6-links.csv), [export register](evidence/programme-ii/v1.1.6-exports.csv) and [compiled dependencies](evidence/programme-ii/v1.1.6-dependencies.csv).

The [comparison ledger](evidence/programme-ii/coverage.csv) counts each pair of observation keys and classification once. The four status columns therefore sum to 404 comparisons. The 1,127 original links refer to 357 distinct declarations. A comparison can have several links or none. The 232 conditional or open evidence rows record the missing argument and next test. Step 5 groups those records without adding comparisons.

| Build | Review (v5 order) | Within scope | Conditional | Open | Context | Links |
|---|---|---:|---:|---:|---:|---:|
| [v2.4.3](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53319124146) | [Common-axis products](#common-axis-products-at-finite-rank) | — | — | — | — | — |
| [v2.4.2](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53250119005) | [Labelled traces](#labelled-traces-and-the-mixed-shear-coefficient) | — | — | — | — | — |
| [v2.4.1](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53173013772) | [Low CDM ranks](#the-cdm-quadrupole-and-octupole) | — | — | — | — | — |
| v2.4.0 | [Remaining contracts](#low-ranks-and-the-remaining-contracts) | — | — | — | — | — |
| [v2.3.9](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53129044767) | [T28 and C9 certified](#fixed-rank-projection-and-the-cutoff-at-three) | — | — | — | — | — |
| [v2.3.8](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53097875177) | [T28 angular cancellation and redshift](#angular-cancellation-and-the-redshift-shift) | — | — | — | — | — |
| [v2.3.7](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52947849738) | [T28 horizontal lift](#horizontal-transport-and-the-moving-screen) | — | — | — | — | — |
| [v2.3.6](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52908001374) | [T28 first variation](#first-variation-of-the-brightness-operator) | — | — | — | — | — |
| [v2.3.5](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52852763556) | [T27 brightness transport and certification](#transport-of-the-brightness-moment) | — | — | — | — | — |
| [v2.3.4](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52777950810) | [T27 logarithmic energy ratio](#the-logarithmic-energy-ratio) | — | — | — | — | — |
| [v2.3.3](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52722497596) | [T27 spatial projection and redshift](#spatial-projection-and-the-redshift-coefficient) | — | — | — | — | — |
| [v2.3.2](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52680511201) | [T26 common incoming data and certification](#common-incoming-data-at-one-receiver) | — | — | — | — | — |
| [v2.3.1](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52617743354) | [T26 energy normalisation and the source](#energy-normalisation-and-the-source) | — | — | — | — | — |
| [v2.3.0](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52559948475) | [T26 affine transport on one null shell](#affine-transport-on-one-null-shell) | — | — | — | — | — |
| [v2.2.6](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52506308081) | [T25 coherent power and C10 review](#coherent-power-at-fixed-geometry) | — | — | — | — | — |
| [v2.2.5](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52455770614) | [T25 distributed sky](#remapping-a-distributed-source) | — | — | — | — | — |
| [v2.2.4](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52354270086) | [T24 signed potential difference](#the-signed-difference-of-lensing-potentials) | — | — | — | — | — |
| [v2.2.3](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52300280677) | [T24 foreground efficiencies](#foreground-efficiencies-and-distance-moments) | — | — | — | — | — |
| [v2.2.2](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52249684620) | [T24 observer endpoint](#the-observer-endpoint-in-the-lensing-potential) | — | — | — | — | — |
| [v2.2.1](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52212725613) | [T23 bounds on the observation map](#bounds-on-the-observation-map) | — | — | — | — | — |
| [v2.2.0](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52138406170) | [T23 time and energy at observation](#time-and-energy-at-observation) | — | — | — | — | — |
| [v2.1.6](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52133221251) | [T22 high ranks and group review](#high-rank-thomson-scattering) | — | — | — | — | — |
| [v2.1.5](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52119525190) | [T22 electron density modulation](#electron-density-modulation) | — | — | — | — | — |
| [v2.1.4](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52115475300) | [T22 Thomson gain and loss](#thomson-gain-and-loss) | — | — | — | — | — |
| [v2.1.3](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52063227486) | [T22 brightness and temperature](#brightness-and-the-temperature-mean) | — | — | — | — | — |
| [v2.1.2](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52056954148) | [T22 sky tails and projection](#sky-tails-and-projection) | — | — | — | — | — |
| [v2.1.1](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51978924008) | [T21 dipole and velocity square](#dipole-and-velocity-square) | — | — | — | — | — |
| [v2.1.0](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51973190485) | [T21 finite angular projection](#finite-velocity-projection) | — | — | — | — | — |
| [v2.0.44](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51971315216) | [Reuse and new certificate groups](#reuse-and-new-certificate-groups) | — | — | — | — | — |
| [v2.0.43](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51969297340) | [Accepted scope and edition references](#paper-1-editions-and-accepted-proof-order) | — | — | — | — | — |
| [v2.0.42](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51964610476) | [Step 5 proposal](#proof-order-across-editions) | — | — | — | — | — |
| [v2.0.41](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51922833828) | [App. I](#collisionless-transport-across-editions) | 12 | 9 | 5 | 0 | 0 |
| [v2.0.40](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51919331383) | [App. H](#source-distance-and-remapping-across-editions) | 4 | 4 | 5 | 0 | 0 |
| [v2.0.39](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51907561058) | [App. G](#emission-and-observer-maps-across-editions) | 11 | 2 | 2 | 2 | 38 |
| [v2.0.38](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50941214423) | [App. F](#signed-bending-and-source-displacement-across-editions) | 4 | 1 | 1 | 1 | 20 |
| [v2.0.37](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50869857305) | [App. E](#tensor-shear-and-intrinsic-curvature-across-editions) | 5 | 0 | 4 | 1 | 26 |
| [v2.0.36](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50865586357) | [App. D](#the-moving-projector-across-editions) | 6 | 0 | 1 | 1 | 28 |
| [v2.0.35](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50859053881) | [App. C](#quartic-remainder-across-editions) | 6 | 0 | 4 | 1 | 44 |
| [v2.0.34](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50852365609) | [Apps. A and B](#harmonic-conventions-and-trace-counting-across-editions) | 13 | 4 | 1 | 3 | 98 |
| [v2.0.33](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50842892568) | [Sec. VIII and end matter](#conclusions-across-editions) | 5 | 6 | 3 | 3 | 41 |
| [v2.0.32](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50820364132) | [Sec. VII](#quartic-lensing-across-editions) | 19 | 3 | 7 | 3 | 115 |
| [v2.0.31](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50797452492) | [Sec. VI](#frame-covariance-across-editions) | 24 | 3 | 9 | 3 | 102 |
| [v2.0.30](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50787641963) | [Sec. V](#lensing-and-aberration-across-editions) | 38 | 3 | 13 | 1 | 193 |
| [v2.0.29](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50733601022) | [Sec. IV and App. J](#weakly-nonlinear-transport-across-editions) | 14 | 6 | 11 | 3 | 45 |
| [v2.0.28](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50731064198) | [Sec. III](#radiation-hierarchy-across-editions) | 36 | 1 | 15 | 3 | 153 |
| [v2.0.27](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50728656415) | [Sec. II](#conventions-across-editions) | 13 | 4 | 11 | 4 | 122 |
| [v2.0.26](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50655934162) | [Abstract and Sec. I](#opening-claims-across-editions) | 15 | 3 | 5 | 4 | 102 |
| **Total** | **Step 4** | **225** | **49** | **97** | **33** | **1,127** |

At v2.0.41 both readings have been compared in full, including App. J with Sec. IV. The link column counts original links once. The [Sec. III review](#radiation-hierarchy-across-editions) retains the citation discrepancy at V5-064. No Programme II certificate has been assigned.

## Labelled traces and the mixed shear coefficient

**v2.4.2 · T30 · PARTIAL.** [TracePairs](CMBLean/TracePairs.lean) proves the counting argument in Paper 1 **arXiv v5 (manuscript v1.2.5)**, [App. B](evidence/programme-ii/v1.2.5-claims.csv#L163), lines 1852–1865. The seven results supply one part of [Aligned contractions](CONTRACTS.md#t30). The common-axis products of App. J remain open. C1–C10 retain their certified statements.

**1. Inherited results.** In Paper 1 **arXiv v4 (manuscript v1.1.6)**, [T01](CMBLean/SingleTrace.lean) obtains the metric trace from the Laplacian of the radius squared times a harmonic polynomial. It proves the single subtraction in Eq. (32) when the first trace is itself PSTF. [T03](CMBLean/ShearLongitudinal.lean) proves the longitudinal shear identity in Eq. (28) for a PSTF input of rank at least two and gives the dipole separately. The corresponding v5 equations retain these numbers. Neither calculation needs an enumeration of the labelled slots. The following count recovers the coefficients by the route in v5 App. B.

**2. Unordered placements.** Fix two slots for the trace. In the [pair sum](CMBLean/TracePairs.lean#L17), pair the first label with each later label and repeat on the tail. Each unordered pair occurs exactly once, when its earlier label is removed. There is no division by two after this enumeration. The [internal trace lemma](CMBLean/TracePairs.lean#L28) requires vanishing only for distinct increasing labels. Diagonal and reversed entries of the weight array are immaterial.

**3. Metric insertion.** In [v5 Eq. (32)](evidence/programme-ii/v1.2.5-claims.csv#L60), write m for the rank after insertion. Let x denote one evaluation of the remaining symmetric tensor. In three spatial dimensions the traced pair gives 3x. Symmetry gives x for each of the m − 2 partners of either traced slot. Every other pair leaves an internal trace. The [sum](CMBLean/TracePairs.lean#L38) and the [comparison with T01](CMBLean/TracePairs.lean#L50) give

```math
\sum_{i\lt j} w_{ij}=[3+2(m-2)]x,\qquad
\frac{3+2(m-2)}{\binom{m}{2}}=\frac{2(2m-1)}{m(m-1)},\qquad m\ge 2 .
```

The trace-free subtraction uses the reciprocal. At ranks two and three the averages are 3 and 5/3. At rank four the first possible internal pair must vanish for this formula to hold. An arbitrary symmetric input can require more than one subtraction.

**4. Mixed shear.** In [v5 Eq. (33)](evidence/programme-ii/v1.2.5-claims.csv#L61), take n ≥ 1 and a common mixed contraction x. The [first sum](CMBLean/TracePairs.lean#L68) runs over n + 1 choices. Pairing the two shear slots gives the trace of the shear, leaving n contributions. In the [second sum](CMBLean/TracePairs.lean#L76), an internal pair traces the brightness tensor. Exactly n pairs join the distinguished slot to a brightness slot. Both sums therefore equal nx, but their denominators differ. Combining the correction with the other branch gives the [middle coefficient](CMBLean/TracePairs.lean#L85) of [v5 Eq. (28)](evidence/programme-ii/v1.2.5-claims.csv#L56), as in [Eqs. (34)–(35)](evidence/programme-ii/v1.2.5-claims.csv#L62),

```math
\frac{n}{2n+1}+\frac{n+1}{2n+3}
\left[\frac{n}{n+1}-\frac{n}{2n+1}\frac{n}{\binom{n+1}{2}}\right]
=\frac{2n}{2n+3}.
```

This gives 2/5 for the dipole and 4/7 for the quadrupole. Rank zero has no such pair average. [T29](#the-cdm-quadrupole-and-octupole) treats the constant angular input directly.

**5. Independent component tests.** The [exact checks](scripts/test-proof-order.py) form real PSTF tensors from the real part of tensor powers of (1, i, 0), whose bilinear self-contraction vanishes. They use the diagonal shear (1, −1, 0) and contract the remaining slots with (2, 1, −1). Direct component sums test 203 labelled placements for metric ranks 2–8 and brightness ranks 1–7. Replacing the trace-free rank-two tensor by the tensor square of the test vector gives 36 for the internal metric placement at rank four and 18 for the internal brightness pair at rank two. Replacing the shear by the identity gives 6 for its trace term at rank one. All three would be lost by discarding internal traces unconditionally.

**6. Scope.** The finite sums take equal mixed values and vanishing internal traces as explicit hypotheses. The tensor comparison uses T01 on a PSTF input. T03 supplies the independent angular identity. The enumeration alone establishes neither an angular convolution for distinct axes nor a radial integral. The second part of T30, [AxisProducts](PROOF-ORDER.md#v24--aligned-estimates), must retain the finite-rank diagonal of v5 Eq. (69) and the common-axis and measure hypotheses of Eqs. (J1)–(J6).

**7. Verification.** [Run 53250119005](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53250119005) at [62db8bb9](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/62db8bb94c6aad610cea78c60bd2a7e1350897f6) restored 688 files and checked 910 exports among 2,690 compiled project constants. All 903 earlier statements and transitive axiom sets agree. The proof archive has SHA-256 `e652793b0af055465781edba5cee8c2892c0cb7195f9e659d20190d01692fb4b`. The evidence and documentation checkout has the same Lean inputs and a separate archive digest. [Build and proof inputs](evidence/trace-pairs/verification.json) · [Printed types](evidence/trace-pairs/exported-types.json) · [Axioms](evidence/trace-pairs/axioms.json)

## The CDM quadrupole and octupole

**v2.4.1 · T29 · CERTIFIED.** The eight [SmallRanks results](CMBLean/SmallRanks.lean) concern Paper 1 **arXiv v5 (manuscript v1.2.5)**, Sec. VI, [Fig. 3](evidence/programme-ii/v1.2.5-claims.csv#L114), [Eqs. (69)–(70)](evidence/programme-ii/v1.2.5-claims.csv#L132) and [Eqs. (72)–(74) with the following difference](evidence/programme-ii/v1.2.5-claims.csv#L135). T29 extends the aligned comparison used in C1 and C2. Their existing claims and all other C numbers retain their certified statements. Programme II remains in development. The [contract review](#low-ranks-and-the-remaining-contracts) records the wider work agreed for v5.

**1. Domain.** Take a three-dimensional real rest space, one unit axis and a unit sky direction. Work per unit amplitude in the angular column. In Paper 1 arXiv v4 (manuscript v1.1.6), T16 covers Eqs. (78)–(85) in their recorded ranges. Its [single-mode shear reduction](CMBLean/AlignedCDM.lean) starts at incoming rank two. Its combined row starts at target rank four. The quadrupole couples to a constant input and the octupole to a dipole. These two inputs require their own reductions. No continuation in a rank parameter is assumed.

**2. The two missing inputs.** The [monopole proof](CMBLean/SmallRanks.lean#L14) identifies the constant on the ambient space before taking the derivative. Its shear response is identically zero. For the [dipole](CMBLean/SmallRanks.lean#L24), the aligned shear projected onto the screen equals the screened axis multiplied by the direction cosine μ. The screened derivative of the dipole therefore gives μ(1 − μ²). With monic PSTF modes, Λ₁ = μ and Λ₃ = μ³ − 3μ/5, so the response is 2Λ₁/5 − Λ₃. The [integral test](CMBLean/SmallRanks.lean#L41) proves this split against any test rank using integrability of both products on the sphere.

**3. The projected rows.** Apply rank orthogonality and the same-rank pairing to each input. At output two, combine the zero derivative with the responses of incoming ranks two and four. At output three, combine the dipole result with incoming ranks three and five. For independent input amplitudes the [quadrupole](CMBLean/SmallRanks.lean#L68) and [octupole](CMBLean/SmallRanks.lean#L86) multiply the matching target pairing by

```math
\begin{aligned}
S_2&=\frac{2}{7}\tau_2+\frac{16}{49}\tau_4,\\
S_3&=-\tau_1+\frac{4}{15}\tau_3+\frac{800}{2079}\tau_5 .
\end{aligned}
```

Each statement quantifies over every PSTF test of the output rank. The vanishing constant contribution pertains to the angular operator. It gives no cancellation of a redshift contribution.

**4. The first point of Fig. 3.** The [normalisation proof](CMBLean/SmallRanks.lean#L105) uses T01 to convert the three amplitudes separately. With fₙ = βₙτₙ the rank-three output multiplied by β₃ has coefficients −2/5, 4/15 and 40/33. Take each relevant Legendre input amplitude equal to one. Positivity of the norms permits the reciprocal choice in the [sphere comparison](CMBLean/SmallRanks.lean#L125). The Newtonian sum is 46/45. The two shifted CDM terms sum to 134/165. The difference of these sums is 104/495. The [plotted diagonal](CMBLean/SmallRanks.lean#L149) is 4/15. Subtracting the difference from the diagonal gives the inset +28/495. Newtonian less full CDM gives −28/495, in the order of the text after Eq. (74).

**5. Omission check.** Setting the dipole input to zero increases the CDM sum by 2/5. Directly repeating the projection gives +226/495 for the inset. The sign stays positive. This settles the sign issue recorded at v2.4.0. The [polynomial checks](scripts/test-proof-order.py) additionally superpose 27 signed input triples before applying either factor of the shear operator at each output, giving 54 exact comparisons. The [source checks](scripts/test-coverage.py) compare the five rank offsets and all 77 Fig. 3 ordinates. Only the first point is at issue in T29.

**6. Boundary.** T29 neither changes the earlier T16 theorem nor supplies a general three-dimensional convolution, a radial integral bound or a uniform rank limit. The remaining App. B and App. J obligations retain their own hypotheses. The [programme and release policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) separates those obligations from the ten primary claims and from publication.

**7. Verification.** [Run 53173013772](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53173013772) at [5aaec1ba](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/5aaec1ba36353f1a6e597a31f36be8c0bf7e1d74) restored 684 files and checked 903 exports among 2,660 compiled project constants. All 895 earlier statements and transitive axiom sets agree. The proof archive has SHA-256 `d08a36ab234a9ed243e8588c63a508f473d507357bcb136b1e012e6a65da1324`. The evidence and documentation checkout has the same Lean inputs and a separate archive digest. [Build and proof inputs](evidence/small-ranks/verification.json) · [Printed types](evidence/small-ranks/exported-types.json) · [Axioms](evidence/small-ranks/axioms.json)

## Low ranks and the remaining contracts

**v2.4.0 · Contract review · OPEN.** Paper 1 **arXiv v5 (manuscript v1.2.5)** supplies the references below unless explicitly marked v4. The [accepted v2.3.9 build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53131806795) at [7362ef1a](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/7362ef1a8c66402ff3dbb2fcfdc043b771a1cfe8) restored 683 files and checked 895 declarations. This review adds independent tests and defines the remaining proof obligations. It changes no Lean declaration, claim, certificate, source edition or figure.

**1. Coverage.** The [contract table](PROOF-ORDER.md#contract-review-at-v240) accounts for the 16 modules outside T21–T28. Of the original 146 [comparisons](evidence/programme-ii/gap-routing.csv), 67 name only modules already assigned, 45 name only remaining modules, three span both sets and 31 name no module. The mixed cases are V5-018 and V5-039 (SkyTails and ScalarModes) and V5-153 (CoherentPower and TranslatedPower). Thus 48 comparisons touch the remaining work, covering 93 distinct [records](evidence/programme-ii/coverage.csv). Count a comparison only once even if two contracts use it. The 31 without a module still require review of the inputs, limits and source checks. Allocation alone closes no comparison.

**2. Domain of T16.** In Paper 1 arXiv v4 (manuscript v1.1.6), Eqs. (78)–(85) correspond to v5 Eqs. (67)–(74). The [three-input CDM proof](CMBLean/AlignedCDM.lean) takes an output rank of at least four. Its single-mode reduction starts at input rank two. An octupole needs input ranks one, three and five. A quadrupole needs the angular derivative of the constant mode separately. For [Fig. 3](evidence/programme-ii/v1.2.5-claims.csv#L114) and [Eq. (69)](evidence/programme-ii/v1.2.5-claims.csv#L132), take a common unit axis, angular cosine μ and monic PSTF modes Λₙ. Acting on a mode gives μ times its screened angular derivative. In particular μ(1 − μ²) = (2/5)Λ₁ − Λ₃. The rank-three response to the dipole therefore has coefficient −1.

```math
\begin{aligned}
[\mu(1-\mu^2)\partial_\mu\tau]_2
 &=0\,\tau_0+\frac{2}{7}\tau_2+\frac{16}{49}\tau_4,\\
[\mu(1-\mu^2)\partial_\mu\tau]_3
 &=-\tau_1+\frac{4}{15}\tau_3+\frac{800}{2079}\tau_5 .
\end{aligned}
```

These are angular coefficients per unit aligned shear. At rank two the zero refers only to the angular derivative. It imposes no condition on the radiation monopole or on redshift terms.

**3. Fig. 3 and the sign.** In the unit-pole Legendre basis the three CDM coefficients at rank three are −2/5, 4/15 and 40/33. The Newtonian off-diagonal sum is 46/45. Subtracting the CDM off-diagonal sum gives 104/495. The inset takes the diagonal 4/15 less this difference, giving +28/495. Newtonian less the full CDM value gives −28/495. Dropping the negative dipole term increases the inset by 2/5 to 226/495. An initial test used the opposite sign for this change. The corrected test constructs the truncated sum directly. The [direct polynomial test](scripts/test-proof-order.py) constructs the input modes from their leading coefficients and applies angular differentiation followed by multiplication. The [source check](scripts/test-coverage.py) independently integrates the mode products and compares all 77 plotted ordinates. The Lean extension still needs a proof against an arbitrary rank-two or rank-three PSTF test.

**4. What moves with an equation number?** App. J reuses the contractions and finite angular factors from T01, T04 and T16. Paper 1 v4 Eqs. (41)–(51) move to v5 Eqs. (J1)–(J11). Retain the common axis and isotropic radial measure. The finite identity does not supply radial integrability or an error estimate for replacing a discrete stencil by a derivative. On an interval of two ranks either side, a bound on the second derivative controls the symmetric second difference. A bound on the third derivative controls the centred first derivative error. Scaled errors under the radial and time integrals need an integrable bound and convergence. A sequence of height n on an interval of width 1/n retains unit integral despite pointwise convergence off the endpoint.

**5. The two normalisations.** Paper 1 v4 Eq. (86) moves to [v5 Eq. (J12)](evidence/programme-ii/v1.2.5-claims.csv#L229). The two displayed weights belong to acceleration. The following paragraph applies a different step to shear. Use positive magnitudes, remove the common outer rank and retain the factors 1/4 and 1/16 of the leading brackets. With β₀ = 1 and βₙ/βₙ₋₁ = n/(2n − 1), the weights for step s at rank ℓ > s are

```math
\begin{aligned}
W_{s,-}&=\frac{(2\ell-2s+1)\beta_\ell}{\beta_{\ell-s}\sqrt{\ell-s}},\qquad
W_{s,+}=\frac{(2\ell+2s+1)\beta_\ell}{4^s\beta_{\ell+s}\sqrt{\ell+s}},\\
W_{2,-}&=\frac{\ell(\ell-1)}{(2\ell-1)\sqrt{\ell-2}},\qquad
W_{2,+}=\frac{(2\ell+5)(2\ell+3)(2\ell+1)}{16(\ell+1)(\ell+2)\sqrt{\ell+2}} .
\end{aligned}
```

Each step contributes a factor tending to 1/2 downwards, or 2 upwards before the bracket factor. The remaining Legendre factor contributes 2 after division by √ℓ. Hence each normalised magnitude tends to 2 raised to the power 1 − s. The limits are 1 and 1 for acceleration, 1/2 and 1/2 for shear. The ratio within either pair tends to one. The normalised signed combination tends to zero only with adequate control of the samples and errors. For bounded damped samples F, subtract and add the common limiting weight times each sample. This bounds the absolute residual by the two weight errors times the sample magnitudes, the limiting weight times the sample difference and the Bessel approximation error. Halving one of two initially unit samples leaves a residual magnitude of 1/2 or 1/4 respectively. This is a local estimate. Propagation to reception remains separate.

**6. Other obligations and release.** The [contracts](CONTRACTS.md#remaining-programme-ii-contracts) keep the App. B trace multiplicities before the axis products, and the signed App. F primitive separate from the full-line normalisation. The scalar, tensor and statistical tests retain their own domain restrictions. No additional primary claim is proposed. The existing C1–C10 and T00–T28 are stable. Eleven prospective contracts await agreement before numbering. The [release procedure](VERSION_POLICY.md#12-reproducibility-release-integrity-and-tagging) requires the final cross-edition review, independent recovery, an accepted source revision and explicit publication authority.

**7. Presentation and reproduction.** The first [v2.4.0 checkout](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/21837c219b8f2ab5c92360b378fc9b6cf6d90deb) passed the local equation checks, but GitHub skipped the final ten expressions. In the amended checkout, 94 short expressions in earlier Programme II reviews use direct typesetting. Every displayed equation and the complete Programme I section are unchanged.

Run the [proof-order tests](scripts/test-proof-order.py) and [source checks](scripts/test-coverage.py) as specified in [NEXT](NEXT.md#resume-from-a-fresh-checkout). The new checks cover all 16 modules, the two direct rows, the sign control and 64 exact squared shear-weight pairs at ranks 3–66. Existing checks compare both step lengths at ranks 4–1,024. These finite tests provide regression cases for the future Lean proofs. [Build history](https://github.com/timgebbie/frame-covariant-cmb-lean/actions) records the restored checkout and source digest for each push.

## Fixed-rank projection and the cutoff at three

**v2.3.9 · T28 and C9 · CERTIFIED.** The 15 [BoostProjection results](CMBLean/BoostProjection.lean) cover Paper 1 **arXiv v5 (manuscript v1.2.5)**, App. I, [V5-212–213](evidence/programme-ii/v1.2.5-claims.csv#L213), lines 2360–2376. Eq. (I10) gives the angular term. The bolometric coefficients and the warning about truncation follow in the unnumbered paragraph. The [quadrupole exception](evidence/programme-ii/v1.2.5-claims.csv#L124) matters even when the [common-sky conclusion](evidence/programme-ii/v1.2.5-claims.csv#L152) holds.

**1. Which direction is fixed?** Let w be the component of velocity along the ray and g the angular derivative along the transverse velocity. At zero tilt the moving direction has tangent −v⊥ and the Doppler factor has derivative −w. Differentiating the moving-label law and solving for the partial derivative at the original label gives

```math
F(t,e_t)=D(t)^k f(e)
\quad\Longrightarrow\quad
\left.\partial_t F(t,e)\right|_{t=0}=gf(e)-kwf(e).
```

The [fixed-direction proof](CMBLean/BoostProjection.lean#L22) uses the differentiable reading and the same Newtonian extension at zero tilt. The sign of the angular term comes from moving the label derivative to the other side. The [sky test](CMBLean/BoostProjection.lean#L38) uses T10 to test the pointwise derivative. Differentiating an integral requires [separate control of the derivative](CMBLean/SkyTails.lean#L86). The angular calculation takes k = 0 and unnormalised bolometric brightness takes k = 4.

**2. Adjacent ranks.** Fix a three-dimensional rest space and a PSTF test of rank ℓ = m + 2. The finite sky stores rank i + 1 at index i. Only indices m and m + 2 enter, and a missing input contributes zero. For the operator aw + dg, T21 gives the coefficients of the PSTF product with the lower rank and the contraction with the upper rank, respectively,

```math
a-d(\ell-1),\qquad
\frac{(\ell+1)[a+d(\ell+2)]}{2\ell+3}.
```

The [angular proof](CMBLean/BoostProjection.lean#L51) reuses T09 at (a, d) = (0, 1). The [weight reduction](CMBLean/BoostProjection.lean#L64) and [brightness proof](CMBLean/BoostProjection.lean#L74) apply T21 at (−4, 1). Thus the pairs in Eq. (I10) and the following paragraph are

```math
\left(-(\ell-1),\frac{(\ell+1)(\ell+2)}{2\ell+3}\right),\qquad
\left(-(\ell+3),\frac{(\ell+1)(\ell-2)}{2\ell+3}\right).
```

**3. Low ranks.** In the [dipole test](CMBLean/BoostProjection.lean#L89) the retained temperature term is the quadrupole contraction with coefficient 6/5 less the velocity. The bolometric term has coefficient −2/5 and a contribution −4cv from the constant mode. This distinction precedes any division by a mean. In the angular quadrupole, replacing the Newtonian dipole by the dipole less the velocity adds [the PSTF velocity square](CMBLean/BoostProjection.lean#L106). Other terms of the same order would be needed for full second-order evolution. At rank two the angular upper coefficient is 12/7. Its [bolometric counterpart](CMBLean/BoostProjection.lean#L114) vanishes, leaving only the Newtonian dipole with coefficient −5.

**4. A cutoff that changes the answer.** The [difference of the octupole tests](CMBLean/BoostProjection.lean#L169) for inputs retained through ranks four and three is 4/9 times the pairing of the contracted fourth rank with the test. The shared lower neighbour cancels. To see that the difference can be nonzero, take an axial tilt of unit amplitude and Legendre modes normalised at the pole. The [derivative](CMBLean/BoostProjection.lean#L190) and [mode decomposition](CMBLean/BoostProjection.lean#L198) give

```math
\begin{aligned}
B_k&=(1-x^2)\frac{d}{dx}-kx,\qquad P_4(x)=\frac{35x^4-30x^2+3}{8},\\
B_0 P_4&=\frac{20}{9}(P_3-P_5),\\
B_4 P_4&=\frac49 P_3-\frac{40}{9}P_5 .
\end{aligned}
```

On the span of these two output modes the [functional](CMBLean/BoostProjection.lean#L209) (23f(1) − 256f(1/2))/135 extracts the coefficient of the third mode. Its use is confined to that span. The [counterexample](CMBLean/BoostProjection.lean#L216) gives 4/9 when projecting after the change of threading and zero when discarding the fourth input mode first.

**5. Domain of C9.** T26 (46 exports) establishes the affine operator identity on arbitrary differentiable fields and the energy-normalised comparison. The [receiver result](CMBLean/BoostProjection.lean#L153) uses common incoming data at the unique transverse intersection on each selected ray, positive energies and a fixed physical receiver. Only the Newtonian reading needs the supplied finite expansion. T27 (53 exports) gives the logarithmic redshift and the third- and fourth-power laws with the stated moment, domination and energy-boundary conditions. T28 (67 exports) combines TiltDerivative (I5), HorizontalLift (I6–I7), LiftCancellation (I8–I9) and BoostProjection (I10 and the following text). T21 supplies 12 previously checked results. The [series proof](CMBLean/BoostProjection.lean#L125) tests continuous response modes under summable uniform bounds at one fixed output rank. It gives no uniform large-rank limit, unrestricted differentiation of a sky series or closure at an arbitrary cutoff. C9 combines the results on their common domain. C1–C8 and Programme I retain their original scope under Paper 1 arXiv v4 (manuscript v1.1.6). Only the C9 status and outline change in the figure.

**6. Independent checks and correction.** The [exact polynomial check](scripts/test-proof-order.py) constructs the Legendre coefficients by factorials, differentiates and integrates products over the direction cosine using rational arithmetic. For inputs 0–12, outputs 0–13 and both Doppler weights, 364 projections give 314 vanishing non-neighbours and 25 changes under modulation. Raising a unit-pole mode carries the extra factor ℓ/(2ℓ − 1). Of 15 dipole replacements, 12 give a nonzero correction, with axial shift 2v²/3. For alternating input coefficients and cutoffs 1–11, 21 of 154 comparisons lose a contribution. The [first Lean run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53120336468) stopped in the series proof. Exposing the summand before rewriting the mode identity fixed the reduction step without changing the statement. The 24 modules assigned to T21–T28 are complete. Sixteen planned modules await contract review. This development checkpoint carries no release tag.

**7. Verification.** [Run 53129044767](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53129044767) at [5454a937](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/5454a937549d509d73e5040a6134eb4fa93fc484) restored 680 files and checked 895 exports among 2,649 compiled project constants. The proof archive has SHA-256 `e362f84ff515422d0214f1f76dcda10358c629fe49acfeac4c79204edd1810a7`. All 880 earlier printed statements and transitive axiom sets agree, including the 563 released Programme I results. [Build and proof inputs](evidence/boost-projection/verification.json) · [Printed statements](evidence/boost-projection/exported-types.json) · [Transitive axioms](evidence/boost-projection/axioms.json). The evidence and status update has its own archive digest and unchanged Lean inputs.

## Angular cancellation and the redshift shift

**v2.3.8 · T28 and C9 · PARTIAL.** The 20 [LiftCancellation results](CMBLean/LiftCancellation.lean) cover Paper 1 **arXiv v5 (manuscript v1.2.5)**, App. I, [V5-210–211](evidence/programme-ii/v1.2.5-claims.csv#L211), lines 2337–2358, Eqs. (I8)–(I9). A transverse velocity affects both the direction rate and the definition of horizontal transport. The two contributions cancel in the directional operator. The longitudinal component changes the energy normalisation and leaves a redshift contribution even for constant longitudinal tilt.

**1. Base and direction differentials.** Compare the same photon at the same event in two local direction charts. The tangent is normalised by the energy of the observer who labels it. Denote the tilt amplitude by *t*, distinct from the ray parameter. Write *f* for the direction map at a given tilt. The [full chart derivative](CMBLean/LiftCancellation.lean#L18) splits as

```math
d\mathcal F(\xi,\eta)
=(\xi,df(\xi,0))+(0,df(0,\eta)),
\qquad \mathcal F(x,e)=(x,f(x,e)).
```

The first summand includes the change of direction label with position. The second uses the [fixed-event differential](CMBLean/LiftCancellation.lean#L29). At coincidence the fibre map is locally the identity, hence its [derivative is the identity](CMBLean/LiftCancellation.lean#L36) in common coordinates. For directions embedded in a vector space this identification applies to the tangent chart. It does not fix an arbitrary extension off the sky.

**2. Count the shift once.** Let *B* be the fibre Jacobian, *J* the target angular differential and *S*, *T* the pushed Newtonian and CDM horizontal actions. The [chart split](CMBLean/HorizontalLift.lean#L147) supplies the difference between *S* and the rescaled *T* near zero. In a differentiable family, *B* is the identity at zero, the energy ratio is one and both direction rates vanish there. Consequently only the rate derivatives survive in the [pushed](CMBLean/LiftCancellation.lean#L42) and [rescaled](CMBLean/LiftCancellation.lean#L50) angular actions,

```math
\left.\frac{d}{dt}J_t(B_t K_N)\right|_0=J_0 K_N',
\qquad
\left.\frac{d}{dt}\left(\mathcal D J_t K_C\right)\right|_0=J_0 K_C'.
```

Here primes denote tilt derivatives at zero. Both T08 [rate families](CMBLean/MovingScreen.lean) share the same positive-energy photon, unit observer and direction, symmetric metric and FLRW gradient. Identify the observer variation difference with the tilt and the corresponding gradient difference along the background ray with its covariant derivative. The [measured rate shift](CMBLean/LiftCancellation.lean#L74) uses the original screen *P* and a differential satisfying J₀P = J₀. In this notation

```math
J_0(K_C'-K_N')=J_0\Delta K_\perp,\qquad
\Delta K_\perp=P\nabla_X v+Hv_\perp .
```

The full difference of the two directional actions is

```math
R=(S-\mathcal D T)+\mathcal D J_t K_C-J_t(B_t K_N).
```

It [vanishes at coincidence](CMBLean/LiftCancellation.lean#L66). By [Eq. (I7)](CMBLean/HorizontalLift.lean#L210), the first bracket contributes the negative of the rate shift. The [Eq. (I8) derivative](CMBLean/LiftCancellation.lean#L91) is therefore zero. The [double-counting test](CMBLean/LiftCancellation.lean#L119) leaves a nonzero residual whenever the chosen probe sees a nonzero shift. A purely longitudinal test cannot by itself detect this error.

**3. Compare the log ratios on the geodesic.** The redshift calculation follows the photon geodesic. Its Newtonian normalised tangent obeys $\nabla_X X=\mathcal Z_N X$ by the [normalised momentum calculation](CMBLean/SpatialSlots.lean#L200) after conversion from the affine parameter. The horizontal curve of Eq. (I6) need not have this rate away from the background. Applying the two positive affine energy laws of Eq. (I3) and using the [Newtonian parameter](CMBLean/LiftCancellation.lean#L143) gives

```math
X(\log\mathcal D)=\mathcal Z_N-\mathcal D\mathcal Z_C,
\qquad \mathcal D=E_C/E_N .
```

For the remainder of this derivation write *b* for the observer difference, $b=u_C-u_N$. Define the scalar contractions a = g(X,b) and $q=g(X,\nabla_X b)$. The measured energy ratio is 1 − a. The [metric product rule](CMBLean/LiftCancellation.lean#L157) includes the two connection terms. Identifying the same local log readings and equating the derivatives yields the [rate identity](CMBLean/LiftCancellation.lean#L171)

```math
X(\log\mathcal D)=-\frac{\mathcal Z_N a+q}{\mathcal D},
\qquad \mathcal D^2\mathcal Z_C=\mathcal Z_N+q .
```

These are identities at each tilt under the stated ray hypotheses. Both energy factors must be retained before taking the first variation.

**4. Recover Eq. (I9).** In the identified frame, the observer and gradient differences both vanish at coincidence. Their tilt derivatives are the spatial velocity *v* and its derivative $L=\nabla_X v$. The [contraction rule](CMBLean/LiftCancellation.lean#L183) eliminates the perturbation of the common tangent from both first variations. Write w = g(e,v). Along the background ray, differentiate spatiality and the longitudinal component using the FLRW rates. The [two consequences](CMBLean/LiftCancellation.lean#L192) are

```math
g(u,L)=-Hw,\qquad X(w)=g(e,L).
```

Thus the tilt derivatives of the ratio and of *q* are respectively −w and X(w) − Hw. The [two powers of the ratio](CMBLean/LiftCancellation.lean#L210) contribute twice the expansion term. One copy cancels against the temporal component of *L*. The [redshift derivative](CMBLean/LiftCancellation.lean#L223) and [gradient split](CMBLean/LiftCancellation.lean#L237) give

```math
\Delta\mathcal Z
=g(X,L)+2Hw=X(w)+Hw
=e^a\dot v_a+Hw+e^ae^b\mathrm D_a v_b .
```

A [constant longitudinal component](CMBLean/LiftCancellation.lean#L243) still detects the remaining expansion term when both factors are nonzero. Setting the tilt to zero throughout would miss it.

**5. Finite errors.** At one fixed output rank, a twice continuously differentiable scalar coefficient with vanishing value and first derivative at coincidence has [absolute error](CMBLean/LiftCancellation.lean#L129) at most Mt² when the magnitude of its second derivative is bounded by *M* on the positive segment. This applies to the Eq. (I8) defect and to Eq. (I9) after subtraction of the linear polynomial. For an input bounded by A|t|, the [product estimate](CMBLean/LiftCancellation.lean#L135) gives a bound MA|t|³. Differentiability alone supplies the first variation. The higher estimates require the stated bounds on the chosen coefficients.

**6. Independent checks.** The [exact rational test](scripts/test-proof-order.py) uses a Minkowski triad with transverse unit vector *y*. Choose four axes with radial and transverse components (1, 0), (0, 1), (3/5, 4/5) and (−4/5, 3/5). Independently choose the expansion from −2, 0, 3, the tilt slope from −1, 0, 1, the rapidity derivative coefficient from −3, 0, 2 and the Newtonian angular rate coefficient from −1, 0, 2. Denote these by *H*, *m*, *l* and *a* respectively. In this test *a* is independent of the contraction used in step 3. The rapidity derivative along the ray is *tl*. With axis *n* and boost variable *r* the input is

```math
r=tm/2,\quad B=1-r^2,\quad
U=\frac{1+r^2}{B}u+\frac{2r}{B}n,\quad
\nabla_X u=He+ta\,y,\quad
\nabla_X n=g(\nabla_Xu,n)u .
```

Calculate the transformed horizontal rate, the fibre Jacobian and the CDM direction rate separately. The angular balance is exact in all 2,268 finite samples of these 324 families. The Jacobian changes 864 vertical tangents. Counting the horizontal shift twice changes 1,452 samples. Using the horizontal derivative of the energy ratio in place of the geodesic derivative changes 648. For the fibre error the explicit ratio bounds give a component bound of 24|a|t². Multiplication by the tilt amplitude tests the cubic estimate.

Clear the denominators of the transverse actions, relative redshift and geodesic log rate by the respective factors $B^2\mathcal D$, $B^2\mathcal D^2$ and $B\mathcal D$. Each factor equals one at coincidence and each tested difference vanishes there. The resulting polynomials have degree at most six. Seven equally spaced samples from −3/8 to 3/8 give exact derivatives. For radial and transverse axis components (μ,ν) the two angular slopes are opposite, with the rate contribution (l + Hm)ν. The relative redshift and log slopes are (l + Hm)μ and −lμ. Doubling the shift changes 180 first variations. Omitting the expansion term changes 108, including 36 constant longitudinal cases. The longitudinal derivative is nonzero in 162 families. Counts overlap. Separate export tests reject a changed type or axiom set for either Eq. (I8) or Eq. (I9).

**7. Verification and scope.** [Run 53097875177](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53097875177) at [1ae9cbda](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/1ae9cbdac2040e08e4d5869f01fd92c08c0effb6) restored 676 files and checked 880 exports among 2,608 compiled project constants. The proof archive has SHA-256 `614004737ae5beade09fe9276178fd8ee3332401bed117adc2e3228c6550598f`. The printed statements and transitive axiom sets of all 860 earlier exports agree, including the 563 Programme I results. [Build and proof inputs](evidence/lift-cancellation/verification.json) · [Printed statements](evidence/lift-cancellation/exported-types.json) · [Transitive axioms](evidence/lift-cancellation/axioms.json). The documentation and tests have their own archive digest with the same Lean inputs.

[T28](CONTRACTS.md#t28) and [C9](README.md#v5-c9) remain PARTIAL. Eq. (I10) requires the angular and bolometric weights with Newtonian neighbours, the rank-two dipole qualification and a truncation test. The present bounds give neither a uniform large-rank limit nor the complete second-order monopole or low-rank hierarchy. T21–T27, C10 and Programme I retain their previous status.

## Horizontal transport and the moving screen

**v2.3.7 · T28 and C9 · PARTIAL.** The 16 [HorizontalLift results](CMBLean/HorizontalLift.lean) concern Paper 1 **arXiv v5 (manuscript v1.2.5)**, App. I, [V5-207–209](evidence/programme-ii/v1.2.5-claims.csv#L208), lines 2308–2338, Eqs. (I6)–(I7). A direction transported horizontally for one observer generally moves on the other observer's sky. The sign and the expansion term matter because this motion must later be combined with the kinematic direction rate.

**1. Construct the horizontal tangent.** Use signature (−, +, +, +), a unit timelike observer *u*, a unit direction *e* orthogonal to *u*, and the positive-energy tangent X = u + e. Write $k=\nabla_X u$, $q=\nabla_X e$. Along the base curve, ordinary differentiation of the metric supplies the two connection terms in [SpatialSlots](CMBLean/SpatialSlots.lean#L123). Metric compatibility and projected parallel transport give

```math
g(u,q)=-g(k,e),\qquad h_u q=q+g(u,q)u=0,
\qquad q=g(k,e)u .
```

The [ordinary direction velocity](CMBLean/HorizontalLift.lean#L22) is therefore $g(k,e)u-\Gamma_X e$. It preserves orthogonality and unit length to first order. The [uniqueness proof](CMBLean/HorizontalLift.lean#L29) differentiates local orthogonality. It determines a tangent at an event without requiring a global horizontal section. At the [FLRW member](CMBLean/HorizontalLift.lean#L41), k = He gives both background rates,

```math
\nabla_X e=Hu,\qquad \nabla_X X=He+Hu=HX .
```

**2. Follow the same momentum.** The [corresponding tangents](CMBLean/SpatialSlots.lean#L263) obey $X=X_N=\mathcal D X_C$ with $\mathcal D=E_C/E_N>0$. The energy is divided out as in [NormalisedFlow](CMBLean/NormalisedFlow.lean). Write $U=u_C$, $E=e_C$ in the Lean chart arguments, $r=1/\mathcal D$, b = X(r) and $A=\nabla_X X$. Here *E* denotes a vector. [Differentiating the direction map](CMBLean/HorizontalLift.lean#L49) along the Newtonian lift gives

```math
e_C=rX-U,\qquad R=\nabla_X e_C=bX+rA-\nabla_X U .
```

For $k_C=\nabla_{X_C}U$, differentiated orthogonality gives $g(U,R)=-g(\mathcal D k_C,e_C)$. The [chart decomposition](CMBLean/HorizontalLift.lean#L62) uses linearity of the connection in its base argument,

```math
\begin{aligned}
(X,R-\Gamma_X e_C)
&=\mathcal D\left(X_C,g(k_C,e_C)U-\Gamma_{X_C}e_C\right)\\
&\quad +(0,h_U R).
\end{aligned}
```

The last vector is spatial for a unit observer and transverse for a unit direction along the curve. Applying the [differential of a scalar probe](CMBLean/HorizontalLift.lean#L77) gives the corresponding split of streaming. A physical derivative requires a differentiable probe in the chosen chart.

**3. Isolate the moving projector.** Set $N=u_N$, $K=\nabla_X N$, $a=g(K,e_N)$, B = U − N and $W=\nabla_X U-K$. Then A = K + aN. The [exact subtraction](CMBLean/HorizontalLift.lean#L84) uses $h_U U=0$ before taking any variation. It is the change of the observer slot that contributes the last term,

```math
h_U R=h_U(R-aU)=h_U\bigl[bX+(r-1)A-W-aB\bigr].
```

The [chart identity](CMBLean/HorizontalLift.lean#L147) combines this algebra with the preceding split. All rates here are taken along the same Newtonian lift. In particular, the derivative of the observer difference includes the connection. The derivation uses the screen of [T08](CMBLean/MovingScreen.lean) and keeps its original sign convention.

**4. Vary the threading.** From this point *t* denotes tilt amplitude, distinct from differentiation along *X*. The frame identifies the tangent spaces at the event. The differentiable family has U(0) = u, X(0) = u + e, A(0) = HX(0), a(0) = H, r(0) = 1 and b(0) = 0. Both differences vanish at zero. Their derivatives are v = B′(0) and L = W′(0), identified with the covariant tilt derivative $\nabla_X v$ for a compatible smooth family. The [residual vanishes](CMBLean/HorizontalLift.lean#L165) at coincidence, so the remaining differentiation of its projector multiplies zero. The [product rule](CMBLean/HorizontalLift.lean#L170) and [full vertical derivative](CMBLean/HorizontalLift.lean#L180) give

```math
\left.\frac{d}{dt}h_U R\right|_{0}
=h_u\left[(b'(0)+Hr'(0))X(0)-L-Hv\right].
```

The original screen [annihilates both longitudinal slots](CMBLean/HorizontalLift.lean#L189). Consequently [Eq. (I6)](CMBLean/HorizontalLift.lean#L198) reads

```math
\left.\frac{d}{dt}P h_U R\right|_{0}
= -P L-H P v,\qquad P=h_u-e\otimes e^\flat .
```

Freezing the projector on the original *R* would discard the contribution from R(0) = Hu. The [failure test](CMBLean/HorizontalLift.lean#L231) separates the two derivatives whenever H ≠ 0 and Pv ≠ 0.

**5. Act on the angular variable.** Let *S* be the pushed Newtonian streaming action, *T* the CDM horizontal action and $J_t$ the angular differential in the target chart. The chart comparison gives $S-\mathcal D T=J_t(h_U R)$ near zero. The [Eq. (I7) proof](CMBLean/HorizontalLift.lean#L210) takes this exact split as input. For differentiable $J_t$ with J₀P = J₀, the derivative of the probe multiplies the zero background vertical velocity. Thus

```math
\left.\frac{d}{dt}(S-\mathcal D T)\right|_{0}
=-J_0\left(P\nabla_Xv+Hv_\perp\right),\qquad v_\perp=Pv .
```

For one component *f* of the difference with f(0) = 0 and f′(0) = −c, the [finite bound](CMBLean/HorizontalLift.lean#L224) reuses the Taylor estimate from Eq. (I5). On a segment [0,d] with d > 0, two continuous derivatives and a second derivative bounded in magnitude by *M* give $|f(t)+tc|\le Mt^2$. The derivative alone supplies no such bound. There is no uniform statement in multipole rank.

**6. Independent checks.** The [rational test](scripts/test-proof-order.py) uses a Minkowski frame with one transverse direction *y*. For four unit boost axes $n=\mu e+\nu y$, choose *H* from −2, 0, 3, tilt slope *m* from −1, 0, 1 and rapidity derivative along the ray equal to tℓ for ℓ from −3, 0, 2. With q = tm/2, use an exact finite boost,

```math
U=c u+s n,\qquad c=\frac{1+q^2}{1-q^2},\qquad s=\frac{2q}{1-q^2}.
```

The test uses $\nabla_X n=H\mu u$, computes the energy ratio from the metric, differentiates it along the source curve and projects the resulting direction rate directly. A spatial rotation in the connection tests the ordinary chart velocities. Multiplying the transverse component by a varying probe 1 + t and clearing $(1-q^2)^2\mathcal D$ gives a polynomial of degree at most six. The clearing factor is one at coincidence and the component vanishes there. Exact interpolation at seven points spaced by 1/8 therefore recovers the derivative without a small-step approximation.

All 756 samples in 108 families satisfy the frame constraints and tangent split. Dropping the connection changes 756 readings and dropping the tangent rescaling changes 432. The recovered slope is $-(\ell+Hm)\nu$. Reversing its sign changes 60 families. Holding the projector fixed gives −ℓν and fails in 36 families, including 12 with zero rapidity derivative along the ray. The counts overlap. The export checks reject a changed statement or axiom set for Eq. (I7).

**7. Verification and limits.** [Run 52947849738](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52947849738) at [1ea44115](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/1ea44115e591a519107babfb884c00a4bf1aa1d4) restored 672 files and checked 860 exports among 2,583 compiled project constants. The proof archive has SHA-256 `0e0c7c55e4010bb4c31c9e6972bbb8b9b691e74d76f9b077338ab567d4422a3b`. The 844 earlier statements and transitive axiom sets agree, including the 563 released Programme I results. [Build and proof inputs](evidence/horizontal-lift/verification.json) · [Printed statements](evidence/horizontal-lift/exported-types.json) · [Transitive axioms](evidence/horizontal-lift/axioms.json). The documentation and test update retains the Lean inputs and has its own archive digest.

[T28](CONTRACTS.md#t28) and [C9](README.md#v5-c9) remain PARTIAL. Eqs. (I8)–(I9) still require a single cancellation against the transformed direction rate, a varying tilt and the longitudinal expansion term in the redshift. Eq. (I10) still requires the Newtonian neighbours and a failing truncation test. T21–T27, C10 and Programme I retain their previous status.

**Presentation check.** At [89bf14ae](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/89bf14aef69ab5a8d1bb4eb24ffa7ddf1b79e8a5) all 1,344 expressions passed locally. Two GitHub previews failed on the final 47. This revision sets 141 short Programme II quantities in ordinary text. All displayed equations, the complete Programme I audit and the Lean inputs are unchanged.

## First variation of the brightness operator

**v2.3.6 · T28 and C9 · PARTIAL.** The 16 [TiltDerivative results](CMBLean/TiltDerivative.lean) address Paper 1 **arXiv v5 (manuscript v1.2.5)**, App. I, [V5-206](evidence/programme-ii/v1.2.5-claims.csv#L207), lines 2298–2308, Eq. (I5). The quantity held fixed is the Newtonian input. The transport residual is allowed to be nonzero. This distinction determines whether the term outside the commutator is visible.

**1. Two parameters and two weights.** Write *s* for the affine ray parameter and *t* for the amplitude of a spatial tilt $t v^a$. The Newtonian field and operator are fixed along the tilt family. At each tilt, T07 supplies the brightness transformation and T27 [compares the residuals](CMBLean/TransportMoment.lean#L140) on the common ray. The [paired weights](CMBLean/TiltDerivative.lean#L60) use positive energies, their two affine derivatives and local equality of the brightness histories. With $\mathcal H_i=\mathcal T_i+4\mathcal Z_i$ the resulting Eq. (I4) reads

```math
\mathcal H_C(t) A_t x=B_t\mathcal H_N x,\qquad
A_t=\mathcal D_t^4\mathcal U_t,\qquad B_t=\mathcal D_t^3\mathcal U_t .
```

Here $\mathcal U_t$ denotes the directional pullback called $\mathcal U_0$ in App. I, evaluated at tilt $t v^a$. This extra parameter distinguishes the different boosts. The derivative below is with respect to *t* at zero. The [preceding calculation](#transport-of-the-brightness-moment) supplies the energy integral and its boundary assumptions when the input is obtained from a distribution.

**2. Direction sign.** Set $w=v_a e^a$ and $g=v_\perp^a\partial_{e^a}$. For a unit-energy photon the [forward map](CMBLean/TiltDerivative.lean#L30) uses the released T06 [boost derivative](CMBLean/PhotonBoost.lean#L75), a spatial tilt and a rest projection preserving the relevant pairing. Its Doppler derivative is −w and its forward direction derivative is $-v_\perp$. The [power rule](CMBLean/TiltDerivative.lean#L73) acts along this moving direction. To differentiate at the original direction apply the T09 [fixed-label rule](CMBLean/MultipoleRelabelling.lean#L75) to a jointly differentiable reading. Both released references retain their Paper 1 v4 (v1.1.6) meaning.

```math
F(t,e_C(t))=\mathcal D_t^k a
\quad\Longrightarrow\quad
\partial_t F(0,e)=gF(0,e)-k w a .
```

The [sign change](CMBLean/TiltDerivative.lean#L80) follows from subtracting the forward motion in the chain rule. At a common direction the [brightness](CMBLean/TiltDerivative.lean#L90) and [residual](CMBLean/TiltDerivative.lean#L96) derivatives therefore use g − 4w and g − 3w respectively.

**3. The field and its readings.** Choose a normed input space on which the required operations are defined. Let K(t) be the chosen output component of $\mathcal H_C(t)$, acting as a continuous linear functional. At zero it is the corresponding component of $\mathcal H_N$. Assume differentiability in operator norm and strong differentiability of the transformed input $A_t x$. A family of continuous linear readings separates inputs if equality of all readings implies equality of the inputs. [Uniqueness of the derivative](CMBLean/TiltDerivative.lean#L104) then lets the [fourth-power readings](CMBLean/TiltDerivative.lean#L119) identify the strong derivative with (g − 4w)x. This argument requires the angular and multiplication fields to lie in the chosen space. Pointwise differentiability alone does not supply the strong derivative. The input retains all neighbours required by the calculation.

**4. Fixed input.** Differentiate the left side of Eq. (I4) by the [operator product rule](CMBLean/TiltDerivative.lean#L148). The derivative acting on the transformed input must be subtracted once to recover the derivative acting on *x*. At a fixed output component $g\mathcal H_N x$ is the angular derivative of the zero-tilt residual field. The [order of operations](CMBLean/TiltDerivative.lean#L140) gives

```math
\begin{aligned}
\mathcal H'_C(0)x
 &= (g-3w)\mathcal H_N x-\mathcal H_N((g-4w)x)\\
 &= [g-4w,\mathcal H_N]x+w\mathcal H_N x,\qquad [A,B]=AB-BA .
\end{aligned}
```

The [transport theorem](CMBLean/TiltDerivative.lean#L162) takes the input derivative and the cubic law along the forward direction as hypotheses. Its conclusion is the derivative at fixed input. The previous steps identify those hypotheses from the common-ray transformations with the stated regularity. Multiplication by *w* on the last term is applied **after** transport. For the chosen component this term can be [omitted exactly when](CMBLean/TiltDerivative.lean#L210) w = 0 or the Newtonian residual vanishes.

**5. Finite tilt.** For f(t) = K(t)x − K(0)x on [0,d], take d > 0, continuous differentiability through order two and a bound *M* on the norm of the second derivative on that segment. The [Taylor estimate](CMBLean/TiltDerivative.lean#L178) gives the [remainder for Eq. (I5)](CMBLean/TiltDerivative.lean#L194),

```math
|f(t)-t f'(0)|\le M t^2,\qquad 0\le t\le d .
```

The constant may depend on the input, component and retained rank. Reversing the velocity gives the other segment under the corresponding bound. There is no uniform high-rank estimate here.

**6. Tests of sign, ordering and normalisation.** The [two-coordinate test](CMBLean/TiltDerivative.lean#L218) uses g(a, b) = (b, 0) and H(a, b) = (0, a). On (1, 0) the first component of the bracket is 1 and that of the reversed bracket is −1. The [scalar test](CMBLean/TiltDerivative.lean#L227) has $\mathcal D_t=1-t$ and unit Newtonian residual. The bracket vanishes. The transformed scalar operator is 1/(1 − t) and its derivative at zero is one.

The [independent rational calculation](scripts/test-proof-order.py) first uses the exact inverse aberration law for a collinear boost with exponential rapidity 1 + t. For seven CDM direction cosines, monomial degrees zero through six and both weights, it differentiates the numerator and denominator at zero. All 98 readings agree. Using the forward angular sign fails in 50 cases.

A second calculation takes a diagonal D = I − tW and U = I + tG with G² = 0, so U⁻¹ = I − tG exactly. These are finite algebraic tests of operator order. For each entry of $D^3 U H U^{-1}D^{-4}$, clear the denominator after subtracting the predicted linear polynomial. The constant and linear coefficients both vanish in all 720 entries. Reversing the bracket changes 324, dropping the normalisation changes 264 and replacing WH by HW changes 144. The counts overlap. On |t| ≤ 1/4 each diagonal factor is at least 3/4. Bounding the remaining polynomial by the sum of the absolute coefficients and dividing by this lower bound to the fourth power verifies 2,880 finite remainders. The export tests also reject a changed statement or axiom set for the transport derivative.

**7. Verification and scope.** [Run 52908001374](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52908001374) at [c5f3c3b8](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/c5f3c3b83c68b1984f4253ebf4d4fc22debb430b) restored 668 files and checked 844 exports among 2,498 compiled project constants. The proof archive has SHA-256 `725ff08ca5182a1d03beec817d3d49b3a979caa45470e38c7af510abfafdba77`. All 828 earlier printed statements and transitive axiom sets agree, including the 563 released Programme I results. [Build and proof inputs](evidence/tilt-derivative/verification.json) · [Printed statements](evidence/tilt-derivative/exported-types.json) · [Transitive axioms](evidence/tilt-derivative/axioms.json). The evidence and documentation commit has its own archive digest and the same Lean inputs.

[T28](CONTRACTS.md#t28) advances to PARTIAL. [C9](README.md#v5-c9) remains PARTIAL. The horizontal lift, cancellation of the vertical shift and angular projection in Eqs. (I6)–(I10) remain open. The component derivative does not justify commuting a boost with truncation. T21–T27, C10 and all Programme I contracts retain their previous status.

## Transport of the brightness moment

**v2.3.5 · T27 CERTIFIED · C9 PARTIAL.** The 14 [TransportMoment results](CMBLean/TransportMoment.lean) address Paper 1 **arXiv v5 (manuscript v1.2.5)**, App. I, [V5-205](evidence/programme-ii/v1.2.5-claims.csv#L206), lines 2287–2296, Eq. (I4). The issue is the weight of a nonzero transport residual. On a solution any positive multiplier preserves zero, so comparing solutions alone cannot determine that weight.

**1. Directional and energy variables.** Use the same projected ray as in [Eq. (I3)](#the-logarithmic-energy-ratio). Let *t* denote its affine parameter and $E_i(t)>0$ the energy of a reference photon. In each frame pull the distribution back to the moving directional label, writing $F_i(t,a)$ for its value at spectral energy *a*. At fixed *a* the derivative follows the entire projected path, including angular drift. The two energies have different roles. The reference energy converts the affine derivative into $\mathcal T_i$, while *a* ranges over the positive energy fibre.

```math
\Pi_i(t)=\int_0^\infty a^3 F_i(t,a)\,da,\qquad
\mathcal T_i\Pi_i=\frac{1}{E_i(t)}\frac{d\Pi_i}{dt}.
```

**2. Integration of the microscopic residual.** The local assumptions in MomentData give an integrable third moment, measurability, a locally uniform integrable Lipschitz bound on the weighted spectrum and integrability of both weighted derivatives. The [streaming derivative](CMBLean/TransportMoment.lean#L37) uses the T00 [dominated derivative](CMBLean/BrightnessLiouville.lean#L88) applied to the affine path. The [energy term](CMBLean/TransportMoment.lean#L45) uses the T00 [integration by parts](CMBLean/BolometricEnergy.lean#L31). Both reused statements retain their Paper 1 v4 (v1.1.6) contracts. At the evaluation point $a^4F_i(t,a)$ tends to zero at both 0⁺ and infinity.

```math
\begin{aligned}
\int_0^\infty a^4\partial_a F_i\,da
 &= [a^4 F_i]_0^\infty-4\Pi_i,\\
\int_0^\infty a^3\left(\frac{\partial_t F_i}{E_i}
             -\mathcal Z_i a\partial_a F_i\right)da
 &=\mathcal T_i\Pi_i+4\mathcal Z_i\Pi_i .
\end{aligned}
```

The [split](CMBLean/TransportMoment.lean#L49), [integrability](CMBLean/TransportMoment.lean#L55) and [balance](CMBLean/TransportMoment.lean#L61) hold without imposing the homogeneous equation. The two minus signs give the positive redshift term. At a fixed finite cutoff the upper boundary contributes a further term with the opposite sign to the redshift rate for a positive distribution.

**3. Common distribution.** At each nearby label the two spectra must be [readings](CMBLean/TransportMoment.lean#L77) of one distribution on positive momenta. The tangent relation from [EnergyRatio](CMBLean/EnergyRatio.lean#L66) is $u_N+e_N=\mathcal D(u_C+e_C)$. Hence the same momentum has $a_C=\mathcal D a_N$. The [moment transformation](CMBLean/TransportMoment.lean#L100) uses the released T07 [change of variable](CMBLean/BrightnessBoost.lean#L36). The measure supplies one power and the energy weight supplies three. The required Newtonian moment is integrable locally. The derivative bounds apply at the event. Equality only at that event would not identify derivatives.

```math
\Pi_C=\mathcal D^4\mathcal U_0\Pi_N,\qquad
\mathcal T_C(\mathcal U_0\Pi_N)
=\mathcal D^{-1}\mathcal U_0\mathcal T_N\Pi_N .
```

**4. Operator comparison.** The [second identity](CMBLean/TransportMoment.lean#L113) uses the T26 normalisation on a common ray. For an arbitrary differentiable Newtonian brightness write $P=\mathcal U_0\Pi_N$ and $\mathcal H_i=\mathcal T_i+4\mathcal Z_i$. Use the two affine energy laws, a local parameter change with $dt/ds_C=1/E_C$ and Eq. (I3). The [product rule](CMBLean/TransportMoment.lean#L127) and [cancellation](CMBLean/TransportMoment.lean#L120) give

```math
\begin{aligned}
\mathcal H_C(\mathcal D^4P)
 &=\mathcal D^4\mathcal T_C P
 +4\mathcal D^4P(\mathcal T_C\ln\mathcal D+\mathcal Z_C)\\
 &=\mathcal D^3\mathcal U_0\mathcal T_N\Pi_N
 +4\mathcal D^3 P\,\mathcal U_0\mathcal Z_N\\
 &=\mathcal D^3\mathcal U_0\mathcal H_N\Pi_N .
\end{aligned}
```

This is Eq. (I4) along the supplied paths. Uniqueness of the derivative converts the [local relation between brightness fields](CMBLean/TransportMoment.lean#L140) into an identity for their residuals. The [integrated theorem](CMBLean/TransportMoment.lean#L159) derives that relation from the two spectra, then compares their microscopic residual integrals. Positivity gives [equivalence of the two zero sets](CMBLean/TransportMoment.lean#L172).

**5. Distinguishing the weights.** The [Lean test](CMBLean/TransportMoment.lean#L178) takes constant readings $E_C=2$, $E_N=1$, both redshifts zero and Newtonian brightness *t*. With $t=s_C/2$ the CDM brightness is $16(s_C/2)$ and its derivative is 8. Using the brightness weight on the unit residual would predict 16.

**6. Independent spectral test.** The [rational calculation](scripts/test-proof-order.py) expands compact spectra in powers of energy and integrates the microscopic residual term by term. Take x = a/R and $F=A x^k(1-x)^m$ on the unit interval in *x*, zero outside. At the event A = 1. The independent beta integral and its normalised derivative give

```math
\Pi=AR^4\frac{(k+3)!\,m!}{(k+m+4)!},\qquad
\mathcal H\Pi=(b+4r+4\mathcal Z)\Pi ,
```

where *b* and *r* are the rates of *A* and ln R in the frame parameter at the event. Set $R_C=\mathcal D R_N$, $b_C=b_N/\mathcal D$ and $r_C=(r_N+\mathcal Z_N)/\mathcal D-\mathcal Z_C$. Among 1,296 pairs, 216 have zero residual. The quartic residual weight fails in 720 cases, including 240 with constant nonunit ratio and nonzero residual. Omitting the Doppler derivative fails in 936. Cutting the CDM integral at half its instantaneous support radius and holding the endpoint fixed gives 864 nonzero boundary corrections. These counts overlap. The register tests reject changes to the integrated statement and its transitive axiom set.

**7. Verification and decision.** [Run 52852763556](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52852763556) at [f60b7d9f](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/f60b7d9f852c703d18d5c38ef9f6bf6aae170733) restored 664 files and checked 828 exports among 2,453 compiled project constants. The proof archive has SHA-256 `b6aa94c7dd03eefb3a974fa9331700c749db4eb0e13cf284a51f1ee657358405`. All 814 earlier printed statements and transitive axiom sets agree, including the 563 released Programme I results. [Build and proof inputs](evidence/transport-moment/verification.json) · [Printed statements](evidence/transport-moment/exported-types.json) · [Transitive axioms](evidence/transport-moment/axioms.json). The evidence and documentation commit has its own archive digest and the same Lean inputs.

The [T27 contract](CONTRACTS.md#t27) now has 53 exports across SpatialSlots, EnergyRatio and TransportMoment. T26 is certified on its common domain. Eqs. (I3) and (I4) hold under the hypotheses above. **T27 is CERTIFIED** within that scope. [C9](README.md#v5-c9) remains PARTIAL because [T28](CONTRACTS.md#t28) still requires the first variation, the comparison of lifts and fixed-rank projection in Eqs. (I5)–(I10). No status changes for C1–C8 or C10.

## The logarithmic energy ratio

**v2.3.4 · T27 and C9 · PARTIAL.** The 18 [EnergyRatio results](CMBLean/EnergyRatio.lean) concern Paper 1 **arXiv v5 (manuscript v1.2.5)**, App. I, [V5-204](evidence/programme-ii/v1.2.5-claims.csv#L205), lines 2277–2286, Eq. (I3). The calculation compares two measurements of one photon. The Programme I results used here retain their original Paper 1 v4 (v1.1.6) references. No group or claim changes status.

**1. Corresponding directions.** With signature (−, +, +, +) let *p* be the affine null momentum and $u_i$ the unit observer for i = C, N. Both readings $E_i=-g(p,u_i)$ are positive. The [CDM label](CMBLean/EnergyRatio.lean#L55) suffices to reconstruct the Newtonian direction. Read the representative of unit CDM energy in the other frame.

```math
X_C=u_C+e_C=\frac{p}{E_C},\qquad
B=-g(X_C,u_N)=\frac{E_N}{E_C},\qquad
\mathcal D=B^{-1},\qquad e_N=\mathcal D X_C-u_N .
```

Thus [the two normalised tangents](CMBLean/EnergyRatio.lean#L66) satisfy $X_N=\mathcal D X_C$ by [SpatialSlots](#spatial-projection-and-the-redshift-coefficient). The pullback $\mathcal U_0$ evaluates a Newtonian quantity at this $e_N$. In the [finite boost](CMBLean/EnergyRatio.lean#L81) from T07, spatial subluminal velocity and the nonnegative rest metric give $\mathcal D=\gamma(1-v\cdot e_N)>0$. The reconstruction returns the original Newtonian direction.

**2. Energy independence.** At a fixed event, scaling *p* by a > 0 [scales both readings](CMBLean/EnergyRatio.lean#L30) by *a* and preserves [each direction](CMBLean/EnergyRatio.lean#L34) and [their energy ratio](CMBLean/EnergyRatio.lean#L41). Differentiation along this positive half-ray gives a [zero vertical derivative](CMBLean/EnergyRatio.lean#L47) of the logarithm. Hence the energy term in $\mathcal L_C=\mathcal T_C-\mathcal Z_C E_C\partial_{E_C}$ contributes zero on this field. The direction can still vary along the geodesic.

**3. Two observer gradients.** The [measured-ray theorem](CMBLean/EnergyRatio.lean#L176) uses a differentiable metric, momentum and observer fields along the supplied path. At the event the metric is symmetric, the connection is compatible, $\nabla_p p=0$ and the two covariant observer derivatives are evaluations of their respective T00 threading gradients on *p*. The T00 energy law applies twice. The [affine derivative](CMBLean/EnergyRatio.lean#L109) then follows from the quotient and logarithm rules.

```math
\begin{aligned}
\mathcal Z_i&=\tfrac13\Theta_i+A_a^{(i)}e_i^a+
 \sigma_{ab}^{(i)}e_i^ae_i^b, &
\frac{dE_i}{d\lambda}&=-E_i^2\mathcal Z_i,\\
\frac{d}{d\lambda}\ln\frac{E_C}{E_N}
&=-E_C\mathcal Z_C+E_N\mathcal U_0\mathcal Z_N .
\end{aligned}
```

**4. Common parameter.** The local [change of parameter](CMBLean/EnergyRatio.lean#L126) needs only $d\lambda/ds_C=1/E_C$ at the evaluation point. Dividing both terms by $E_C$ gives the [inverse factor](CMBLean/EnergyRatio.lean#L118) of [NormalisedFlow](CMBLean/NormalisedFlow.lean). The [logarithmic](CMBLean/EnergyRatio.lean#L135) and [ordinary](CMBLean/EnergyRatio.lean#L144) derivatives are

```math
\begin{aligned}
\mathcal T_C\ln\mathcal D
 &= -\mathcal Z_C+\mathcal D^{-1}\mathcal U_0\mathcal Z_N,\\
\mathcal T_C\mathcal D
 &= -\mathcal D\mathcal Z_C+\mathcal U_0\mathcal Z_N .
\end{aligned}
```

The first line is Eq. (I3). The second supplies the product rule for the next calculation. The [chart statement](CMBLean/EnergyRatio.lean#L157) takes a differentiable directional field whose restriction to the projected path agrees locally with the logarithmic ratio. Its differential acts on the full projected tangent divided by $E_C$, including the drift of direction. This is a local result on a supplied ray. Constructing the horizontal lift and varying the threading in T28 remain separate tasks.

**5. Limiting cases and counterexamples.** [Identical energy histories](CMBLean/EnergyRatio.lean#L221) give zero. At an event the [balance condition](CMBLean/EnergyRatio.lean#L229) is $\mathcal U_0\mathcal Z_N=\mathcal D\mathcal Z_C$. Equal energies alone are insufficient. The [crossing test](CMBLean/EnergyRatio.lean#L237) takes $E_C=1-2s_C$ and $E_N=1-3s_C$. At zero the ratio is one and its logarithmic derivative is one. The [unequal-rate test](CMBLean/EnergyRatio.lean#L246) takes $E_C=2-6s_C$ and $E_N=4-8s_C$. The rates at zero are 3 and 1. Eq. (I3) gives −1, omission of the inverse factor gives −2 and reversal gives −5/2.

**6. Independent calculation.** The [exact rational check](scripts/test-proof-order.py) uses a constant momentum of inertial energy *E* and direction cosine μ in Minkowski space. Let the collinear observer rapidities be $r_i(t)$ and write $w_i=\cosh r_i-\mu\sinh r_i$. One calculation differentiates $E_i=Ew_i$ with $dt/d\lambda=E$. The other differentiates the relative boost at the changing Newtonian direction cosine $m_N$, with $ds_C/dt=w_C$.

```math
m_N=\frac{\mu\cosh r_N-\sinh r_N}{w_N},\qquad
\frac{dm_N}{dt}=-\frac{dr_N}{dt}(1-m_N^2),\qquad
\mathcal D=\cosh(r_C-r_N)-m_N\sinh(r_C-r_N).
```

The 1,008 combinations use four choices of exponential rapidity and three rapidity derivatives per observer, and seven directions. All 3,024 comparisons at three energies agree. The sample includes 84 identical observer data pairs, 166 unit ratios with nonzero derivative and 434 nonunit ratios with unequal rates and nonzero Newtonian rate. Omission and reversal each fail in 438 cases. Freezing the Newtonian direction fails in 360 cases. These counts overlap. The export checks also reject a changed statement or axiom set for the measured-ray theorem.

**7. Verification and scope.** [Run 52777950810](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52777950810) at [7856f5c6](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/7856f5c62f0ec8fb0ce2a4118c0822d614f66711) restored 660 files and checked 814 exports among 2,392 compiled project constants. The proof archive has SHA-256 `583349b6ebe90f4ac995ce6c9351abe82be2aa984d2b41681873a18ce8ae2901`. All 796 earlier printed statements and transitive axiom sets agree, including the 563 released Programme I results. [Build and proof inputs](evidence/energy-ratio/verification.json) · [Printed statements](evidence/energy-ratio/exported-types.json) · [Transitive axioms](evidence/energy-ratio/axioms.json). The evidence and documentation commit has its own archive digest and the same Lean inputs.

[Eq. (I4)](evidence/programme-ii/v1.2.5-claims.csv#L206) still requires a justified energy integral, the vanishing boundary term and the transformation of the brightness residual on arbitrary inputs. [T27](CONTRACTS.md#t27) and [C9](README.md#v5-c9) remain PARTIAL. [T28](CONTRACTS.md#t28) remains OPEN.

## Spatial projection and the redshift coefficient

**v2.3.3 · T27 and C9 · PARTIAL.** The 21 [SpatialSlots results](CMBLean/SpatialSlots.lean) concern Paper 1 **arXiv v5 (manuscript v1.2.5)**. Sec. II A fixes the projection convention. Eqs. (17) and (D4) give the energy rate and the corresponding observer contraction. These results prepare the comparison in App. I. The two-frame logarithmic derivative in Eq. (I3) and the bolometric transport identity in Eq. (I4) remain open.

**1. Derivative and free indices.** [V5-012](evidence/programme-ii/v1.2.5-claims.csv#L13), lines 156–173. At an event use a symmetric spacetime pairing with g(u, u) = −1. The plus sign in the rest-space projector follows from the signature,

```math
h(x)=x+g(u,x)u,\qquad h(u)=0,\qquad g(u,h(x))=0,\qquad h^2=h .
```

The [pairing](CMBLean/SpatialSlots.lean#L36) is $g(hx,hy)=g(x,y)+g(x,u)g(y,u)$. For a nonzero rest vector the [positivity proof](CMBLean/SpatialSlots.lean#L45) uses a nondegenerate spacetime pairing and the Euclidean rest representation supplied by T00. A rest vector with zero Euclidean representative would pair to zero against every spacetime vector. The norm used to define differentiability supplies no signature assumption.

Apply the projection to the derivative tensor after taking the covariant derivative. For a covariant field of rank *n*, evaluate the result on any tuple,

```math
(\mathrm D T)(w,x_1,\ldots,x_n)
=(\nabla T)(hw,hx_1,\ldots,hx_n).
```

Slot zero carries the derivative direction. At rank zero it is the only slot. An observer in [any slot](CMBLean/SpatialSlots.lean#L64) gives zero and [spatial tuples](CMBLean/SpatialSlots.lean#L72) are unchanged. For a [vector gradient](CMBLean/SpatialSlots.lean#L80) the corresponding map is hAh. For a unit rest direction *e*, the [screen identity](CMBLean/SpatialSlots.lean#L88) follows because the original T08 screen kills the observer,

```math
P=h-e\otimes e^\flat,\qquad P(hA(he))=P(Ae).
```

**2. Variation of the projector.** At a fixed event hold the metric and derivative argument *w* fixed. Vary the observer through *u* with spatial variation *v*. Applying the [T08 product rule](CMBLean/MovingScreen.lean#L44) and projecting onto the initial rest space gives

```math
\delta h(w)=g(v,w)u+g(u,w)v,\qquad h\,\delta h(w)=g(u,w)v.
```

The [fixed-input test](CMBLean/SpatialSlots.lean#L108) uses the original observer as the fixed argument. The result is −v, even though the initial projection of that argument vanishes. Freezing the projector gives zero. The observer variation here is distinct from differentiation along the photon path.

**3. Differentiated orthogonality.** [V5-176](evidence/programme-ii/v1.2.5-claims.csv#L177), App. D, lines 1995–2008. Use a differentiable moving frame along the ray. The connection matrix acts on vector components and the metric varies at fixed components according to

```math
\nabla_p x=\frac{dx}{d\lambda}+\Gamma x,\qquad
\frac{dg}{d\lambda}(x,y)=g(\Gamma x,y)+g(x,\Gamma y).
```

The [T00 pairing derivative](CMBLean/PhotonEnergyRate.lean#L71) incorporates both terms. Differentiate [unit norm](CMBLean/SpatialSlots.lean#L133) and [orthogonality](CMBLean/SpatialSlots.lean#L123) as identities along the curve, before taking spatial components,

```math
g(u,\nabla_p u)=0,\qquad
g(u,\nabla_p e)=-g(e,\nabla_p u).
```

A spatial direction can therefore have a derivative with a temporal component. Projecting first would erase the coefficient needed in Eq. (D4).

**4. Affine energy and sign.** [V5-043](evidence/programme-ii/v1.2.5-claims.csv#L44), Sec. III, lines 513–522. Let p = E(u + e) be future null with E = −g(p, u) > 0. The [null diagonal](CMBLean/PhotonEnergyRate.lean#L52) in T00 retains the full velocity gradient. Its skew part vanishes on the repeated argument,

```math
\mathcal Z=\frac{\Theta}{3}+A_a e^a+\sigma_{ab}e^ae^b,
\qquad g(p,\nabla_p u)=E^2\mathcal Z .
```

Since $g(u,\nabla_p u)=0$, the same diagonal is $E\,g(e,\nabla_p u)$. This gives the [exact coefficient](CMBLean/SpatialSlots.lean#L147). Independently, differentiate the measured energy and use affine parallel transport of *p*. The [product form](CMBLean/SpatialSlots.lean#L173) reads

```math
\frac{dE}{d\lambda}=-g(p,\nabla_p u)
=E\,g(u,\nabla_p e)=-E^2\mathcal Z .
```

Dividing by one positive energy yields Eq. (D4). Only the contraction eliminates the rotation term. The direction equation can still depend on rotation.

**5. Change of derivative direction.** Write X = p/E. The [inverse energy derivative](CMBLean/SpatialSlots.lean#L200) follows by the quotient rule. The [measured-ray result](CMBLean/SpatialSlots.lean#L226) uses [T00](CMBLean/PhotonEnergyRate.lean#L86) directly and gives

```math
\begin{aligned}
\nabla_p X&=\mathcal Z p,& g(u,\nabla_p X)&=-E\mathcal Z,\\
\nabla_X X&=\mathcal Z X,& g(u,\nabla_X X)&=-\mathcal Z .
\end{aligned}
```

The factor of energy disappears when the derivative direction changes. The two contractions agree when the rate vanishes or the numerical energy is one. Both cases can conceal a parameter error.

For [V5-207](evidence/programme-ii/v1.2.5-claims.csv#L208), App. I, lines 2308–2316, the same momentum $p=E_N X_N=E_C X_C$ gives the [tangent relation](CMBLean/SpatialSlots.lean#L263) $X_N=\mathcal D X_C$ with $\mathcal D=E_C/E_N>0$. This is the algebraic identification in the unnumbered paragraph. The I3 register reference identifies the ratio used there. Its derivative and the horizontal lift are separate obligations.

**6. Retained order.** In the FLRW background the redshift rate is *H* and the transverse tilt vanishes. The [first variation](CMBLean/SpatialSlots.lean#L255) of the product is

```math
\left.\frac{d}{d\epsilon}
 \bigl[-E(\epsilon)\mathcal Z(\epsilon)v_\perp(\epsilon)\bigr]\right|_{\epsilon=0}
=-E(0)H\,v_\perp'(0).
```

The coefficient variation multiplies the zero background tilt. This recovers the sign and energy factor in the projector term of v5 App. D before division by −E. The v4 result in Programme I, T08, and its hypotheses remain unchanged. No finite-tilt truncation is asserted.

**7. Independent checks.** The [rational tests](scripts/test-proof-order.py) use a time direction and two spatial directions, sufficient to distinguish expansion, trace-free shear and skew rotation on the test plane. Four exact boosts give 108 fixed vector inputs. Freezing the projector loses 90 nonzero variations. For one through six total covariant slots, put the observer in one slot at a time. Each of the 84 tests vanishes with all projections and becomes nonzero if the selected projection is omitted.

In the ray calculation the frame has derivative Γ at the event. Compute the ordinary component derivatives of the momentum and observer, differentiate the metric pairing, and reconstruct the derivative of the direction from the quotient. Compare with the kinematic contraction using

```math
\mathcal Z=H+A\mu+S(\mu^2-\nu^2),\qquad \mu^2+\nu^2=1.
```

All 720 cases pass. Dropping the connection from the direction derivative changes 675 contractions. Confusing the affine and normalised rates changes 376. Reversing the sign changes the 564 nonzero rates. These finite tests probe the implementation and sign conventions. The Lean proofs use arbitrary vectors under their recorded hypotheses.

**8. Scope and verification.** [T27](CONTRACTS.md#t27) now has the single-frame calculation. EnergyRatio must compare the two redshift rates in the CDM parameter for Eq. (I3). TransportMoment must control differentiation under the integral and the boundary term for Eq. (I4). [C9](README.md#v5-c9) also requires T28. The figure retains its partial C9 outline.

[Run 52722497596](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52722497596) at [a4336f7a](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/a4336f7afc0f9f1d4c96d9acba4317cfce01b9e6) restored 656 files and checked 796 exports among 2,365 compiled project constants. The proof archive has SHA-256 `5f594db62a54971566db66998a95127331f26292cdb5a63b469c998825615a3d`. All 775 earlier printed statements and transitive axiom sets agree, including the 563 released Programme I results. [Build and proof inputs](evidence/spatial-slots/verification.json) · [Printed statements](evidence/spatial-slots/exported-types.json) · [Transitive axioms](evidence/spatial-slots/axioms.json). The evidence and documentation commit has its own archive digest and the same Lean inputs.

## Common incoming data at one receiver

**v2.3.2 · T26 CERTIFIED · C9 PARTIAL.** The 16 [IncomingSky results](CMBLean/IncomingSky.lean) address [V5-202](evidence/programme-ii/v1.2.5-claims.csv#L203), Paper 1 **arXiv v5 (manuscript v1.2.5)**, App. I, lines 2262–2267. The paragraph is unnumbered. The two [register anchors](evidence/programme-ii/v1.2.5-groups.csv) are the surrounding Eqs. (I1) and (I2). The new question is whether two independently specified solutions agree. Operator covariance alone allows solutions with different initial values.

**1. Common domain.** Fix a terminal point in the common domain of dependence and supply its selected affine characteristic γ in a shared shell chart. Its tangent is the given spray along the segment. Write the incoming section locally as the zero set of a function restricted to this ray. If *b* is the reception parameter and *a* starts the search, the selection rule is

```math
h(t)=\sigma(\gamma(t)),\qquad
a\le s<b,\qquad h(s)=0,\qquad h'(s)\ne 0 .
```

The [regularity check](CMBLean/IncomingSky.lean#L16) excludes a tangent contact. Local transversality does not exclude another crossing elsewhere. Assume uniqueness among eligible hits in the search interval. The two selections then give the [same parameter](CMBLean/IncomingSky.lean#L110). Both fields evaluate the same physical incoming datum at that event and momentum. In particular, with $z_i(t)=r_i(\gamma(t))$ and $r_i$ the inverse of the label map $q_i$,

```math
f_C(z_C(s))=f_{\mathrm{in}}(\gamma(s))=f_N(z_N(s)).
```

The [initial equality](CMBLean/IncomingSky.lean#L113) uses the two data assignments separately. One common path and its physical interpretation are inputs. There is no assertion of global geodesic existence, uniqueness across multiple images or automatic coverage of the sky by a single chart.

**2. From the equation to the trace.** Along the selected segment assume differentiable overlapping chart pairs, positive local energies and differentiable fields satisfying their respective zero normalised rates. Write *Y* for the affine tangent. The chain rule and positivity give the [trace derivative](CMBLean/IncomingSky.lean#L52) for the local field,

```math
\frac{d}{dt}f_C(z_C(t))
=df_C\bigl(dr_C\,Y\bigr)
=E_C\,\mathcal L_C f_C=0 .
```

For the other field first apply the [homogeneous equivalence](CMBLean/NormalisedFlow.lean#L115) from Eq. (I2). Differentiability of the composite follows from the chart identities and the differentiability of the Newtonian field at the corresponding label. The [pulled-back derivative](CMBLean/IncomingSky.lean#L123) vanishes on the same segment,

```math
\frac{d}{dt}(\mathcal U_{CN} f_N)(z_C(t))
= E_C\,\mathcal D^{-1}(\mathcal U_{CN}\mathcal L_N f_N)(z_C(t))=0 .
```

The [fundamental theorem of calculus](CMBLean/IncomingSky.lean#L37) applied to each trace gives

```math
\begin{aligned}
f_C(z_C(b)) &= f_C(z_C(s)) = f_N(z_N(s))\\
&= (\mathcal U_{CN}f_N)(z_C(s))
 = (\mathcal U_{CN}f_N)(z_C(b)).
\end{aligned}
```

This proves the [distribution identity](CMBLean/IncomingSky.lean#L141) at every terminal point with those hypotheses. [Undoing the chart transition](CMBLean/IncomingSky.lean#L151) gives the same result at the two corresponding endpoint labels. The uniqueness proved here is along the supplied characteristic. Uniqueness of the selected intersection was assumed.

**3. Reception and integration.** Keep the event, physical observer, direction embedding and energy scale fixed. At each positive energy and unit direction supply one such beam ending at the common shell point for p = E(u + e). The two terminal identifications attach the physical distributions *F* and *G* to their respective traces. This family permits different local charts for different samples. Its physical receiver interpretation is supplied separately from the scalar trace calculation. [Equality at each sample](CMBLean/IncomingSky.lean#L181) implies [almost-everywhere equality](CMBLean/IncomingSky.lean#L188) of the weighted integrands on positive energies. A finite moment for one field suffices for both,

```math
\Pi_F(e)=\int_0^\infty E^3 F(E(u+e))\,dE
=\int_0^\infty E^3 G(E(u+e))\,dE=\Pi_G(e).
```

The [brightness proof](CMBLean/IncomingSky.lean#L194) transfers integrability before identifying the integrals. For each rank and receiver test tensor *U*, assume integrability of the angular product for one sky. The [angular proof](CMBLean/IncomingSky.lean#L202) transfers that property to the other and applies [T10](CMBLean/FixedEndpoint.lean#L182) with the same normalisation,

```math
\frac{1}{\Delta_\ell}\int_{S^2}\Pi_F(e)\,U_{A_\ell}e^{A_\ell}\,d\Omega
=
\frac{1}{\Delta_\ell}\int_{S^2}\Pi_G(e)\,U_{A_\ell}e^{A_\ell}\,d\Omega .
```

The result holds test by test without a rank cutoff or an interchange of an infinite expansion and an integral. The original T10 calculation for supplied trace laws remains unchanged.

**4. Failure cases.** If the ray [misses the section](CMBLean/IncomingSky.lean#L21), agreement there can hold vacuously. The [constant traces](CMBLean/IncomingSky.lean#L28) zero and one both have zero derivative and different terminal values. A change of physical receiver is a separate issue. For corresponding directions in the two frames the [T07 integral transformation](CMBLean/BrightnessBoost.lean#L36) gives

```math
E'=D E,\qquad \Pi'(e')=D^4\Pi(e).
```

For nonzero finite brightness and a positive nonunit Doppler factor, the [changed receiver](CMBLean/IncomingSky.lean#L224) sees a different directional brightness. Here D compares physical receivers. The transport calculation above ultimately compares the fields in a single receiver frame.

**5. Independent calculation.** The [exact rational test](scripts/test-proof-order.py) follows flat null rays with longitudinal direction cosine μ to the event (T, X). The emission plane is t = 0 in the Newtonian chart. In a boosted chart let *c* and *s* be the hyperbolic cosine and sine of the rapidity. The primed event is (T′,X′). With *m* the boosted direction cosine and *W* the boosted energy, solve for the intersection in the boosted chart,

```math
\begin{aligned}
D&=c-\mu s,\qquad W=DE,\qquad m=(c\mu-s)/D,\\
t'_0&=-s(X'-mT')/(c+s m),\qquad x'_0=X'+m(t'_0-T'),\\
x_0&=c x'_0+s t'_0=X-\mu T,\qquad c+s m=D^{-1}>0 .
\end{aligned}
```

Of 168 rays, 117 have nonzero primed emission time. All recover the same emission point. The incoming spectrum is $(2+x_0^2)(1+\mu/2)(1+E)$ on 0 < E ≤ 1 and zero above the cutoff. At five positive energies per ray all 840 samples agree after relabelling. Substitution of W for E without conversion changes 426. Integrating the cubic weight on the physical support gives a spectral factor of 1/4 + 1/5. Integrating in the changed receiver frame moves the cutoff to D and changes the brightness in 126 cases. All recover the common brightness after conversion. Six further controls distinguish a miss, tangency, a hit at reception, two eligible hits, a hit at the start and a second root outside the interval.

**6. T26 review.** [ShellCharts](#affine-transport-on-one-null-shell) proves Eq. (I1) for arbitrary differentiable scalar tests. [NormalisedFlow](#energy-normalisation-and-the-source) proves Eq. (I2), including the nonzero residual and source checks that the homogeneous equation cannot distinguish. IncomingSky proves V5-202 under the preceding hypotheses. These results close the [T26 contract](CONTRACTS.md#t26) with 46 exports. [C9](README.md#v5-c9) still requires T27 on the transported brightness and T28 on tilt and angular projection. The additional results leave Programme I, its edition references, T21–T25 and C10 unchanged.

**7. Build record.** [Run 52680511201](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52680511201) at [0314a2b8](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/0314a2b8194a84fefb14004ab31310ef2ef599f3) restored 652 files and checked 775 exports among 2,318 compiled project constants. The proof archive has SHA-256 `c59061ec0cac6651b07f80e4fca1555b6e1a29cc6ae0431527e8af55fd2ea1ea`. All 759 earlier printed statements and transitive axiom sets agree, including the 563 released Programme I results. [Build and proof inputs](evidence/incoming-sky/verification.json) · [Printed statements](evidence/incoming-sky/exported-types.json) · [Transitive axioms](evidence/incoming-sky/axioms.json). The evidence and documentation commit has its own archive digest and the same Lean inputs.

## Energy normalisation and the source

**v2.3.1 · T26 and C9 · PARTIAL.** The 15 [NormalisedFlow results](CMBLean/NormalisedFlow.lean) establish [V5-203](evidence/programme-ii/v1.2.5-claims.csv#L204), Paper 1 **arXiv v5 (manuscript v1.2.5)**, App. I, lines 2269–2277, Eq. (I2). A common affine derivative gives two different rates when the measured energies differ and the derivative is nonzero. A prescribed source must transform with the rate. The source calculation is a consequence of Eq. (I2). The manuscript states the operator identity and its homogeneous implication.

**1. Corresponding labels.** Use the differentiable local chart pairs and inverse identities of [ShellCharts](#affine-transport-on-one-null-shell). The CDM label is mapped to the Newtonian label for the same shell point. The [ratio](CMBLean/NormalisedFlow.lean#L54) uses the Newtonian energy at that mapped label,

```math
z_N=\phi(z_C),\qquad \phi=q_N^{-1}\circ q_C,\qquad
\mathcal D(z_C)=\frac{E_C(z_C)}{E_N(\phi(z_C))}>0 .
```

Both energies are strictly positive at the point. This excludes the zero momentum. The reciprocal energies multiply the result after differentiation, so their derivatives and uniform lower bounds are unnecessary. The [observer specialisation](CMBLean/NormalisedFlow.lean#L138) takes both readings on one photon. For a subluminal spatial tilt, the [finite ratio](CMBLean/NormalisedFlow.lean#L149) reuses the exact [T06 energy theorem](CMBLean/PhotonBoost.lean#L33) of Programme I. With the Newtonian observer as reference the result is

```math
\mathcal D=\gamma(v)\bigl(1-g(v,e_N)\bigr).
```

**Edition and order.** Paper 1 **arXiv v4 (manuscript v1.1.6)** and **arXiv v5 (manuscript v1.2.5)** both give the first-order energy map in App. D, Eq. (D1). The Lorentz factor first differs from unity at second order in the tilt. The [T06 contract](CONTRACTS.md#t06--exact-photon-frame-map) distinguishes the finite map from this first-order corollary. The exact operator law here uses v5 Eq. (I2).

The ratio calculation uses a symmetric pairing, a unit reference observer and a supplied momentum split. The subluminal bound makes the Lorentz factor positive. The transport theorem requires the positive measured energies themselves. No new transport claim is attributed to T06.

**2. Operator law.** At corresponding points let A denote the common affine derivative in v5 Eq. (I1). Linearity of the differential permits [division of the tangent](CMBLean/NormalisedFlow.lean#L23) or division of the derivative. For an arbitrary differentiable Newtonian scalar field, the [normalised identity](CMBLean/NormalisedFlow.lean#L68) follows pointwise,

```math
\begin{aligned}
A&=\mathcal X_C(\mathcal U_{CN}f_N)
   =\mathcal U_{CN}(\mathcal X_N f_N),\\
\mathcal L_C(\mathcal U_{CN}f_N)
 &=\frac{A}{E_C}
  =\frac{\mathcal U_{CN}E_N}{E_C}
    \frac{A}{\mathcal U_{CN}E_N}
  =\mathcal D^{-1}\mathcal U_{CN}(\mathcal L_N f_N).
\end{aligned}
```

The [representative version](CMBLean/NormalisedFlow.lean#L79) accepts two tangent vectors whose images agree in the common chart. [Successive changes](CMBLean/NormalisedFlow.lean#L34) cancel the intermediate energy when all three readings refer to the same photon. These are local statements. The affine spray and the differentiable overlap remain inputs.

**3. Source convention.** For a supplied Newtonian right-hand side in the energy-normalised equation, positivity permits cancellation of the inverse ratio. This proves the [two-way equivalence](CMBLean/NormalisedFlow.lean#L90)

```math
\mathcal L_N f_N=S_N
\quad\Longleftrightarrow\quad
\mathcal L_C(\mathcal U_{CN}f_N)=\mathcal D^{-1}\mathcal U_{CN}S_N .
```

If the supplied quantity is instead an [affine source](CMBLean/NormalisedFlow.lean#L103), each observer divides it once by the corresponding energy. A second division would alter the rate. This argument prescribes no collision physics. Setting the source to zero gives [homogeneous equivalence](CMBLean/NormalisedFlow.lean#L115). It identifies the differential equations without selecting a solution.

**4. Exact failure test.** [Equality of the uncorrected rates](CMBLean/NormalisedFlow.lean#L124) reduces to a product of the affine residual and the difference of the two energies,

```math
\frac{A}{E_C}=\frac{A}{\mathcal U_{CN}E_N}
\quad\Longleftrightarrow\quad
A=0\quad\text{or}\quad E_C=\mathcal U_{CN}E_N .
```

The [mixed probe](CMBLean/NormalisedFlow.lean#L162) reuses the affine derivative 12 in the coordinate example of v2.3.0. The CDM and Newtonian energies in this example are 3 and 6. The corresponding rates are 4 and 2. Multiplying the Newtonian rate by the inverse ratio gives 4. Omitting the factor gives 2 and using the forward ratio gives 1. This coordinate diagnostic is separate from the physical boost test.

**5. Independent physical check.** On a flat ray take constant Newtonian energy E and longitudinal direction cosine μ. Write c and s for the hyperbolic cosine and sine of the boost rapidity, q for its exponential, W for the CDM energy and y for the CDM direction cosine. The Lorentz transformation gives

```math
W=(c-\mu s)E,\qquad Wy=(c\mu-s)E,\qquad
E(1+\mu)=qW(1+y).
```

Use a scalar field with both spatial and momentum dependence. The Newtonian streaming derivative per unit Newtonian energy is known directly,

```math
f_N=(t+2x)E(1+\mu),\qquad S_N=(1+2\mu)E(1+\mu).
```

The [independent test](scripts/test-proof-order.py) differentiates the pulled-back field in CDM variables at t + 2x = 3. With a the rapidity derivative in the CDM energy-normalised parameter, the rates are

```math
\begin{aligned}
\dot t&=c+sy,& \dot x&=s+cy, & \dot q&=aq,\\
\dot W&=-ayW,& \dot y&=-a(1-y^2).
\end{aligned}
```

The three momentum terms cancel when differentiating the product qW(1+y). The remaining time and space terms give the transformed source independently of the ratio calculation. All 336 rational comparisons pass. Of these, 48 have zero residual and 120 have equal energies, including 36 with nonzero tilt. Twelve cases satisfy both controls. The remaining 180 detect each of three errors, namely omitting the factor, reversing it or dividing twice. Testing the correct source and two perturbed values per case gives 1,008 checks of the equivalence.

**6. Scope and evidence.** The two T26 modules now supply 30 declarations. [T26](CONTRACTS.md#t26) remains PARTIAL because common incoming data and fixed-receiver equality are a separate implication. [C9](README.md#v5-c9) also requires T27 and T28. Its thin blue outline remains appropriate. Programme I, C10, the group identifiers and the approved diagram are unchanged.

**Build history.** [Run 52616889073](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52616889073) at [cfbca61a](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/cfbca61af5d41058c2c236b6f311e708c6d9699d) failed at the source equivalence. The proof passed the source as an explicit argument to a composition lemma with implicit arguments. The correction applies the source to the transition-point equality before cancelling the positive multiplier. The conclusion and mathematical hypotheses are unchanged.

[Run 52617743354](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52617743354) at [c3aaedb4](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/c3aaedb4dbd2e8c086e243f88fc581bf5cd20736) restored 648 files and checked 759 exports among 2,237 compiled project constants. The proof archive has SHA-256 `090450812e50190b3c04d155c9e87ccadfc404694595bf290b0c6a5edb840ee0`. All 744 preceding statements and transitive axiom sets agree, including the 563 released Programme I results. [Build and proof inputs](evidence/normalised-flow/verification.json) · [Printed statements](evidence/normalised-flow/exported-types.json) · [Transitive axioms](evidence/normalised-flow/axioms.json). The evidence and documentation commit has its own archive digest and the same Lean inputs.

**7. Next calculation.** [IncomingSky](PROOF-ORDER.md#v23--transport-and-change-of-threading) returns to [V5-202](evidence/programme-ii/v1.2.5-claims.csv#L203), lines 2262–2267 between Eqs. (I1) and (I2). The argument must use a common characteristic, a unique transverse incoming intersection and equal physical data, followed by comparison in the same physical receiver frame. A ray missing the incoming surface and a change of receiver test two distinct assumptions.

## Affine transport on one null shell

**v2.3.0 · T26 and C9 · PARTIAL.** The [15 ShellCharts results](CMBLean/ShellCharts.lean) establish the affine part of [V5-201](evidence/programme-ii/v1.2.5-claims.csv#L202), Paper 1 **arXiv v5 (manuscript v1.2.5)**, App. I, lines 2248–2261, Eq. (I1). A scalar field can have a nonzero derivative along the ray. Expressing that field in CDM variables and differentiating along the CDM lift gives the Newtonian derivative at the corresponding label.

**1. Physical identification.** Fix an event and a nonzero future-null momentum. For each unit observer use the same symmetric spacetime pairing, with positive measured energy. Read the energy and rest direction, then write the momentum as

```math
E_i=-g(p,u_i),\qquad e_i=E_i^{-1}p-u_i,\qquad
p=E_i(u_i+e_i),\qquad i\in\{C,N\}.
```

The [two readings](CMBLean/ShellCharts.lean#L31) have unit directions orthogonal to their respective observers. This reuses [observer_read_write](CMBLean/FixedEndpoint.lean#L25), which invokes [photon_direction_split](CMBLean/PhotonEnergyRate.lean#L19). In the [opposite order](CMBLean/ShellCharts.lean#L20), writing a positive energy and spatial direction and reading them back recovers the pair. Unit length of the direction is needed to make the written momentum null. The inverse calculation itself uses only spatiality, unit observer and positive energy. The original event and selected-ray results of Paper 1 **arXiv v4 (manuscript v1.1.6)** keep their original scope. Eq. (I1) has no v4 equation number.

**2. What is assumed.** Work in intrinsic local coordinates on the future shell, away from zero momentum and any singular direction coordinates. Let y denote the physical point in that chart. The [chart hypotheses](CMBLean/ShellCharts.lean#L50) supply maps from each label space into the common coordinate space and back. At the relevant points both maps are differentiable. Each composition is the identity in a neighbourhood of its base point. The argument requires no inverse on an open set of ambient four-momenta. The eventwise split identifies the physical labels. It does not construct a differentiable atlas. The supplied affine tangent Y is the value of one geodesic spray. The calculation applies to every tangent and contains no extra field equation.

**3. From labels to tangents.** Write the maps as q and r, with the threading indicated by the subscript. The [transition](CMBLean/ShellCharts.lean#L71) takes one reading to the other and returns to the starting label under the reverse transition. Differentiating the two local identities gives

```math
z_i=r_i(y),\quad q_i(z_i)=y,\qquad
dq_i|_{z_i}\,dr_i|_y=1,\qquad dr_i|_y\,dq_i|_{z_i}=1 .
```

Thus the [unique representative](CMBLean/ShellCharts.lean#L91) of Y in chart i is its image under the derivative of the reading map. Both lifts are computed separately. The chain rule now gives the [pushforward](CMBLean/ShellCharts.lean#L108)

```math
\phi=r_N\circ q_C,\qquad X_i=dr_i|_y\,Y,\qquad
d\phi|_{z_C}X_C=dr_N|_y\,dq_C|_{z_C}\,dr_C|_y\,Y=X_N .
```

**4. Test fields.** For any real field f differentiable at the Newtonian label, apply its derivative to this equality. The [affine theorem](CMBLean/ShellCharts.lean#L118) gives v5 Eq. (I1) pointwise throughout the overlap,

```math
\mathcal X_C(\mathcal U_{CN}f)(z_C)
=d(f\circ\phi)|_{z_C}X_C
=df|_{z_N}X_N
=(\mathcal U_{CN}\mathcal X_N f)(z_C).
```

The [second formulation](CMBLean/ShellCharts.lean#L131) accepts two coordinate vectors whose images in the common chart coincide. Uniqueness of the representatives recovers the same result. A test on collisionless solutions alone would reduce this comparison to equality of two zeros.

**5. Failure control in Lean.** Use the local map below for positive x. This polynomial map isolates the coordinate derivative. It makes no assumption about a physical Lorentz boost.

```math
\phi(x,E)=(x,xE),\qquad f(x,W)=xW,\qquad
d\phi|_{(2,3)}(1,0)=(1,3).
```

The pulled-back field is x²E. Its derivative along the first coordinate at (2,3) is 12. At (2,6) the target derivative applied to (1,3) is also 12. Holding the new energy fixed gives 6. The [mixed test](CMBLean/ShellCharts.lean#L157) checks all three values by differentiation.

**6. Independent physical control.** The [exact rational checks](scripts/test-proof-order.py) use a flat null ray of constant energy E and longitudinal direction cosine μ. Let c and s be the hyperbolic cosine and sine of the boost rapidity, with affine rapidity derivative a. Obtain the target energy W and longitudinal momentum P directly from the Lorentz matrix. Independently propagate energy and direction cosine η in the boosted frame.

```math
\begin{aligned}
W&=E(c-\mu s), & P&=E(\mu c-s), & \eta&=P/W,\\
\dot W&=-aP, & \dot P&=-aW, & \dot\eta&=-a(1-\eta^2).
\end{aligned}
```

With coordinate time derivative along the affine ray equal to E, differentiate the same test field in the two representations,

```math
(1+t)(W+2P)=(1+t)W(1+2\eta).
```

All 480 comparisons agree, including 120 constant boosts. Each case checks the inverse and the preserved transverse norm. Among the 360 varying boosts, dropping the energy contribution changes 306 derivatives. Dropping the angular contribution changes all 360, as does freezing both labels. A vanishing coefficient can conceal an omitted term in an individual test. These checks exercise the chart interpretation independently of the general proof.

**7. Scope and verification.** [T26](CONTRACTS.md#t26) and [C9](README.md#v5-c9) are PARTIAL. The [figure](figures/claims.svg) changes only the status of C9. T27 and T28 remain OPEN. C10 and all Programme I contracts retain their evidence and hypotheses. [Run 52559948475](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52559948475) at [06092a89](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/06092a89994e21fc1fcc0cc5977bcb377a096a7c) restored 644 files and checked 744 exports among 2,218 compiled project constants. The proof archive has SHA-256 `b473df858e388aa9e3aee6155aa7495eff6e2d1260af10aab21485a7d33c9459`. All 729 preceding statements and transitive axiom sets agree, including the 563 released Programme I results. [Build and proof inputs](evidence/shell-charts/verification.json) · [Printed statements](evidence/shell-charts/exported-types.json) · [Transitive axioms](evidence/shell-charts/axioms.json). The evidence and documentation commit has its own archive digest and the same Lean inputs.

**8. Next calculation.** [NormalisedFlow](PROOF-ORDER.md#v23--transport-and-change-of-threading) must divide by the two positive energies at corresponding labels in v5 Eq. (I2), including the transformation of a supplied right-hand side. A nonzero residual and unequal energies test the inverse factor. The conclusion for common incoming data in V5-202 still requires uniqueness and a transverse intersection. Brightness transport and the first variation are separate steps.

## Coherent power at fixed geometry

**v2.2.6 · T25 and C10 · CERTIFIED under the recorded hypotheses.** Twenty-one [CoherentPower](CMBLean/CoherentPower.lean) results retain the interference term in the power of a complex mode and give both signs of the common-screen bias for one lens. They complete the qualification preceding Eq. (H5) in Paper 1 **arXiv v5 (manuscript v1.2.5)** App. H. This result concerns the sign that can be inferred from geometry. An estimate of the observed CMB power correction requires additional statistics.

**1. Source and edition record.** [V5-198](evidence/programme-ii/v1.2.5-claims.csv), lines 2220–2227, relates the sign and size of a correction to the source and lens distributions and their correlations. V5-199, lines 2229–2240, gives the order of the sky operations. [Comparison records 671 and 1248](evidence/programme-ii/coverage.csv), counting the header, distinguish a quantitative spectral prediction from the fixed-lens sign test. The present calculation answers the latter. The independent readings and the original ledger retain their intake judgements.

Paper 1 **arXiv v4 (manuscript v1.1.6)** Eq. (88) corresponds to v5 Eq. (76), Sec. VII. T17 gives the [cubic](CMBLean/RemapPower.lean#L48) and [quartic](CMBLean/RemapPower.lean#L53) coefficients of the power of the retained amplitude. Setting the third amplitude to zero leaves twice the real cross product and the squared second amplitude. This [algebraic reuse](CMBLean/CoherentPower.lean#L22) assigns no perturbative order to a general screen error. The centred independent primary model used for a vanishing cubic mean in v5 Sec. VII, lines 1607–1614 and 1640–1649, is a separate statistical assumption. No such cancellation is imposed on these modes.

**2. Two subtraction orders.** Let z be the mode of the sky obtained by remapping each source individually and w the mode obtained by applying a common remapping after source integration. Let e = w − z. The [sky difference](#remapping-a-distributed-source) uses the order of v5 Eq. (H5), so its projected value d is z − w = −e. Define the signed power bias of the common prescription by

> D = |w|² − |z|² = 2 Re(z conj(e)) + |e|²
>
> D = −2 Re(w conj(d)) − |d|².

The [complex expansion](CMBLean/CoherentPower.lean#L15) follows by expanding the real and imaginary parts. The [first expression](CMBLean/CoherentPower.lean#L28) takes the individual sky as reference. The [second expression](CMBLean/CoherentPower.lean#L34) changes the reference as well as the sign of the amplitude difference. A supplied [real-linear mode](CMBLean/CoherentPower.lean#L62) maps the angular residual to d. It is defined on the angular functions under consideration. This calculation never moves a projection through a distance integral. If at each angle the individual evaluation is integrable and shifts agree almost everywhere on contributing distances, the [support theorem](CMBLean/CoherentPower.lean#L68) uses DistributedSky to give identical skies and zero bias.

**3. Sign controls.** An [unchanged mode](CMBLean/CoherentPower.lean#L39) gives zero. A [vanishing real cross product](CMBLean/CoherentPower.lean#L42) leaves the squared error. For a real unit mode and [real change](CMBLean/CoherentPower.lean#L46) t the bias is 2t + t². Thus the changes +t and −t give [opposite signs](CMBLean/CoherentPower.lean#L51) for 0 < t < 2. At t = 2 the negative change leaves the power unchanged. For t > 2 it increases the power. A [common phase](CMBLean/CoherentPower.lean#L56) with modulus one cancels from both powers, so randomising that phase alone cannot remove the effect.

**4. Lens and amplitudes.** Use the [two-plane construction](#subtraction-at-fixed-angle) with F(r, θ) = u r θ in a flat scalar Born calculation and reference direction zero. For a screen at t > 0 the [signed kernel](CMBLean/CoherentPower.lean#L84) in v5 Eq. (H1) reduces on (0,t] to −uθ W(t,r). This is [integrable](CMBLean/CoherentPower.lean#L90) there. The T24 [area integral](CMBLean/ForegroundWeights.lean#L161) gives t/2. The [potential](CMBLean/CoherentPower.lean#L100) is −utθ/2 and its [angular derivative](CMBLean/CoherentPower.lean#L112) is −ut/2.

Represent a unit-frequency mode of real amplitude A and phase p by the complex pair (A cos p, A sin p). Its [auto power](CMBLean/CoherentPower.lean#L121) is A². The [sum with a second plane](CMBLean/CoherentPower.lean#L126) of amplitude B and phase q has power A² + B² + 2AB cos(p − q). The common prescription gives both planes the phase −ub/2. The individual prescription uses −us/2 and −ub/2. Subtracting gives the [two-plane result](CMBLean/CoherentPower.lean#L141)

> D = 2AB [1 − cos(u(b − s)/2)].

Both auto powers cancel. With [equal phases modulo a full turn](CMBLean/CoherentPower.lean#L147) the bias vanishes, including equal screens or zero lens. Reversing B [reverses D](CMBLean/CoherentPower.lean#L151) at fixed geometry. The [explicit witness](CMBLean/CoherentPower.lean#L156) uses s = 1, b = 2, u = 2π and A = 1. For B = 1 the common and individual powers are 4 and 0. For B = −1 they are 0 and 4. The lens, distances and individual plane powers have not changed.

**5. Independent checks.** The [exact arithmetic tests](scripts/test-proof-order.py) use five real values for each component of z and e. All 625 comparisons agree in both subtraction orders. Omitting the cross term changes 540 of them. The real unit-mode tests include the threshold t = 2 and a larger error. Five unit phases and five signed amplitudes on each plane give 625 further comparisons. All 320 nonzero differences reverse when B changes sign. The remaining 305 have equal phase or a zero amplitude. [Register tests](scripts/test-export-register.py) reject a change to the two-plane statement or its transitive axioms.

**6. T25 and C10 review.** The [group register](evidence/programme-ii/v1.2.5-groups.csv) and [declaration links](evidence/programme-ii/v1.2.5-links.csv) separate the following obligations.

| Group | Paper 1 v5 | Results | Scope |
|---|---|---:|---|
| T24 | Eqs. (H1)–(H4) | 46 | [Observer prescription, foreground ratios and signed potential split](#the-signed-difference-of-lensing-potentials) under the recorded distance and integrability hypotheses. |
| T25 | Eq. (H5) and thin shell | 15 | [DistributedSky](#remapping-a-distributed-source) establishes equality on support, error bounds and the signed continuous counterexample. |
| T25 | Qualification before Eq. (H5) and Sec. VII | 21 | [CoherentPower](CMBLean/CoherentPower.lean) retains the real cross term and rules out a universal sign at fixed geometry. |

The 36 T25 results meet the [distributed remapping contract](CONTRACTS.md#t25). Together the two groups give 82 results for [C10](README.md#v5-c10). The claim is certified within this scope. C4 retains its original single-distance efficiency and C6 its independent-primary assumptions. C9 remains OPEN. The [figure](figures/claims.svg) uses the existing certified outline for C10 without moving nodes or arrows. Both v5 certificate tables use plain identifiers and linked contract descriptions. The [verification section](README.md#verification-evidence) retains the individual module records.

**7. Verification.** [Run 52506308081](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52506308081) at [02ccf56b](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/02ccf56b74e97c63463489ec3e4a36182eae022c) restored 640 files and verified 729 exports among 2,166 compiled project constants. The proof archive has SHA-256 `c8345b4a606666f735737b6ea0d2f8bc96622a25afc9e2b4368763774a3127a2`. [Proof inputs and build](evidence/coherent-power/verification.json) · [Printed statements](evidence/coherent-power/exported-types.json) · [Transitive axioms](evidence/coherent-power/axioms.json). All 708 earlier statements and axiom sets agree, including all 563 released Programme I results. The follow-up adds the evidence, documentation, figure status and tests with identical Lean inputs and a separate archive digest.

**8. Next calculation.** [ShellCharts](PROOF-ORDER.md#v23--transport-and-change-of-threading) opens the T26 investigation of C9 in Paper 1 v5 App. I, Eq. (I1). First compare affine transport on arbitrary fields. The normalised operator and its consequence for common incoming data have additional hypotheses.

## Remapping a distributed source

**v2.2.5 · T25 · PARTIAL.** Fifteen [DistributedSky](CMBLean/DistributedSky.lean) results establish a sufficient condition for equality in Paper 1 **arXiv v5 (manuscript v1.2.5)** App. H, Eq. (H5), two error bounds and a continuous counterexample to universal equality. [C10](README.md#v5-c10) remains PARTIAL. The sign of a change in power requires a separate calculation.

**1. Source record.** [V5-199 and V5-200](evidence/programme-ii/v1.2.5-claims.csv) cover lines 2229–2240 and 2242–2246. In [comparison records 1249–1251](evidence/programme-ii/coverage.csv), counting the header, separate the exchange of integrals from the replacement of the angular evaluation. The T14 [triangle calculation](CMBLean/LineOfSight.lean#L181) in Programme I, Paper 1 **arXiv v4 (manuscript v1.1.6)**, preserves the integrand. In v5 Eq. (H5) the common remapping changes it. The [original test](#when-the-two-operations-agree) fixes the order of subtraction.

The initial local register check rejected assigning both v5 Eqs. (H1) and (H5) to the T25 example. The [group register](evidence/programme-ii/v1.2.5-groups.csv) assigns Eq. (H1) to T24. The [theorem map](theorem-map.csv) therefore gives Eq. (H5) as the T25 anchor and records the T24 kernel as a supporting input. The validation rule and both manuscript sources are unchanged.

**2. Source support.** At fixed observed direction θ let α(s) denote the shift for distance s and let b denote last scattering. The real source S includes its line-of-sight weight. Lean allows a general measure μ on distances and a normed additive commutative group of angular coordinates. Define Δ as the individually remapped sky minus the sky remapped at b. For integrable evaluations the [difference identity](CMBLean/DistributedSky.lean#L20) gives

> Δ = ∫ [S(s, θ + α(s)) − S(s, θ + α(b))] dμ(s).

At each distance either S(s, ·) vanishes identically or some angular value is nonzero. In the second case impose α(s) = α(b) almost everywhere with respect to μ. The evaluations agree almost everywhere, so integrability of the first gives integrability of the second and [equality of the skies](CMBLean/DistributedSky.lean#L28). A [point mass at b](CMBLean/DistributedSky.lean#L42) gives exactly S(b, θ + α(b)). Shift equality is sufficient. It need not be necessary, since a source can be constant over the sampled angles or errors can cancel between planes.

**3. Stability.** Assume both evaluations are integrable and the absolute local difference is bounded almost everywhere by L(s) times the angular separation. Translation by θ cancels from the norm. For integrable product the triangle inequality and monotonicity give the [integrated estimate](CMBLean/DistributedSky.lean#L49)

> |Δ| ≤ ∫ L(s) ‖α(s) − α(b)‖ dμ(s).

If the mismatch is bounded by δ almost everywhere and L is nonnegative and integrable, the [uniform estimate](CMBLean/DistributedSky.lean#L63) gives |Δ| ≤ δ ∫ L dμ. A thin-shell approximation across a family of measures consequently needs control of the shift variation and of the integrated angular bound. A width alone supplies neither.

**4. Deflection from v5 Eq. (H1).** On one angular coordinate put F(r, θ) = u r² θ²/2 with reference direction zero. For s > 0 the signed integrand reduces to −(u θ²/2) r W(s,r) by the [kernel identity](CMBLean/DistributedSky.lean#L88). The simplified expression extends continuously to zero. This proves [integrability](CMBLean/DistributedSky.lean#L98) without assigning a physical value to the kernel at the observer. Use the T24 [first moment](CMBLean/ForegroundWeights.lean#L161), s²/6, to evaluate the potential. Differentiate this polynomial in θ.

> ψ(s, θ) = −u s² θ²/12, α(s) = −u s² θ/6.

The [potential evaluation](CMBLean/DistributedSky.lean#L108) and [derivative](CMBLean/DistributedSky.lean#L119) derive the shift from the same sign and normalisation as T24. The polynomial shift extends to s = 0 by zero.

**5. Continuous example.** Take S(s, y) = y with Lebesgue measure on (0,b] for b > 0. Both angular evaluations are [integrable](CMBLean/DistributedSky.lean#L131). Integrating the quadratic shift to b gives the [individual sky](CMBLean/DistributedSky.lean#L140). The [common sky](CMBLean/DistributedSky.lean#L153) instead uses the endpoint value throughout the interval.

> Individual sky = bθ − uθb³/18.
>
> Common sky = bθ − uθb³/6.
>
> Δ = uθb³/9.

The [signed gap](CMBLean/DistributedSky.lean#L160) is zero [exactly when](CMBLean/DistributedSky.lean#L166) the field amplitude or the observed coordinate vanishes. The [witness](CMBLean/DistributedSky.lean#L172) b = u = θ = 1 gives Δ = 1/9. This example rules out a universal identity and retains the equality cases. Reversing the order of subtraction reverses the sign.

**6. Independent checks.** The [rational tests](scripts/test-proof-order.py) integrate the simplified radial kernel by Simpson quadrature. A centred difference with angular offsets ±1/2 differentiates a quadratic exactly. A second Simpson calculation integrates the individual evaluations. Four values of b, five amplitudes and five angles give 100 cases, of which 36 have zero discrepancy. For a = b/3, b/2 and 7b/8, 300 normalised shells [a,b] satisfy |Δ| ≤ |uθ|b(b − a)/3. Another 300 checks use weights 2 and −1 at a and b, giving uθ(b² − a²)/3. Two atomic controls test an empty plane and exact cancellation between contributing planes. The [export checks](scripts/test-export-register.py) reject changes to the printed gap or its transitive axioms.

**7. Verification.** [Run 52455770614](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52455770614) at [3d8a558e](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/3d8a558e5382afc383f46d79eebe9b469d30c905) restored 636 files and verified 708 exports among 2,137 compiled project constants. The source archive has SHA-256 `7c5c50253c865132eec7cd6f8df047e98fa6c003d9adba4c92861dbab848919f`. [Build and proof inputs](evidence/distributed-sky/verification.json) · [Printed statements](evidence/distributed-sky/exported-types.json) · [Transitive axioms](evidence/distributed-sky/axioms.json). The 693 earlier statements and axiom sets agree, including all 563 released Programme I results. The follow-up adds the evidence, tests and documentation with identical Lean inputs. Its archive has a separate source digest.

**8. Remaining work.** [CoherentPower](PROOF-ORDER.md#v22--observation-and-distance) must distinguish the cross term from the squared error, with the order of subtraction explicit. The [T25 contract](CONTRACTS.md#t25) requires both signs at fixed geometry. T24 stays CERTIFIED. T25 and C10 are PARTIAL. No claim outline changes at this gate.

## The signed difference of lensing potentials

**v2.2.4 · T24 · CERTIFIED under the stated hypotheses.** Fourteen [PotentialSplit](CMBLean/PotentialSplit.lean) results complete the distance calculation for Paper 1 **arXiv v5 (manuscript v1.2.5)** App. H, Eq. (H4). [C10](README.md#v5-c10) is PARTIAL. The common remapping in v5 Eq. (H5) and its effect on the power require T25.

**1. Source and scope.** [V5-197](evidence/programme-ii/v1.2.5-claims.csv), lines 2211–2223, and [comparison record 1247](evidence/programme-ii/coverage.csv) counting the header, concern a difference at one fixed direction. Use the negative sign in v5 Eq. (H1). The released T14 result for Paper 1 **arXiv v4 (manuscript v1.1.6)** Eqs. (54)–(56) supplies the individual efficiency. Its v5 counterparts are Eqs. (43)–(45). The split is a new implication. The [earlier derivation](#subtraction-at-fixed-angle) records the two observer conventions. Neither manuscript has changed.

**2. Finite cutoff.** Work on the flat scalar Born ray. Let 0 < s ≤ b, and write F(r) for Φ_A − Φ_H evaluated at position rθ and time η₀ − r. Put K(d,r) = 1/r − 1/d. With the same lower cutoff 0 < a ≤ s define ψ(d,a) by integrating −K(d,r)F(r) from a to d. On a closed interval bounded away from zero the weight is continuous. An integrable F on [0,b] thus gives [integrable signed terms](CMBLean/PotentialSplit.lean#L33) on both truncated rays. Split the b integral at s. On [a,s] the [pointwise difference](CMBLean/PotentialSplit.lean#L21) is −(1/s − 1/b)F(r). The interval (s,b] contributes only to the more distant potential.

> ψ(b,a) − ψ(s,a) = −(1/s − 1/b) ∫ₐˢ F(r) dr − ∫ₛᵇ (1/r − 1/b) F(r) dr.

The [integral identity](CMBLean/PotentialSplit.lean#L42) also permits a = 0 when both weighted terms are integrable. The [positive-cutoff theorem](CMBLean/PotentialSplit.lean#L60) requires only integrability of the unweighted profile on [0,b]. No lens at r = 0 is assigned a finite physical kernel.

**3. Observer limit.** The primitive of an integrable profile is continuous on [0,s]. Let a decrease to zero in the preceding difference. Only the lower endpoint in the foreground term moves. The tail is integrable since s > 0. This proves the [limit in v5 Eq. (H4)](CMBLean/PotentialSplit.lean#L75). The geometrical coefficient is independent of r in front of s. The integrated profile still depends on θ.

For F = C the split is −C log(b/s). At finite a the additional term is Ca(1/s − 1/b). The [constant-profile limit](CMBLean/PotentialSplit.lean#L146) exists even though for C ≠ 0 the [absolute H1 integrals diverge](CMBLean/ObserverKernel.lean#L65). Using different cutoffs at b and s would leave an extra C times the logarithm of their ratio. For a cutoff ratio of 2 the residual is C log 2. This explains why the order of subtraction and passage to the limit matters.

**4. Fixed reference ray.** Write D(F) for the right side of v5 Eq. (H4) and G for the profile at one fixed reference angle. At each screen impose the [observer control hypotheses](#the-observer-endpoint-in-the-lensing-potential) for the same field, direction, derivative and reference. The integrable bound and measurability assumptions control both weighted differences. Apply the integral identity at zero to obtain [D(F − G)](CMBLean/PotentialSplit.lean#L155) for the difference of the two reference-subtracted potentials. If F and G separately belong to L¹[0,b], [linearity](CMBLean/PotentialSplit.lean#L94) identifies this with [D(F) − D(G)](CMBLean/PotentialSplit.lean#L168). The offset D(G) is independent of the varied angle. The earlier result on reference independence applies to the angular derivative.

**5. Boundary and sign tests.** At [coincident planes](CMBLean/PotentialSplit.lean#L110) the foreground coefficient vanishes and the tail has zero length. A profile zero on [0,s] leaves the [tail alone](CMBLean/PotentialSplit.lean#L113). A profile zero on [s,b] leaves the [foreground alone](CMBLean/PotentialSplit.lean#L121). The support tests concern the split expression. Its use as a physical potential difference requires the integrability or observer hypotheses above. For F(r) = c(θ)rⁿ with n positive, direct integration of v5 Eq. (H1) gives −c(θ)dⁿ/[n(n+1)] on a single screen. Subtraction gives −c(θ)(bⁿ − sⁿ)/[n(n+1)] and determines the orientation independently.

The [exact checks](scripts/test-proof-order.py) compare direct integrals and separated moments for 44 ordered screen pairs, four powers and three angular amplitude pairs. These 528 profiles include both signs, a vanishing profile and eight coincident screen pairs. The 1,584 common cutoffs use a = s/8, s/2 and s. They test the removed foreground segment and the rational remainder for a constant profile. [Register tests](scripts/test-export-register.py) reject changes to the printed limit or its transitive axioms.

**6. T24 contract review.** Each row has a separate [declaration record](evidence/programme-ii/v1.2.5-links.csv). The counts below are per module.

| Paper 1 v5 | Results | Evidence and restrictions |
|---|---:|---|
| Eqs. (H1)–(H2) | 15 | [ObserverKernel](evidence/observer-kernel/verification.json) controls the endpoint and the angular derivative under domination. A continuous projected force gives the T14 displacement per unit distance. |
| Eq. (H3) and footnote | 17 | [ForegroundWeights](evidence/foreground-weights/verification.json) restricts the quotient to r < s and proves its divergent left limit for s < b. At s = b/2 the peak and area ratios are 3/2 and the first-moment ratio is 2. |
| Eq. (H4) | 14 | [PotentialSplit](evidence/potential-split/verification.json) fixes both signs, the common cutoff, the reference offset and the coincident limit. |

The 46 results meet the [T24 contract](CONTRACTS.md#t24). C10 also needs T25. In the [approved figure](figures/claims.svg) only C10 changes outline, from dashed grey to thin solid blue. C9 remains OPEN, C1–C8 retain their original scope and all node positions and connections are unchanged.

**7. Verification.** [Run 52353399237](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52353399237) at [131226e3](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/131226e36c542ae238999138d5ad711e8b1c5c4b) reported a type mismatch in the integrability proof. Negating the entire weighted function did not expose the pointwise product in the definition of the signed integrand. Function extensionality and the product rule for a negative scalar identify the two terms. A redundant tactic sequence in the constant calculation was simplified. No statement or hypothesis changed.

[Run 52354270086](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52354270086) at [1d432511](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/1d4325116ef4716738333eeb7976e11f59aa513a) restored 632 files and verified 693 exports among 2,111 compiled project constants. The independently assembled proof archive has SHA-256 `8eaff6fc37a493df6501b597848c45082338d97db2af5ea21a9c0f49bc2f20bc`. [Proof inputs and build](evidence/potential-split/verification.json) · [Printed statements](evidence/potential-split/exported-types.json) · [Transitive axioms](evidence/potential-split/axioms.json). The 679 earlier types and axiom sets agree. This includes the 563 released Programme I results. The follow-up uses identical Lean inputs and has its own source digest.

**8. Remaining work.** [DistributedSky](PROOF-ORDER.md#v22--observation-and-distance) must distinguish equality on source support from the continuous counterexample in v5 Eq. (H5), with an error bound for unequal shifts. CoherentPower must retain the cross term. Neither the sign of a potential difference nor a geometrical efficiency ratio determines the sign of a power correction.

## Foreground efficiencies and distance moments

**v2.2.3 · T24 · PARTIAL.** Seventeen [ForegroundWeights](CMBLean/ForegroundWeights.lean) results establish Paper 1 **arXiv v5 (manuscript v1.2.5)** App. H, Eq. (H3) and the comparison in the prose and footnote immediately following it. They distinguish a pointwise efficiency ratio from ratios of two different integrals. The signed potential difference in v5 Eq. (H4) and the common remapping question in v5 Eq. (H5) remain open. No claim changes status at this gate.

**1. Source record.** [V5-195 and V5-196](evidence/programme-ii/v1.2.5-claims.csv) refer to lines 2190–2196 and 2197–2209. The [comparison ledger](evidence/programme-ii/coverage.csv), records 1244–1246 including the header, distinguishes the caption of Fig. 2 in Paper 1 **arXiv v4 (manuscript v1.1.6)**, V4-090, from the explicit v5 ratio, the foreground area comparison and the first moment. The last has no numbered equation of its own. The [theorem map](theorem-map.csv) uses v5 Eq. (H2) for the efficiency and v5 Eq. (H3) for its ratio, and identifies the unnumbered results by line range. Neither intake was amended.

The [T14 result](CMBLean/LineOfSight.lean#L157) gives the efficiency for a single source under the flat scalar Born assumptions. [ObserverKernel](#the-observer-endpoint-in-the-lensing-potential) identifies its angular derivative with the projected force integral under the reference and domination hypotheses. Here the input is the resulting geometrical weight. The proofs compare scalar functions of distance. They require no new assumptions on the spatial potential or the source statistics.

**2. Domain of division.** Let s be the nearer distance, b the last-scattering distance and r the lens distance. Write x = s/b with 0 < s ≤ b. On 0 ≤ r < s, W(s, r) = (s − r)/s is strictly positive. The [quotient theorem](CMBLean/ForegroundWeights.lean#L14) records the sign of the denominator together with the formula

> R(r) = W(b, r)/W(s, r) = s(b − r)/[b(s − r)] = x + (1 − x)/(1 − r/s).

The ratio is [one at the observer](CMBLean/ForegroundWeights.lean#L23). For s < b it [increases strictly](CMBLean/ForegroundWeights.lean#L28). To compare p < q in the foreground, multiply by both positive denominators. Subtracting the crossed numerators leaves sb(b − s)(q − p) > 0. At r = s the [nearer denominator vanishes](CMBLean/ForegroundWeights.lean#L42) and the farther efficiency is positive. No finite multiple of the nearer weight then produces the farther one. When s = b the weights agree and the [ratio is one](CMBLean/ForegroundWeights.lean#L51) throughout the open foreground. Division at s is still excluded. Lean's value for division by zero has no role in either comparison.

**3. Approach to the nearer source.** For s < b, multiplication by s − r gives s(b − r)/b at every lens in the common foreground. The [scaled left limit](CMBLean/ForegroundWeights.lean#L58) is s(b − s)/b = s(1 − x). Equivalently, the coefficient for the dimensionless separation 1 − r/s is 1 − x.

For an arbitrary real threshold m, compare m b(s − r) with s(b − r). At r = s the first expression is zero and the second is strictly positive. Continuity preserves the strict inequality on a neighbourhood of s. Restriction to the left and positivity of the denominator give R(r) > m there. This proves [divergence to positive infinity](CMBLean/ForegroundWeights.lean#L72) and [excludes every finite left limit](CMBLean/ForegroundWeights.lean#L87). The divergence concerns the ratio. Both efficiencies remain bounded.

**4. Which peak?** The [square identity](CMBLean/ForegroundWeights.lean#L91) gives

> r W(s, r) = s/4 − (r − s/2)²/s, for 0 ≤ r ≤ s.

The square vanishes only at s/2. Past the source the extended efficiency is zero, so the [global maximum](CMBLean/ForegroundWeights.lean#L98) on the nonnegative half-line is s/4, attained uniquely at s/2. The [peak comparison](CMBLean/ForegroundWeights.lean#L116) evaluates both curves at this same lens distance. The common factor r is then positive and cancels. Dividing W(b, s/2) = 1 − x/2 by W(s, s/2) = 1/2 gives 2 − x. Comparing the separate maxima of the two curves would sample different lenses.

**5. Integral comparisons.** Both the [area](CMBLean/ForegroundWeights.lean#L129) and the [first moment](CMBLean/ForegroundWeights.lean#L143) below stop at s. For a screen at any distance d ≥ s the two integrands are 1 − r/d and r − r²/d. Interval integration gives s − s²/(2d) and s²/2 − s³/(3d). At d = s, the [two denominators](CMBLean/ForegroundWeights.lean#L161) reduce to s/2 and s²/6, both positive.

| Quantity on the common foreground | Nearer screen | Last scattering | Far divided by near |
|---|---:|---:|---:|
| Efficiency at the nearer weighted peak | 1/2 | 1 − x/2 | 2 − x |
| Integrated efficiency | s/2 | s(1 − x/2) | 2 − x |
| First distance moment | s²/6 | s²(1/2 − x/3) | 3 − 2x |

Thus the [ratio of areas](CMBLean/ForegroundWeights.lean#L172) in the Fig. 2 inset equals the ratio at the nearer peak. The [ratio of first moments](CMBLean/ForegroundWeights.lean#L179) exceeds it by 1 − x for distinct screens. At [s = b/2](CMBLean/ForegroundWeights.lean#L187), the two results are 3/2 and 2. At equal distances both are one. Extending the farther integral to b would give b/s and (b/s)² respectively. At half distance those would be 2 and 4. This is why a numerical check of the value 2 alone would be ambiguous.

**6. Independent checks.** [Exact rational tests](scripts/test-proof-order.py) take b equal to 1/7, 1, 5/2 and 31. For each scale the ratios x are 1/100, 1/5, 1/2, 4/5, 999/1000 and 1. These include the four values in Fig. 2 and two additional cases. At 32 foreground lenses per pair the direct quotient is checked against Eq. (H3). All 768 comparisons pass. The 24 attempted divisions at the nearer source are rejected. The weighted peak is checked on the closed grid and at a point beyond the source.

Simpson integration is exact here because the integrands are at most quadratic. It independently recovers the two nearer normalisations, the area ratio and first-moment ratio. All 20 distinct pairs detect the erroneous replacement of the upper limit s by b. For each of those pairs take δ = s/2ʲ with j from 1 through 16. The exact identity δ R(s − δ) − s(1 − x) = xδ gives 320 tests of the pole coefficient. The four coincident pairs use the constant ratio instead. [Register checks](scripts/test-export-register.py) additionally reject a change of the printed left-limit statement and a change of its transitive axioms.

**7. Verification.** [Run 52299466437](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52299466437) at [6b881f05](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/6b881f05b38108f4bd6cf73f8f4916e348b7f665) failed on two rewrites and a remaining commutativity identity. In the strict comparison and first moment, the target still contained an unapplied function expression at the rewrite step. The correction displays the evaluated expressions explicitly, then uses the same identities. The half-distance substitution closes by commutativity after clearing denominators. Four redundant tactic sequences were simplified. No theorem statement or hypothesis changed.

[Run 52300280677](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52300280677) at [80a59997](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/80a5999758fc682864cee06f44e113a8544c85ed) restored 628 files and verified 679 exports among 2,092 compiled project constants. The independently assembled source archive has SHA-256 `6e17d006c0766e6e1dd0eaf79292262a223cd2a2e71554bdd2bfa01144914a75`. [Proof inputs and build](evidence/foreground-weights/verification.json) · [Printed statements](evidence/foreground-weights/exported-types.json) · [Transitive axioms](evidence/foreground-weights/axioms.json). All 662 earlier printed statements and axiom sets agree. The follow-up checks the same Lean inputs with the added evidence, tests and documentation. Its archive has its own source digest. The 563 Programme I results, their 26 claim links and the approved figure remain unchanged.

**8. Next calculation.** [PotentialSplit](PROOF-ORDER.md#v22--observation-and-distance) must control both potentials with one reference, then split the difference at the nearer distance. To avoid a sign ambiguity the proof order now states the orientation explicitly. The left side of v5 Eq. (H4) is the more distant potential minus the nearer one. The minus sign in v5 Eq. (H1) reverses the order of the corresponding unsigned integrals. The foreground ratios by themselves determine neither a power ratio nor the sign of a correction. T24 remains PARTIAL with 32 results. T25 and the primary claims C9 and C10 remain OPEN.

## The observer endpoint in the lensing potential

**v2.2.2 · T24 · PARTIAL.** Fifteen [ObserverKernel](CMBLean/ObserverKernel.lean) results address the single-source calculation in Paper 1 **arXiv v5 (manuscript v1.2.5)** App. H, Eqs. (H1)–(H2). They establish an observer prescription for the angular potential and identify its derivative with the projected displacement per unit source distance. The comparison between two source distances remains open. C10 is therefore OPEN.

**1. Sources and earlier evidence.** [V5-193 and V5-194](evidence/programme-ii/v1.2.5-claims.csv) cover lines 2165–2189. The [comparison ledger](evidence/programme-ii/coverage.csv), rows 1236–1243, separates the T14 identity from the lower-endpoint and support questions. The original single-source result belongs to Paper 1 **arXiv v4 (manuscript v1.1.6)** Eqs. (54)–(56) and (87). Its v5 counterparts include Eqs. (43)–(45) and (75). The new App. H numbering is exclusive to v5. The [edition comparison](#source-distance-and-remapping-across-editions) and both frozen readings remain in place.

Work in the flat scalar Born approximation. The physical spatial gradient of the difference of potentials uses the connection, normalisation and curvature identification on the [T11–T13 domain](CONTRACTS.md#t11--conformal-spatial-connection). In particular, [the scalar reduction](CMBLean/LineOfSight.lean#L139) uses the injectivity hypothesis on the potential space. The new module takes that spatial field as input. It uses the [T14 angular weight](CMBLean/LineOfSight.lean#L169) and [displacement formula](CMBLean/LineOfSight.lean#L157) directly. It makes no new assertion about metric modes or curvature inversion.

**2. Two different endpoint questions.** Use source distance s > 0, lens distance r ≥ 0 and a fixed observer. The [foreground value](CMBLean/ObserverKernel.lean#L19) of the efficiency is (s − r)/s = 1 − r/s for r ≤ s. The [endpoint theorem](CMBLean/ObserverKernel.lean#L28) fixes W at one for r = 0 and zero for r ≥ s. The [unit bound](CMBLean/ObserverKernel.lean#L45) holds on the whole physical half-line. The [positivity criterion](CMBLean/ObserverKernel.lean#L34) permits division only for r < s. Lean division is total, so a quotient written down at a zero denominator would give no physical endpoint ratio.

On 0 < r ≤ s the potential kernel K is 1/r − 1/s. The [product identity](CMBLean/ObserverKernel.lean#L54) is rK = W. The value one for W at the observer is specified independently. No value of K at r = 0 is used. The indicator in T14's [integral exchange](CMBLean/LineOfSight.lean#L181) selects 0 < r ≤ s. Its weight and the extended W agree on that interval and vanish past s. On the physical half-line they can therefore differ only at the singleton zero, of zero length. The present integral uses (0,s] and the pointwise endpoint theorem records the missing value. Interchanging integrals over the source triangle still requires T14's joint integrability condition.

**3. Why subtract a reference?** For a nonzero constant C and a common lower cutoff ε, direct integration gives

> −C ∫ from ε to s of K(r) dr = −C [log(s/ε) − 1 + ε/s].

The magnitude diverges as ε decreases to zero, even though there is no angular variation. In Lean the [non-integrability proof](CMBLean/ObserverKernel.lean#L65) removes the nonzero multiplier and restores the constant 1/s. Integrability would then imply that 1/r is interval integrable through zero. This contradicts the inverse-function criterion. In particular the formal value of a Bochner integral of a non-integrable function cannot serve as a prescription.

Let U(r,y) denote the spatial potential difference at conformal time η₀ − r. Fix one reference direction a. For angular coordinate x define

> G(x,r) = −K(r) [U(r,rx) − U(r,ra)].

The integral of G is [zero at the reference](CMBLean/ObserverKernel.lean#L87) and [unchanged by any common offset](CMBLean/ObserverKernel.lean#L91) depending only on r. Both cancellations are pointwise. The difference is formed before integration. No difference of divergent integrals occurs. An unsubtracted absolute potential would require its own convergence hypothesis.

**4. Spatial derivative, angular derivative and domination.** Take a real normed angular chart and an open ball of positive radius about x containing a. For each 0 < r ≤ s and each y in this ball suppose that U(r,·) is differentiable at ry with spatial differential D(r,y). Take an integrable M on (0,s] bounding its operator norm everywhere in the ball. Require measurability of the weighted difference on every such ray and strong measurability up to null sets of the weighted differential at the centre. These are the data of ObserverControl.

The map y ↦ ry has derivative r times the identity. The reference is held fixed. Composing the derivatives and using the positive-distance cancellation gives the [pointwise differential](CMBLean/ObserverKernel.lean#L96)

> DₓG(y,r) = −W(r) D(r,y).

Its norm is bounded by M(r), since W lies between zero and one. The mean value inequality on the convex ball gives the [two-direction bound](CMBLean/ObserverKernel.lean#L130)

> |G(y,r) − G(z,r)| ≤ M(r) ‖y − z‖.

Setting z = a gives [absolute integrability](CMBLean/ObserverKernel.lean#L147) throughout the neighbourhood. Setting z = x supplies a common bound on variations. The [dominated differentiation theorem](CMBLean/ObserverKernel.lean#L156) proves integrability of the differential and identifies the Fréchet derivative of the full integral, including the lower limit. This is stronger than differentiating at each positive r alone. No limiting procedure assigns a finite absolute value to a divergent raw potential.

**5. Deflection and normalisation.** Two admissible references with the same spatial differential give the [same angular derivative](CMBLean/ObserverKernel.lean#L168). The [directional evaluation](CMBLean/ObserverKernel.lean#L174) on v is the negative integral of W(r) D(r,x)[v]. When the projected force is continuous on the closed segment, [the displacement theorem](CMBLean/ObserverKernel.lean#L186) equates this quantity to the integral of the accumulated projected deflection divided by s. The sign and the distance factor match T14. Continuity is needed here for that particular reuse. The preceding differentiation result stands under the stated domination assumptions. The Lean statement is a differential on directions. In a Euclidean screen the gradient is its usual vector representative.

**6. Failure controls and independent calculations.** [The tests](scripts/test-proof-order.py) use source distances 1/3, 1, 5/2 and 7. They check 84 efficiency values against the triangular weight, including its different observer value, and reject 20 divisions at or beyond the source. At 24 successive cutoffs ε = s/2ʲ per source the unit-offset integral in magnitude grows by log 2 − 2⁻ʲ. The reference difference vanishes identically. The 96 cutoff checks also illustrate a second failure. For U(r,y) = r sin(y/r²) and reference zero the weighted value is bounded by one. Its formal derivative at direction zero is −K(r), which is not integrable. Convergence of the potential alone does not justify moving the angular derivative inside the integral.

For U(r,y) = rᵖ yᵏ take p from zero to three, k from one to four and n = p + k. The subtracted integral equals

> −(xᵏ − aᵏ) [sⁿ/n − sⁿ/(n + 1)].

A fourth-order centred difference is exact for these polynomials. Independently, integrating the transverse force twice gives −k xᵏ⁻¹ sⁿ⁺¹/[n(n + 1)]. Divide by s to compare with the angular derivative. Four distances, sixteen profiles, three references and three directions give 576 exact rational comparisons. Separate [register tests](scripts/test-export-register.py) reject changes to the printed derivative statement or its transitive axioms.

**7. Verification.** [Run 52227669650](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52227669650) at [52d0b360](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/52d0b360c6c5528c40142ba849ea5a1261e7f28f) left a disjunction after clearing the kernel denominators and failed to rewrite a scalar multiple of a continuous linear map. The correction normalises the ring identity and applies the scalar norm inequality directly. The hypotheses and conclusions are unchanged.

[Run 52249684620](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52249684620) at [373372c2](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/373372c21f37bcd4dd938d683eea1abdc50d10d3) restored 624 files and checked 662 exports among 2,075 compiled project constants. The independent source archive has SHA-256 `d17f7580adfecad3bcaf5097cbfc7976fb7c9b60b0e52688845709a035914e10`. [Build and proof inputs](evidence/observer-kernel/verification.json) · [Printed statements](evidence/observer-kernel/exported-types.json) · [Transitive axioms](evidence/observer-kernel/axioms.json). All 647 previous printed statements and axiom sets agree. The follow-up adds tests, evidence and documentation with the same Lean inputs. Its source archive has a separate digest. Programme I retains all 563 results, the original claim and group identities and their 26 links.

**8. Remaining obligations.** T24 is PARTIAL. [ForegroundWeights](PROOF-ORDER.md#v22--observation-and-distance) must compare the two positive weights, their peak and foreground moments in v5 Eq. (H3) and its footnote. PotentialSplit must then prove the signed difference in v5 Eq. (H4) with a common subtraction. T25 concerns the separate remapping question in v5 Eq. (H5). No sign or size for an angular power bias follows from this single-source proof. C9 and C10 remain OPEN and the approved figure is unchanged.

## Bounds on the observation map

**v2.2.1 · T23 · CERTIFIED under the response hypotheses.** The [nine background results](#time-and-energy-at-observation) and fourteen [observation results](CMBLean/ObservationBounds.lean) complete the [T23 contract](CONTRACTS.md#t23) for C5. At fixed shifts the part of the first variation outside the two transverse pairs is bounded independently of angular rank. The proof specifies separately what is required of the spectrum and of its third energy moment. The original certification of C5 remains that of T20.

**1. Editions and ledger.** Paper 1 **arXiv v5 (manuscript v1.2.5)** App. G, lines 2113–2163 and Tab. IV, supplies the [map and qualifications V5-187–192](evidence/programme-ii/v1.2.5-claims.csv). The relevant comparisons with Paper 1 **arXiv v4 (manuscript v1.1.6)** are in the [intake ledger](evidence/programme-ii/coverage.csv), rows 77–83, 475, 628, 666, 1210, 1220 and 1226. The v4 [nine-coordinate theorem](CMBLean/SkyObservation.lean) and its derivative bounds are reused. The extension covers the time-dependent background, the physical responses required in each coordinate and the qualifications on changing observers. The two readings and their comparison remain historical records.

**2. Which derivative is being bounded?** Hold the physical emitter and receiver fixed in comparing descriptions. Use one observation chart at x and a fixed signed first variation v. Write the observed field locally as the sum of B evaluated along the time and energy path, s times the first-order field F along the map path and s² times the intrinsic second-order emission and collision terms. Here s is a perturbation parameter. [TimeEnergy](CMBLean/TimeEnergy.lean#L174) gives the quadratic coefficient after subtracting the constant and linear terms. It contains the background coefficient Q, the derivative D F(x)[v] and the two explicit sources. Q includes the mixed time and energy derivative. A second shift of the arguments of the first-order field would first contribute at cubic order.

Let dᵢ be the derivative with respect to coordinate i. T20 resolves the derivative into nine signed terms. There are three positions, two intrinsic angles on the unit sphere, one fractional energy and three receiver velocities. Define U as the sum v₀d₀ + v₁d₁ + v₆d₆ + v₇d₇. Subtracting the explicit sources, Q and U from the quadratic coefficient gives the [signed remainder](CMBLean/ObservationBounds.lean#L197)

> D F(x)[v] − U = v₂d₂ + v₃d₃ + v₄d₄ + v₅d₅ + v₈d₈.

The order of limits matters. First extract this coefficient at each rank. Then compare the resulting sequence in rank. The proof needs no exchange of the two limits.

**3. Six rows of v5 Tab. IV.** Use T20 numbering from zero. Each derivative refers to the same field in the same units. The chart differential exists at the point in question.

| Coordinates | Physical variation | Estimate or role |
|---|---|---|
| 0, 1 | Transverse emission position | Differentiate the spatial pattern on the source plane. Retain both in U. |
| 2 | Radial emission position | Bound the radial derivative by R, including delay and surface displacement in the signed shift. |
| 3, 4 | Intrinsic emission direction | At fixed position use the baryon-frame low modes on each angular axis. Each derivative is bounded by 3M. |
| 5 | Fractional energy | Use the spectral response at the selected energy or the derivative of the energy integral. Denote its bound by S. |
| 6, 7 | Transverse receiver velocity | Aberration differentiates the received angular pattern. Retain both terms in U. |
| 8 | Longitudinal receiver velocity | The signed modulation kτ is bounded in magnitude by KA under the separate factor bounds K and A. |

The assumed intrinsic profile in each direction is locally a + b sin t + c cos t + d sin(2t) + e cos(2t). At zero the derivative is b + 2d. Bounding the magnitudes of b and d by M gives 3M. This is the quantitative tight-coupling input for V5-190. It does not follow from a bound on the observed amplitude. A spectrum at fixed energy and a brightness integrated over energy need this input in their respective units. No extra factor of angular rank multiplies the longitudinal modulation under its stated factorisation.

**4. Radial and angular controls.** For A(t) sin(φ + kt) the [radial derivative](CMBLean/ObservationBounds.lean#L76) at zero is A′(0) sin φ + A(0) k cos φ. Its magnitude is at most |A′(0)| + |A(0)| |k|. These are separate inputs. For sin(ℓt) the amplitude is at most one while the slope at zero is ℓ. Even for transverse and radial wave numbers (m²,m) the [ratio tends to zero](CMBLean/ObservationBounds.lean#L101) while the radial slope exceeds any fixed bound. This tests the qualifications in v5 Sec. V G and App. G, V5-112 and V5-189.

For V5-108 an emission field sin(ℓx/r) at distance r > 0 has zero intrinsic angular derivative at fixed x. On x = rθ its derivative at θ = 0 is ℓ. The transported derivative therefore survives a local angular cancellation. This calculation distinguishes the two operands. It supplies no lower bound on U, whose two pairs can also cancel each other.

**5. Energy before integration.** In v5 Tab. IV the local curve in coordinate 5 evaluates the first-order spectrum at E(1 + t). Differentiating at zero gives [E times the spectral slope](CMBLean/ObservationBounds.lean#L21). At fixed E > 0, the [spectral result](CMBLean/ObservationBounds.lean#L158) assumes E |f′ℓ(E)| ≤ S uniformly beyond the chosen rank. Neither the background calculation nor a bounded brightness provides this hypothesis. The [sine test](CMBLean/ObservationBounds.lean#L91) sin(ℓ(E − 1)) has slope ℓ at E = 1. Multiplication by the square of max(0, 1 − 4(E − 1)²) preserves that slope and gives a common compact support with a uniformly bounded absolute third moment.

For the brightness J = ∫ E³ f(E) dE over positive energies, [T00](CMBLean/BrightnessLiouville.lean) controls the chart derivative at a fixed measure. Require a common chart ball, local measurability, an integrable Lipschitz majorant for the weighted chart functions, a measurable weighted derivative and an integrable moment at x. For every positive energy identify the chart derivative and the spectral dilation locally. Evaluating the integrated linear map on axis 5 now gives ∫ E⁴ f′(E) dE. The [finite-band identity](CMBLean/ObservationBounds.lean#L34) with the two weighted integrals defined is

> ∫ₐᵇ E⁴ f′(E) dE = b⁴ f(b) − a⁴ f(a) − 4 ∫ₐᵇ E³ f(E) dE.

For a constant unit spectrum on [0,1] the left side vanishes. The boundary contributes one and the integral term contributes minus one. Dropping either endpoint without checking its value can change the result. For the full range require integrability of E⁴ f′ and the two limits of E⁴ f to vanish at zero from above and at infinity. The [integrated response](CMBLean/ObservationBounds.lean#L45) is then −4J, consistent with the integration by parts in v5 Eq. (20). A uniform bound P on |J| gives [S = 4P](CMBLean/ObservationBounds.lean#L173) for the integrated map. Domination for differentiation is required at each rank. The final estimates must be uniform in rank.

**6. Bound and rank limit.** Combining the [five estimates](CMBLean/ObservationBounds.lean#L132) with the triangle inequality gives a [common bound](CMBLean/ObservationBounds.lean#L147) at all ranks ℓ ≥ ℓ₀,

> |D Fℓ(x)[v] − Uℓ| ≤ R |v₂| + 3M (|v₃| + |v₄|) + S |v₅| + KA |v₈|.

All five constants and the shift are fixed as ℓ increases. Dividing by ℓ gives [limit zero](CMBLean/ObservationBounds.lean#L217). Rank-dependent shifts would need separate control. The same limit holds on adding the two explicit velocity products in [T22](CMBLean/CollisionRanks.lean) when the two rate-weighted contractions have uniform bounds independently of this estimate. The first component of the T22 comparison supplies this limit for every channel. No rotation contribution is inferred from the channel argument.

In v5 Sec. V, V5-080, a gradient in a moving-lens or Rees–Sciama source acts on the potential. The Ostriker–Vishniac contribution belongs to scattering. These terms do not add coordinates to the first variation of the primary sky. Their transfer, time integration and transformation as a combined source require separate inputs. The T22 limit covers only the two displayed products.

**7. Physical receiver and changes of threading.** T10 identifies directional brightness on a common selected unit ray at the same physical receiver, using agreement along that ray and integrable moments. Apply this identification throughout a punctured neighbourhood of the expansion parameter. With common constant and linear coefficients, uniqueness of the limit gives [equal total quadratic coefficients](CMBLean/ObservationBounds.lean#L232). This result concerns the measured brightness. Applying it to a particular map decomposition requires identifying each expansion with that observable.

Write the common coefficient as P + D F(x)[v] = Q + D G(y)[w], where P and Q here collect all other contributions in the respective descriptions. If the two residuals have bounds C and D, subtraction gives the [signed comparison](CMBLean/ObservationBounds.lean#L250)

> |(U of F − U of G) − (Q − P)| ≤ C + D.

In particular a change of the other sources can offset a change of the transverse pairs. Dropping Q − P before the comparison would assume a further invariance. This does not derive the boost laws for individual sources or identify observers in relative motion as the same physical receiver.

**8. Independent checks.** [Observation tests](scripts/test-proof-order.py) use ranks 4, 8, 32, 128 and 512. At each rank the nine signed derivatives are (ℓ, −2ℓ, −3, 6, −6, 6, ℓ, −ℓ, −6). Direct contraction over all 512 sign choices and the nine unit axes gives 2,605 comparisons, including 185 equalities with positive bound. Reverse the residual and add ℓ to the screen sum in the other description. Reversing the compensating source change violates the inequality in 1,465 cases. The tests also include cancellations, three positive distances, a growing radial wave number with falling direction cosine and centred differences of the tapered spectrum at unit energy.

For powers zero through eight, integrate each monomial on [0,1], [1/2,2] and the reversed interval from 3 to 1. All 27 cases have nonzero boundary difference. For the full positive range multiply each monomial by (1 − E)² up to E = 1 and extend by zero above one. Integrating each polynomial derivative directly gives minus four times its positive third moment in all nine cases. [Register tests](scripts/test-export-register.py) include changes to the printed type and transitive axioms of the dominated derivative theorem. The follow-up build exercises all 34 rejected mutations.

**9. Build history.** [Run 52212085437](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52212085437) at [50d9ec66](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/50d9ec6637f8218c97773980ce043970093f687f) left the square identity after clearing denominators and parsed a closing absolute-value bar with the following multiplication symbol. The latter also prevented the budget from matching T20. The correction supplies the square identity and separates the tokens. The hypotheses and conclusions are unchanged.

[Run 52212725613](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52212725613) at [3f044ea2](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/3f044ea2a22c3fc16a8ada14545fa1c429a8cc0c) restored 620 tracked files and checked 647 exports among 2,029 compiled project constants. The source archive has SHA-256 `868abc59d027692cc0be9f45279747f7ee216b78791319aeb0e812b1173f3007`. [Build and proof inputs](evidence/observation-bounds/verification.json) · [Printed statements](evidence/observation-bounds/exported-types.json) · [Transitive axioms](evidence/observation-bounds/axioms.json). The 633 earlier printed types and axiom sets agree. The evidence follow-up retains the same Lean inputs. Its archive includes the new records, so its source digest belongs to that checkout.

**10. Contract review.** The first module verifies the background variation, its mixed term and the reduction to the static case. The second verifies the five-component estimate for either specified target and tests the need for the assumptions. Together these meet the [agreed obligation](PROOF-ORDER.md#v22--observation-and-distance). T23 contains 23 results. T21, T22 and T23 together contain 84. Programme I retains all 563 exports, its 26 claim links and the released scope of C1–C8. The figure records primary claims and is unchanged. C9 and C10 remain OPEN.

This review gives no numerical lensing–delay cross spectrum, general spectral regularity theorem, scalar or tensor curl classification, or integrated redshift estimate. Further conclusions about propagation and frame changes remain subject to their own contracts. Next is [T24](CONTRACTS.md#t24), beginning with the observer prescription in v5 App. H, Eqs. (H1)–(H2).

## Time and energy at observation

**v2.2.0 · T23 · PARTIAL.** Nine [TimeEnergy](CMBLean/TimeEnergy.lean) results address C5 under the [T23 contract](CONTRACTS.md#t23). The local background calculation for Paper 1 **arXiv v5 (manuscript v1.2.5)** App. G is complete. The uniform estimates for the five components outside the two transverse pairs in v5 Tab. IV remain open. The Programme I statement of C5 and the hypotheses of T20 are unchanged.

**1. Edition and scope.** In Paper 1 **arXiv v4 (manuscript v1.1.6)** App. G, Tab. IV, the background row describes energy dependence at fixed time [V4-163](evidence/programme-ii/v1.1.6-claims.csv). [T20](CMBLean/SkyObservation.lean#L64) implements this restriction by factoring through slot five in a zero-based chart. The v5 paragraph at lines 2148–2156 [V5-191](evidence/programme-ii/v1.2.5-claims.csv) allows the background distribution to vary with emission time as well as energy. The background temperature anisotropy vanishes. The spectral distribution need not be constant. The six rows of v5 Tab. IV [V5-188](evidence/programme-ii/v1.2.5-claims.csv) concern the first-order anisotropy. The [comparison ledger](evidence/programme-ii/coverage.csv) records these two obligations separately at rows 1226 and 1220.

Hold the physical emitter and receiver fixed when comparing threadings. The parameter s describes a perturbation of the emission and observation map. A change of emission time relative to the background can accompany a radial displacement. The pair of arguments of the background adds no slots to the map count. Assume the two-variable factorisation B(t,E) appropriate to a homogeneous, isotropic background. Angular isotropy alone would allow spatial inhomogeneity.

**2. First variation.** Put x = (t,E) and v = (a,b), where a and b are signed derivatives of the two arguments at s = 0. For differentiable paths through x the chain rule gives

> L(v) = a (∂B/∂t) + b (∂B/∂E).

The [variation](CMBLean/TimeEnergy.lean#L40) resolves the Fréchet derivative on the two coordinate axes. Holding both arguments fixed makes the background constant in any chart of transverse position or direction, with [zero differential](CMBLean/TimeEnergy.lean#L66) even without differentiability of B. A change in the energy label during an angular displacement is a separate chain-rule term.

At positive E write the energy path as E(1 + sβ). Then b = Eβ and [the energy response](CMBLean/TimeEnergy.lean#L49) is β times E (∂B/∂E). The identity is algebraic at E = 0, where β cannot be interpreted as a fractional shift. The same chain rule for the incident spectrum explains the factor E in the fourth row of v5 Tab. IV before integration. No uniform bound on that row follows from the background calculation.

**3. Quadratic coefficient.** Let γ be the path of the arguments, u its velocity near zero, x = γ(0), v = u(0) and w = u′(0)/2. The convention for the second shift is γ(s) = x + sv + s²w + o(s²). Use differentiability of B in a neighbourhood of x, differentiability of its derivative at x and differentiability of u at zero. The planned twice differentiable data on a compact neighbourhood suffice. The local proof uses no global bound on the Hessian.

For h(s) = B(γ(s)) the derivative is D B(γ(s)) applied to u(s). Differentiating this evaluation at zero gives H(v,v) + 2L(w), with H the second Fréchet derivative at x. To extract the coefficient subtract h(0) + s L(v) and divide by s². On a punctured neighbourhood the denominator derivative 2s is nonzero. The quotient of the derivatives is the difference quotient of h′ divided by two. The two-sided limit and symmetry of H give the [Taylor coefficient](CMBLean/TimeEnergy.lean#L142)

> Q = L(w) + a² H(t,t)/2 + ab H(t,E) + b² H(E,E)/2.

Here the arguments of H denote the unit coordinate vectors. Symmetry combines the two cross terms and removes the factor one half from the mixed term. The proof requires differentiability of the derivative at x. Existence of two separate partial derivatives alone would not justify this step.

**4. Recovery and failure tests.** A [zero time partial](CMBLean/TimeEnergy.lean#L72) removes the time term at first order. At second order a stationary time partial at one point is insufficient. For B(t,E) = t(2E − 3) at E = 3/2 the time partial vanishes but the mixed derivative is two. When B is independent of time throughout the chart, [time_energy_static](CMBLean/TimeEnergy.lean#L78) compares the two derivatives along the same path using T20 and recovers its energy-only coefficient for every time velocity. In the [product example](CMBLean/TimeEnergy.lean#L164) B = tE, an affine shift leaves exactly s²ab after subtraction of the constant and linear terms. The pure second partials and w vanish. Omitting the mixed term fails whenever both shifts are nonzero.

**5. Separation of the observation map.** Let F be the first-order field on T20's nine coordinates and η the corresponding path with velocity z at zero. Let S and C be the separate second-order emission and collision coefficients. The [combined limit](CMBLean/TimeEnergy.lean#L174) expands the observable

> B(γ(s)) + s F(η(s)) + s²(S + C).

After subtracting the constant, the linear coefficient L(v) + F(η(0)) times s, and s²(S + C), division by s² gives the limit Q + D F(η(0)) z. This uses the [retained-map theorem](CMBLean/SkyObservation.lean#L48). The second map shift acts on the background through L(w). A second shift of η does not enter this limit. Only the first derivative of η is required. No claim of a uniform cubic error for a merely differentiable F is made. The independent collision terms in [T22](#high-rank-thomson-scattering) retain their own hypotheses.

**6. Physical receiver and energy integration.** The [receiver variation](CMBLean/TimeEnergy.lean#L195) concerns the third energy moment J, separately from the spectral Taylor calculation. For each parameter value assume a common physical receiver, a common direction of unit norm, common selected rays at positive energies, the same comparison data required by T10 and integrability of the third moments. [T10](CMBLean/FixedEndpoint.lean#L156) identifies J between the two descriptions at that receiver. For a positive energy ratio D with D E(U + A) = E(u + e) along the same ray, [T07](CMBLean/BrightnessBoost.lean#L36) gives the relabelled moment D⁴J. Differentiation at zero yields

> 4D³ D′ J + D⁴ J′.

The formula assumes D and J differentiable there. It makes no exchange of derivative and energy integral. A positive bolometric reference would be needed for a subsequent temperature conversion. This calculation stops at brightness. The comparison uses T10 before applying the change of energy label. No new endpoint invariance is assumed for unrelated rays.

**7. Independent tests.** The [exact rational checks](scripts/test-proof-order.py) extract coefficients by central interpolation at 0, ±1/64 and ±2/64. The linear stencil is exact for the quartic background along a quadratic path. The quadratic stencil also cancels odd powers through degree five in the perturbed anisotropy. At t = 2 and E = 3/2 use the five backgrounds 1, 2 + 3E + 4E², tE, 1 − 3t + 2tE and 2 + t − E + 3t² − 2tE + 5E². The time velocities are −1, 0, 1 and the fractional energy velocities are −1/3, 0, 2/5. The second time shifts are −1, 0, 2 and second absolute energy shifts −2, 0, 1.

All 405 paths give the predicted first and second coefficients. All 108 cases with nonzero mixed contribution reject its omission. The two time-independent backgrounds supply 162 energy-only checks. For each path vary the second shift of the nine-slot map by a factor −2, 0 or 3. In one-based indexing set the ith coordinate to i × s + k(10 − i)s², and take the first-order field to be three plus the alternating sum of i times the ith coordinate, starting with a minus sign, plus the product of the first and last coordinates. With S = 3/7 and C = −1/4, all 1,215 separated coefficients give Q − 45.

For a further moment test take the spectrum (1 + 2s + 3s²)(1 + E) on 0 < E < 1 and zero elsewhere, with D = 1 + ks for integers k from −8 to 8. Integrate the relabelled spectrum up to the moving endpoint D. The two primitive terms give D⁴/4 and D⁵/(5D). All 85 moments agree with D⁴J, and all 17 slopes give (2 + 4k) times 9/20. This moving cutoff illustrates why the integrated moment and a pointwise spectral derivative require separate treatment. The register rejects 32 mutations including changes to the Taylor theorem type and its transitive axiom set.

**8. Build and preservation.** [Run 52137703160](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52137703160) stopped at an unresolved algebraic goal in the private two-sided Taylor limit. Clearing denominators left a disjunction whose first alternative was true. Writing division as multiplication by the inverse makes the equality a direct ring identity. Two redundant tactic sequences were also simplified. The nine public statements and hypotheses are unchanged. [Run 52138406170](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52138406170) at [adaf597d](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/adaf597d682ecd6f03f6bb67816d9561e2378057) restored 616 files and checked 633 exports among 1,996 compiled project constants. The independently assembled archive matched SHA-256 `7d315122f1b4433f397a56979cb83e196878c8649e30f1c7e1188101bea3360b`. The [build record](evidence/time-energy/verification.json) identifies the source, proof inputs and compiled references. [Statements](evidence/time-energy/exported-types.json) · [Axioms](evidence/time-energy/axioms.json). All 624 earlier statements and transitive axiom sets agree. The evidence and documentation follow-up has identical Lean inputs. The 563 Programme I results, fixed claim and group identifiers, 26 original links and approved figure are unchanged.

**9. Remaining work.** [ObservationBounds](PROOF-ORDER.md#v22--observation-and-distance) must apply the nine-slot decomposition at fixed physical endpoints with uniform radial, spectral, longitudinal and baryon-frame tight-coupling hypotheses. Check the radial sine of frequency ℓ whose amplitude is bounded while its derivative at the origin grows as ℓ. For V5-188 distinguish a uniform spectral bound from an integrated one. An oscillatory spectrum tests the former. Any passage through the energy integral needs domination and a check of the boundary term, including an example with nonzero endpoint contribution. The two transverse pairs are candidate enhanced terms. T23 remains PARTIAL and C5 retains its original scope. C9 and C10 remain OPEN.

## High-rank Thomson scattering

**v2.1.6 · T22 · CERTIFIED under the stated hypotheses.** Nine [CollisionRanks](CMBLean/CollisionRanks.lean) results complete the [T22 contract](CONTRACTS.md#t22) for C1. [V5-041 and V5-077](evidence/programme-ii/v1.2.5-claims.csv) concern the intensity loss and velocity terms in Paper 1 **arXiv v5 (manuscript v1.2.5)** Eq. (16) and the explicit temperature products in Eq. (40). The comparison is local to a scattering event. The proof uses T21 and the original angular and hierarchy tests without extending their scope.

**1. Edition and sign checks.** In Paper 1 **arXiv v4 (manuscript v1.1.6)** Eq. (38) the two barred gains are unspecified [V4-065](evidence/programme-ii/v1.1.6-claims.csv). The rest-frame kernel and the common first variation in [ThomsonGain](#thomson-gain-and-loss) give velocity coefficient 1 and quadrupole gain 1/10 in v5 Eq. (38). The latter leaves damping 9/10. In v4 Eq. (40) the upper coefficient is the limiting 1/2 [V4-068](evidence/programme-ii/v1.1.6-claims.csv). In v5 Eq. (40) it depends on rank. No equation or proof in the v4 release changes.

Use a forward parameter with positive scattering rate r = σ n at physical density n. Per unit accumulated optical depth the collision source is gain minus loss. An optical depth measured back from the receiver has derivative −r along this forward parameter. Reversing that convention without reversing the derivative reverses the source. The negative outer sign in v5 Eq. (16) acts on both negative velocity products inside the bracket. Both therefore enter the right side positively. Tab. I gives the gravitational coefficients on the left.

**2. Supplied intensity law.** Fix a unit ray e and baryon velocity v. Write d = v·e, s = |v|², D = E′/E = γ(1 − d) and W = D e′ in identified spatial axes. The incident brightness is B + P, with B its positive mean and P of order ε. Let G be the bounded baryon-frame monopole, Q the baryon-frame PSTF quadrupole of order ε, q = Q(e,e) and z = Q(v,e). Use the unpolarised boosted law

> D⁻³ G + D⁻⁵ Q(W,W)/10 − D(B + P).

The rate contributes D, the outgoing brightness transformation contributes D⁻⁴, and the two arguments of the rest quadrupole give another D⁻² in its term. These transformation and frame assumptions are supplied. The scalar argument W of the Lean identity stands for the value Q(W,W). The proof does not derive the boost from a kinetic equation.

**3. Truncation before projection.** Supply the following decompositions. They define residuals without any rank assumption.

| Quantity | Expansion |
|---|---|
| D | 1 − d + s/2 + a |
| D⁻³ | 1 + 3d + 6d² − 3s/2 + b |
| D⁻⁵ | 1 + 5d + c |
| Q(W,W) | q − 2z + f |

The [exact split](CMBLean/CollisionRanks.lean#L23) gives L − (B + P) + dP plus an error R, where

> L = G(1 − 3s/2) − sB/2 + (3G + B)d + 6Gd² + q/10 + dq/2 − z/5.
>
> R = bG + [cq − 2(D⁻⁵ − 1)z + D⁻⁵ f]/10 − a(B + P) − sP/2.

Bound the absolute values of bG and a(B + P) by X of order |v|³. Bound cq, (D⁻⁵ − 1)z, D⁻⁵ f and sP in absolute value by Y of order ε|v|². The [pointwise bound](CMBLean/CollisionRanks.lean#L34) is 2X + 9Y/10. With continuous R, uniform bounds on this sphere and a test bounded by M, the [normalised projection](CMBLean/CollisionRanks.lean#L113) is bounded by 4π M(2X + 9Y/10)/Δℓ per unit rate. This gives the two orders quoted in v5 Eq. (16) at fixed rank. Bounds on the expansion residuals are hypotheses. Neither M nor the inverse test normalisation is assumed uniform in rank.

**4. Angular selection.** In L the constant drops out of every positive-rank PSTF test. The terms d and z are dipoles. The square d² contains ranks zero and two, q has rank two and dq can reach ranks one and three. [The low-rank test](CMBLean/CollisionRanks.lean#L140) uses the angular orthogonality and acceleration product identities with zero screen-derivative weight. A monopole has zero angular derivative. Multiplication by d on a constant gives only a dipole. At rank three dq can survive, so the restriction ℓ ≥ 4 matters.

For a finite PSTF expansion the [collision projection](CMBLean/CollisionRanks.lean#L192) gives ordinary loss at rank ℓ and the following positive contributions from dP. The finite set may omit either neighbour. In the Lean indexing the input i has rank i + 1 and ℓ = m + 4.

| Incident rank | Operation | Weight |
|---|---|---|
| ℓ − 1 | Form the PSTF product with v | 1 |
| ℓ + 1 | Contract one index with v | (ℓ + 1)/(2ℓ + 3) |

The [T21 identity](CMBLean/FiniteVelocity.lean#L12) puts the upper coefficient strictly between zero and 1/2. Its deficit is 1/(4ℓ + 6), giving [5/11 at rank four](CMBLean/FiniteVelocity.lean#L31) and [limit 1/2](CMBLean/FiniteVelocity.lean#L21). For an infinite sky use the [fixed-test convergence conditions](#sky-tails-and-projection) on the products. A bounded angular multiplier preserves a summable uniform majorant. Each retained neighbour eventually appears in the partial sums. The finite projection theorem itself has no infinite input.

**5. Temperature and density.** In v5 Eq. (15) divide each incident brightness perturbation by 4B. Assume the two component errors against the first-order temperatures are bounded by L₁ ε² and the corresponding velocity factors, including the rate if desired, by K ε. The [substitution error](CMBLean/CollisionRanks.lean#L52) is at most 3K L₁ ε³/2 per such pair. In applying a component estimate to a tensor sum, include all contraction factors. Scaling both the velocity and the anisotropies by t makes both products quadratic in t and gives [zero first variation](CMBLean/CollisionRanks.lean#L66) at isotropy.

Use the [density split](#electron-density-modulation) once on the linear source of v5 Eq. (38). For a separate quadratic product H and a first-order density contrast δ the error δH in using the mean rate is [cubic](CMBLean/DensitySource.lean#L73). This gives the mean density in v5 Eq. (40) while retaining the density correction to Eq. (38) in Eq. (36). Applying the first-order conversion to the entire quadratic equation would miss other terms from the bolometric law and low ranks.

**6. Comparison with gravity.** Suppose the absolute values of the rate-weighted raised and contracted inputs before the two numerical weights are bounded by M and N, independently of ℓ. Then the [combined bound](CMBLean/CollisionRanks.lean#L42) is M + N/2. The [comparison](CMBLean/CollisionRanks.lean#L74) divides by ℓ and yields zero for scattering. In v5 Tab. I order the [signed left-side limits](CMBLean/HierarchyTable.lean) from the T03–T05 calculation are +1, −1/2, +1, −1/4, 0, −1 for raised and contracted acceleration, raised, doubly contracted and mixed shear, and rotation. Transposing them to the source changes their signs. In particular the scalar CDM reduction under the assumptions of v5 Eq. (39) gives −1 and +1/4 for the two leading shear terms. A scalar shear-free frame removes shear separately. Neither specialisation enters the collision projection.

For a lower input growing as ℓ and upper input zero the normalised source equals one. For an upper input growing as ℓ alone it tends to 1/2. Thus a weight bound cannot replace a uniform contraction bound. A vanishing slope gives no ratio estimate against a gravitational term that can itself vanish. The observation-map extension of C5 still requires T23.

**7. Independent checks.** The [rational tests](scripts/test-proof-order.py) integrate monic Legendre modes against the target polynomial for each rank 4–32, each of five input ranks from ℓ − 2 through ℓ + 2, and speeds with signs −1/7 and +2/9 along the axis. The axial contraction is obtained from the ratio of the two monic polynomials at unity. All 290 projections recover signed loss and the two neighbours. Wrong signs and use of 1/2 at finite rank fail for the corresponding nonzero input. The cubic test at rank three is nonzero.

Rescaling the two incident modes in turn gives 58 examples with a rate-weighted input growing as ℓ. In every case the projected response divided by rank exceeds 1/3. For the temperature test set B = 7/5 and take velocity components t and −t, temperatures 2t and −3t and conversion errors t² and −t². For t = ±1/8 and ±1/16 the 116 cases give a quadratic source (2 + 3w)t² and cubic error (1 + w)t³, with w the upper weight.

For an independent check use t = ±1/n with n = 32, 64, 128, 256, 512, axial velocity 2t/(1 + t²), γ = (1 + t²)/(1 − t²) and 21 direction cosines μ from −1 to 1. Use B = 1, G = 1 + t², incident anisotropy t times the third Legendre polynomial and baryon quadrupole t times the second evaluated at (μ − v)/(1 − vμ). All 210 exact residuals equal the expression in §3 above and obey its bound, itself at most 500 times the cube of the absolute parameter on this test family. The last constant concerns these examples only. The export tests reject 30 mutations including changes to the projection statement and its transitive axiom set.

**8. T22 decision.** [T21](CONTRACTS.md#t21) supplies both finite neighbours and the separate dipole tests. The five T22 modules meet the [accepted obligations](PROOF-ORDER.md#v21--finite-hierarchy-and-scattering) under their recorded hypotheses.

| Module | Exports | Evidence and decisive check |
|---|---:|---|
| [SkyTails](evidence/sky-tails/verification.json) | 5 | [Fixed projection and differentiation](#sky-tails-and-projection) require separate derivative control. |
| [BrightnessMean](evidence/brightness-mean/verification.json) | 12 | [Positive mean and linear balance](#brightness-and-the-temperature-mean) control the first-order conversion. |
| [ThomsonGain](evidence/thomson-gain/verification.json) | 13 | [Normalised kernel](#thomson-gain-and-loss) preserves constants and separates gain 1/10 from damping 9/10. |
| [DensitySource](evidence/density-source/verification.json) | 10 | [Physical-density reconstruction](#electron-density-modulation) excludes the doubled velocity source. |
| [CollisionRanks](evidence/collision-ranks/verification.json) | 9 | [Printed statements](evidence/collision-ranks/exported-types.json) and [axioms](evidence/collision-ranks/axioms.json) cover the two products and conditional bounds. |

The [register](evidence/programme-ii/v1.2.5-groups.csv) records T22 as CERTIFIED for these 49 results. The earlier PARTIAL records describe their respective builds. The full quadratic temperature collision law, polarisation and the integrated observable remain outside the contract. C1 keeps its original scope. App. J estimates, the comparison of sources under a tilt, C9 and C10 remain open.

**9. Build and preservation.** [Run 52132548116](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52132548116) failed in CollisionRanks. An inequality needed an explicit equality proof for the factor 3/2. Two low-rank tests needed equality of the radial functions before simplification inside the sky integral. The repair uses function extensionality and removes unnecessary section assumptions on private continuity lemmas. All nine public statements and hypotheses are unchanged. [Run 52133221251](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52133221251) at [fd8df03a](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/fd8df03aeed3bdf228ec6c404d7d3f34d9e9d8e3) restored 612 files and checked 624 exports among 1,968 compiled project constants. The independently assembled archive matched SHA-256 `d0176485f295ed30b9fadef3fd3d5ea329c147846a3f1e0f85948e5465135aa5`. The [build record](evidence/collision-ranks/verification.json) records the proof inputs, compiled references and evidence artefact. All 615 previous statements and transitive axiom sets agree, including 563 from Programme I. The follow-up updates tests, documentation and evidence with identical Lean sources and pins. Continue with [T23](CONTRACTS.md#t23) at v2.2.0.

## Electron density modulation

**v2.1.5 · T22 · PARTIAL.** Ten [DensitySource](CMBLean/DensitySource.lean) results address C1 in Paper 1 **arXiv v5 (manuscript v1.2.5)**. Observation [V5-075](evidence/programme-ii/v1.2.5-claims.csv) refers to the paragraph following Eq. (38). It identifies the velocity-density part of the second-order source in Eq. (36). The [comparison with V4-066](evidence/programme-ii/coverage.csv) records that the Programme I transport result T00 takes a collision moment as input. Programme I uses **arXiv v4 (manuscript v1.1.6)**. Its proofs, equation anchors and historical assessment remain unchanged.

**1. Density and rate.** At one event let N > 0 be the background electron density, n the local density, σ the Thomson cross-section and δ = (n − N)/N. Then σn = r(1 + δ) with r = σN. This identity also holds at n = 0. The algebra permits arbitrary signed contrast. The physical application takes σ and n nonnegative. The small-contrast assumption is needed for perturbative ordering only.

**2. Reconstruction.** Use a continuous zero-mean temperature sky τ, the same first-order baryon velocity v as in [ThomsonGain](#thomson-gain-and-loss), a unit outgoing direction e and a PSTF quadrupole Q matching all rank-two tests of τ. Write d for the contraction of v with e, q for Q(e,e) and C for the mean-density source r(d + q/10 − τ). In the baryon frame the incident combination is τ − d. Start with the supplied unpolarised gain integral on that combination, subtract the same incident combination, and multiply by the physical rate σn. The [kernel reconstruction](CMBLean/DensitySource.lean#L99) gives C + V + R with

| Contribution | Value at e | Assignment in v5 Eq. (36) |
|---|---|---|
| V | rδd | Ostriker–Vishniac source |
| R | rδ(q/10 − τ) | Remaining density dependence of nonlinear scattering |

Thus V + R = δC. The positive coefficient of d comes from the subtraction of the incident baryon-frame dipole. The sign of V itself depends on δ and d. Adding V to the whole of δC counts V twice. With R fixed, replacing V by cV preserves the original operator exactly when c = 1 or V = 0. Zero contrast annihilates both corrections, whereas a velocity perpendicular to e can annul V alone. The [uniqueness result](CMBLean/DensitySource.lean#L47) therefore requires a nonzero product to distinguish coefficients.

**3. Angular content.** The rate and contrast are scalars on the local direction sphere. V is a pure dipole. R is the same Thomson expression at rate rδ and zero velocity. The separate zero integrals use T01 and the [linear collision mean](CMBLean/ThomsonGain.lean). Applying the T09 dipole test gives rδ times the tested baryon velocity for V and −rδ times the tested incident dipole for R. These cancel in dipole equilibrium even when the individual contributions are nonzero. Orthogonality removes V from every local rank above one. Along different sight lines the scattering events themselves change. No restriction on the observed angular spectrum follows from this local statement.

**4. Retained order.** For absolute bounds Kε on δ and Lε on C, the reconstructed correction has absolute value at most KLε². Let H be an additional second-order term already evaluated at the mean rate and subject to the same density multiplier. Subtracting C + V + R + H from (1 + δ)(C + H) leaves δH exactly. If H is bounded by Mε², the [product estimate](CMBLean/BrightnessMean.lean) bounds this residual by KMε³. This conditional bound does not identify H with any particular nonlinear collision law. The density identity itself is exact for the supplied linear operator.

**5. Statements inspected.** The two order estimates refer to v5 Eq. (36). The other eight use Eq. (38) as the numbered anchor for its following paragraph. [Printed types](evidence/density-source/exported-types.json) · [Transitive axioms](evidence/density-source/axioms.json) · [Declaration links](evidence/programme-ii/v1.2.5-links.csv)

| Declaration | Verified result | Limit |
|---|---|---|
| [`density_rate`](CMBLean/DensitySource.lean#L14) | Recover the physical scattering rate from the fractional electron contrast | Algebraic rate identity at a single event |
| [`density_source_split`](CMBLean/DensitySource.lean#L29) | Reconstruct the density-dependent linear source and its correction | Exact for the supplied linear operator |
| [`density_zero_contrast`](CMBLean/DensitySource.lean#L36) | Zero contrast restores the mean operator and annihilates both corrections | Local identity |
| [`density_ov_unique`](CMBLean/DensitySource.lean#L47) | The velocity coefficient is one unless the velocity product vanishes | Pointwise reconstruction tests only nonzero products |
| [`density_quadratic_bound`](CMBLean/DensitySource.lean#L63) | Bound the complete density modulation at quadratic order | Pointwise bounds |
| [`density_retained_error`](CMBLean/DensitySource.lean#L73) | Bound the error from retaining a second-order source at the mean density | Does not derive the separate second-order source |
| [`density_kernel_reconstruction`](CMBLean/DensitySource.lean#L99) | Reconstruct rest-frame gain minus loss at the physical electron density | Unpolarised linear kernel with one density multiplier |
| [`density_collision_means`](CMBLean/DensitySource.lean#L113) | The two density corrections separately have zero angular integral | Local monopoles only |
| [`density_dipole_tests`](CMBLean/DensitySource.lean#L134) | The local dipole splits into positive velocity and negative incident terms | Direction-independent rate and contrast at one event |
| [`density_ov_higher`](CMBLean/DensitySource.lean#L152) | Velocity-density term has no local projection above the dipole | No assertion about the integrated sky |

**6. Independent checks.** The [rational calculation](scripts/test-proof-order.py) integrates the raw kernel with six signed axes of weight 13/240 each and 24 signed permutations of (1,2,2)/3 of weight 9/320 each. It verifies all 56 Cartesian monomial moments through degree five. A sky consisting of a dipole, an off-axis quadrupole and an xyz octupole gives an integrand of degree at most five after multiplication by the kernel. This makes the angular rule exact for the chosen test.

Set σ = 5/13, N = 7/4 and n/N equal to 0, 4/5, 1, 11/10 or 5/3. The four velocities are −1, 0, 1 and 2 times the incident dipole. All 600 directional comparisons reconstruct physical-density gain minus loss. The two pieces have zero means and the expected dipole components in every configuration. Doubling or omitting V fails in exactly 360 cases each, with 180 positive and 180 negative products. The other 240 cases have V = 0. The zero-density endpoint tests exact cancellation outside the small-contrast approximation.

For a separate order test take δ = t, scale the incident perturbations by t and add a per-rate quadratic term t²(2/7 + x²), where x is the first direction cosine. For t equal to −1/4, 1/4 and 1/8, all 360 residuals divided by t³ equal r(2/7 + x²). The export checks reject 28 mutations, including changes to the kernel reconstruction type and its transitive axiom set.

**7. Build and preservation.** [Run 52119525190](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52119525190) at [e3f72012](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/e3f72012b1ec8c643f08b23d7a3f77ea08ae9727) restored 608 files and checked 615 exports among 1,937 compiled project constants. The independently assembled source archive matched SHA-256 `72d07b30e298c5874221a509064a50c1442cacd103408925ade474bd017a70ef`. The [build record](evidence/density-source/verification.json) identifies the source, proof inputs, compiled reference digest and evidence artefact. All 605 previous statements and transitive axiom sets agree, including 563 from Programme I. The follow-up adds evidence, tests and documentation with identical Lean sources and pins.

**8. Remaining work.** CollisionRanks must derive the separate velocity products of v5 Eq. (40) from the supplied boosted intensity law and verify the signed weights above rank three. The comparison of the individual sources under a tilt is a separate obligation. T22 stays partial pending its full contract review. [C9](README.md#v5-c9) and [C10](README.md#v5-c10) remain open.

## Thomson gain and loss

**v2.1.4 · T22 · PARTIAL.** Thirteen [ThomsonGain](CMBLean/ThomsonGain.lean) results support C1 in Paper 1 **arXiv v5 (manuscript v1.2.5), Eq. (38)**. They supply the collision mean used in the [preceding calculation](#brightness-and-the-temperature-mean) of v5 Eq. (37). The microscopic unpolarised scattering law is supplied. The registers for Programme I, Paper 1 **arXiv v4 (manuscript v1.1.6)**, retain their original statement and edition anchors.

**1. Kernel and measure.** At a single event take unit incoming and outgoing directions n and e in the baryon rest frame. Write μ for their inner product and integrate with dΩ/(4π). The supplied kernel 3(1 + μ²)/4 is 1 + (3/4)(μ² − 1/3). The second summand pairs the trace-free square of e with that of n. The [rank-two identity](CMBLean/AlignedRecurrence.lean) applies for any pair of unit directions. No assumption of a common axis for the incident modes enters the proof.

The gain of a continuous sky is its angular mean plus 3/4 times the mean of its product with this trace-free quadratic. A normalised rank-two test instead divides the integral by Δ₂ = 8π/15. Consequently the coefficient multiplying the test is (3/4) · (8π/15)/(4π) = 1/10. The statement for a general sky uses a fixed test for each outgoing direction. It needs no interchange of an infinite multipole sum. Orthogonality then gives the gains on pure modes. The loss subtracts the whole incident sky.

| Incident rank | Gain per unit rate | Gain minus loss in the rest frame |
|---|---:|---:|
| Monopole | 1 | 0 |
| Dipole | 0 | −1 |
| Quadrupole | 1/10 | −9/10 |
| Any rank above two | 0 | −1 |

**2. First variation.** Hold a unit-energy ray fixed and tilt the observer through a spatial velocity w. For a symmetric metric, a unit timelike observer and spatial direction, the Doppler factor D is one at rest and its derivative is −d, with d the metric pairing of w and the direction. For the physical ray the spatial direction is unit. Identify this spatial pairing with the rest-space inner product in the angular calculation. Use common background temperature units. The incident ratio T starts at one and has first variation p. Assuming positive D, nonnegative temperatures, a common positive radiation constant and the fourth-power boost near zero, the baryon-frame temperature B is DT. The product rule gives the derivative of B − 1 as p − d. The derivative of the direction has no action on the isotropic background. Products of tilt and anisotropy belong to the higher-order calculation.

**3. Directional equation and mean.** For a continuous zero-mean sky τ, supply a PSTF tensor Q whose tests agree with τ at rank two. Its construction from a distribution is outside this lemma. Subtract the baryon velocity dipole from the incident sky. This changes neither the mean nor any quadrupole test. Multiplying gain minus loss by the direction-independent rate r gives r times the sum of the velocity dipole and one tenth of Q(e,e), less rτ(e). The velocity contribution therefore enters with a positive sign. Here r is the mean electron density times the Thomson cross-section. Interpreting the coefficients as damping requires r > 0.

The three angular integrals vanish separately by the zero mean of τ and the vanishing means of a dipole and a trace-free quadrupole. This proves the collision integral hypothesis of [BrightnessMean](CMBLean/BrightnessMean.lean). The separate assumption about the other anisotropic terms in that calculation is unchanged. The dipole test gives r times the difference between the baryon velocity component and the incident dipole component. At rank two the gain returns one tenth of the incident test, giving net coefficient −9r/10. Ranks above two have coefficient −r at linear order.

**4. Reuse and scope.** The [T01 projection](CMBLean/SkyModeTest.lean), [T06 photon variation](CMBLean/PhotonBoost.lean), [T07 fourth-power boost](CMBLean/BrightnessBoost.lean), [T09 common-label tests](CMBLean/MultipoleRelabelling.lean) and [T16 angular identity](CMBLean/AlignedRecurrence.lean) are reused under their existing hypotheses. The [proof order](PROOF-ORDER.md#v21--finite-hierarchy-and-scattering) records the additional consultations. T04 remains the reference for comparison with the hierarchy. The projection proof does not take the desired gain coefficients from the coefficient table. The [earlier source review](#weakly-nonlinear-transport-across-editions) records the distinction between the supplied kernel and the projected equations in the cited preprint.

**5. Statements inspected.** All thirteen declarations map to T22, C1 and the v5 label `eq:linear-thomson`. [Printed types](evidence/thomson-gain/exported-types.json) · [Transitive axioms](evidence/thomson-gain/axioms.json) · [Declaration links](evidence/programme-ii/v1.2.5-links.csv)

| Declaration | Verified result | Limit |
|---|---|---|
| [`thomson_kernel_split`](CMBLean/ThomsonGain.lean#L23) | Split the supplied Thomson kernel into constant and trace-free quadratic parts | Unpolarised kernel |
| [`thomson_doppler_rate`](CMBLean/ThomsonGain.lean#L32) | Doppler factor has value one and derivative minus the directional tilt at rest | Unit energy with spatial direction, physical ray also requires a unit direction |
| [`thomson_baryon_variation`](CMBLean/ThomsonGain.lean#L50) | Temperature variation in the baryon frame is incident variation minus directional velocity | Same ray and first order about isotropy |
| [`thomson_gain_projection`](CMBLean/ThomsonGain.lean#L89) | Gain equals the angular mean plus one tenth of the directional quadrupole test | Fixed event and unpolarised rest kernel |
| [`thomson_gain_constant`](CMBLean/ThomsonGain.lean#L112) | Gain preserves constant intensity | Normalisation test |
| [`thomson_gain_other`](CMBLean/ThomsonGain.lean#L122) | Gain vanishes on positive ranks other than two | One pure mode |
| [`thomson_gain_quadrupole`](CMBLean/ThomsonGain.lean#L129) | Quadrupole gain one tenth and gain minus loss minus nine tenths | One pure mode per unit rate |
| [`thomson_damping_witness`](CMBLean/ThomsonGain.lean#L142) | Axial quadrupole has net value minus three fifths along the axis and excludes unit damping | Per unit rate |
| [`thomson_linear_source`](CMBLean/ThomsonGain.lean#L160) | Rest gain minus loss applied to the shifted sky yields the linear source | First-order tilt in common labels with direction-independent rate |
| [`thomson_collision_mean`](CMBLean/ThomsonGain.lean#L183) | Vanishing angular integral of the linear collision term | Supplies the collision integral in BrightnessMean |
| [`thomson_dipole_relaxation`](CMBLean/ThomsonGain.lean#L224) | Dipole relaxes towards baryon velocity | Relaxation interpretation requires positive rate |
| [`thomson_quadrupole_damping`](CMBLean/ThomsonGain.lean#L232) | Damping is nine tenths of the mean rate at rank two | Linear temperature source |
| [`thomson_higher_loss`](CMBLean/ThomsonGain.lean#L240) | Full loss above rank two | Excludes nonlinear velocity products |

**6. Failure tests and independent calculation.** On its own axis the trace-free square of a unit direction has value 2/3. The gain is 1/15 and the net value is −3/5. Unit damping would give −2/3. The [Lean witness](CMBLean/ThomsonGain.lean#L142) distinguishes the two for every unit axis.

The [rational checks](scripts/test-proof-order.py) integrate the raw kernel using moments of Cartesian monomials. An odd exponent gives zero. For even exponents the numerator is the product of the three odd double factorials ending one below each exponent. The denominator is the odd double factorial ending one above the total degree. The real and imaginary parts of (x + iy)ᵐ, multiplied by the mth derivative of the Legendre polynomial in z, span the angular tests. The 121 real modes through rank ten include every azimuthal order. Five rational unit directions and their antipodes give 1,210 evaluations. Each harmonic is nonzero on at least one test ray.

The mixed sky combines a dipole, a quadrupole with a nonzero off-diagonal component and an octupole. Take velocities −1, 0, 1 and 2 times the incident dipole. Check the gain mean from its trace and the three dipole components by direct integration. The net dipole vanishes at equality. Forty directional comparisons test the velocity sign and the gain. For a separate finite tilt use speed 2t/(1 + t²), Lorentz factor (1 + t²)/(1 − t²) and incident ratio 1 + tp. The exact central slope times 1 − t², less pt², equals p − 2μ for the tilt along the polar axis. Three step sizes and ten rays give 30 checks. The export tests reject 26 mutations, including changes to the quadrupole damping statement and its transitive axiom set.

**7. Build and preservation.** [Run 52067897394](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52067897394) failed when rewriting the implicit rank-two projection and exceeded the elaboration limit in the Doppler calculation. The repair specifies the projected tensor, evaluates the energy at zero tilt and uses the existing derivative theorem directly. The thirteen statements are unchanged. [Run 52115475300](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52115475300) at [6bc09839](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/6bc09839585b40a642e6aa09b0057b2a68fc1376) restored 604 files and checked 605 exports among 1,915 compiled project constants. The independently assembled source archive matched SHA-256 `47c6beeefc3db83f81840851d66da91cb1f1446e402f1983c1aadcae5b676520`. The [build record](evidence/thomson-gain/verification.json) identifies the source, proof inputs, compiled reference digest and evidence artefact. All 592 previous statements and transitive axiom sets agree, including all 563 from Programme I. The follow-up adds evidence, tests and documentation with identical Lean sources and pins.

**8. Remaining work.** In DensitySource expand the electron number density once in the paragraph after v5 Eq. (38) and exclude double counting of the Ostriker–Vishniac term. In CollisionRanks derive the nonlinear velocity couplings in v5 Eq. (40). Eq. (39) concerns the shear source. Neither the density expansion nor those velocity couplings follow from the linear rank tests. [C9](README.md#v5-c9) and [C10](README.md#v5-c10) remain open.

## Brightness and the temperature mean

**v2.1.3 · T22 · PARTIAL.** [BrightnessMean](CMBLean/BrightnessMean.lean) adds twelve results for C1. All references in this review are to Paper 1 **arXiv v5 (manuscript v1.2.5)**. Eq. (14) supplies the input to Eq. (15). The paragraph before Eq. (36) supplies the mean equation used in Eq. (37). Programme I **arXiv v4 (manuscript v1.1.6)** retains its released statements. [Comparison ledger](evidence/programme-ii/coverage.csv) · [Proof order](PROOF-ORDER.md#v21--finite-hierarchy-and-scattering)

**1. What is averaged?** Work at one event. Let B denote the angular mean of directional brightness Π and let ρ = 4πB be the radiation density. The directional and mean third energy moments are integrals of E³ times the supplied distributions on positive energies. Assume integrability and the same positive bolometric constant a in Π = a T(e)⁴ and B = a R⁴. Here R is the positive bolometric temperature. The energy calculation subtracts the moments before division by B. It makes no assumption about a Planck spectrum. The moment laws and their identification with the physical sky are inputs.

Write y = T(e)/R, x = Π/B − 1 = y⁴ − 1 and m = ⟨y⟩, where brackets mean integration over directions divided by 4π. Then ⟨y⁴⟩ = 1 and the exact temperature anisotropy is τ = y/m − 1. Its angular mean is zero. Setting m equal to one before checking the remainder would conflate the two means.

**2. Size of the error.** On the nonnegative branch the difference r = 1 + x/4 − y factors as (y − 1)²(y² + 2y + 3)/4. The difference x² − r also factors as (y − 1)² times a polynomial with positive coefficients. Thus 0 ≤ r ≤ x². For a continuous sky with absolute contrast at most ε ≤ 1/2, integration gives 0 ≤ 1 − m ≤ ε² and in particular m ≥ 1/2. From m(τ − x/4) = (1 − m)(1 + x/4) − r the pointwise absolute error is bounded by 6ε². This direct estimate controls the second-order remainder without a separate Taylor smoothness assumption.

**3. Fixed rank.** A positive-rank PSTF test U has zero angular mean by T01. The constant in x/4 therefore drops out. With absolute diagonal bounded by M, the error between the tested τ and π/ρ times the tested Π is at most 4π · 6ε²M / Δℓ. The theorem uses continuous functions on the rest space, restricted to its unit sphere. The estimate depends on the test and rank. At ranks one and two the sphere factors are 4π/3 and 8π/15. They give the flux factor 3/(4ρ) and the stress factor 15/(8ρ). A weight bounded by Kε times an error bounded by Lε² costs at most KLε³. Neither derivatives of the remainder nor a complete quadratic temperature law follow. For equal solid angles at temperatures 1 ± s with 0 < s < 1, the mean temperature is one while the mean fourth power is 1 + 6s² + s⁴.

**4. Mean and subtraction.** Differentiating B = a R⁴ along a parameter gives B′/(4B) = R′/R. In the first-order balance, t denotes the logarithmic temperature rate and Dᵢ the continuous derivative sky along orthonormal axis i. On a common sphere the angular mean of the sum of Dᵢ(e)eᵢ is d/3. Here d is the sum of the corresponding projected dipole derivatives. Identifying it with the divergence requires fixed transported tests and the [interchange assumptions](#sky-tails-and-projection) for a series. The factor 1/3 comes from Δ₁ divided by the sphere area.

Assume the divided linear balance with integrable collision term C and integrable remaining anisotropic terms Z. The latter include the anisotropy time derivative, directional temperature gradient, acceleration and trace-free shear. Impose zero integral on Z and separately on C. Integration gives t = −Θ/3 − d/3. Write g for the directional log-temperature gradient, A for the contracted acceleration and S for the contracted shear. In the directional equation t + g + L = −Θ/3 − A − S + C the derivative L of τ consequently equals **+d/3 − (g + A) − S + C**. The expansion cancels. This calculation starts with the linear equation. Differentiating an amplitude estimate alone would not justify it.

**5. Statements inspected.** [Printed types](evidence/brightness-mean/exported-types.json) · [Transitive axioms](evidence/brightness-mean/axioms.json) · [Declaration links](evidence/programme-ii/v1.2.5-links.csv)

| Declaration | Result | v5 reference |
|---|---|---|
| [`brightness_energy_contrast`](CMBLean/BrightnessMean.lean#L14) | Energy contrast equals the difference of fourth powers divided by the mean fourth power | Eq. (15) |
| [`brightness_root_error`](CMBLean/BrightnessMean.lean#L27) | Fourth-root linearisation with one-sided quadratic remainder | Eq. (15) |
| [`brightness_mean_gap`](CMBLean/BrightnessMean.lean#L47) | Angular temperature mean differs from bolometric temperature by at most the squared contrast in relative units | Eq. (15) |
| [`brightness_temperature_error`](CMBLean/BrightnessMean.lean#L77) | Positive relative mean and quadratic normalisation error | Eq. (15) |
| [`brightness_projection_error`](CMBLean/BrightnessMean.lean#L97) | Bound the projected temperature error against any fixed positive-rank PSTF test | Eq. (15) |
| [`brightness_low_factors`](CMBLean/BrightnessMean.lean#L138) | Flux and stress conversion factors from the first two sphere normalisations | Eq. (15) |
| [`brightness_product_error`](CMBLean/BrightnessMean.lean#L145) | Cubic error after multiplication by a first-order weight | Eq. (15) |
| [`brightness_two_zones`](CMBLean/BrightnessMean.lean#L153) | Two equal-area zones separate the two mean temperatures | Eq. (15) |
| [`brightness_log_rate`](CMBLean/BrightnessMean.lean#L159) | Logarithmic derivative of mean brightness divided by four | Eq. (36) |
| [`brightness_streaming_mean`](CMBLean/BrightnessMean.lean#L172) | Angular mean of streaming is one third of the dipole divergence | Eq. (36) |
| [`brightness_mean_rate`](CMBLean/BrightnessMean.lean#L196) | Derive the linear temperature rate from the averaged balance | Eq. (36) |
| [`brightness_mean_subtraction`](CMBLean/BrightnessMean.lean#L222) | Positive one-third divergence after subtracting the mean | Eq. (37) |

**6. Independent checks.** In [the rational tests](scripts/test-proof-order.py) choose s successively equal to the reciprocals of 12, 24, 48, 96 and 192. Put the hotter region on a polar cap whose fractional area w makes the mean of y⁴ exactly one. Its boundary cosine is 1 − 2w. Integrate the Legendre polynomials on both regions at ranks 0–8. The 45 tests recover the two monopoles, bound the error against the fixed test and compare the first two modes with direct flux and stress integrals. The dipole differs from its linear approximation at finite contrast. These piecewise constant skies check the algebra by direct integration, independently of the continuity assumptions of the Lean projection proof.

A second calculation averages over the six signed coordinate axes, exact for these polynomials through degree two. Use derivative traces −6, 0 and 9, trace-free shear, odd gradient, acceleration and scattering dipole, and collision means 0 and 2/7. In the six balances the surviving scalar is d/3 minus the collision mean. Only the zero-mean cases give Eq. (37) with the full directional collision term retained. The export tests reject 24 mutations, including a changed subtraction statement and a changed transitive axiom set.

**7. Build and preservation.** [Run 52062622127](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52062622127) failed on two integral rewrites, an unavailable order lemma and the last scalar rearrangement of the streaming test. The repair specifies the integrands, cancels the positive area by strict monotonicity and closes the scalar identity by polynomial normalisation. All twelve statements are unchanged. A local table check also rejected extra text in the registered T22 title. The proof links now sit below the table. [Run 52063227486](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52063227486) at [c9238947](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/c92389475ee025105a8bdc310b1fd4d5bf09a8d2) restored 600 files and checked 592 exports among 1,886 compiled project constants. The independently assembled source archive matched SHA-256 `ee3800a98958cd3a3836e0b49f62f5a55135890b0dbf7a0d4c0a1c75cbc06c18`. The [build record](evidence/brightness-mean/verification.json) identifies the source, proof inputs, compiled reference digest and evidence artefact. The 563 Programme I results, twelve T21 results and five earlier T22 results retain their statements and transitive axiom sets. The follow-up adds tests, evidence and documentation with identical Lean sources and pins.

**8. Remaining work.** Derive the vanishing collision monopole from the supplied unpolarised kernel in ThomsonGain, test the first-order baryon dipole and distinguish quadrupole gain 1/10 from damping 9/10 in Eq. (38). DensitySource and CollisionRanks remain open. No new claim or certificate identifier is required. [C9](README.md#v5-c9) and [C10](README.md#v5-c10) retain their open status.

## Sky tails and projection

**v2.1.2 · T22 · PARTIAL.** The five [SkyTails](CMBLean/SkyTails.lean) results give sufficient conditions for the infinite sum and the first derivative in the hierarchy of Paper 1, **arXiv v5 (manuscript v1.2.5), Eq. (16)**. This is analytic support for C1. The scattering calculation remains open. Programme I, **arXiv v4 (manuscript v1.1.6)**, retains the original [T01](CONTRACTS.md#t01--pstfpolynomial-equivalence) and [T02](CONTRACTS.md#t02--angular-derivative-and-rank) statements. The accepted [v2.1.1 build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51980790063) at [71738ca6](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/71738ca6c41fffb01deb1e74ddd41b6a37aaf1c8) checked 575 exports.

**1. Which derivative?** Use a fixed sphere of directions after identifying the orthonormal frames along the parameter curve. The real parameter t specifies a variation through this identification. The sphere measure, the rank ℓ and the test tensor U are independent of t. Thus a mode can already include the dependence of the transported direction on t. The theorem does not construct that transport. If one varies the measure or the test independently, their variations would also have to enter the derivative.

**2. The chart calculation.** For any complete normed additive group, a summable sequence of uniform norm bounds gives uniform convergence of the net of sums over finite index sets. Apply this to the continuous linear maps obtained by composing the derivative of each diagonal polynomial with the chart derivative. Use a ball in a proper real normed parameter space, a differentiable unit-sphere chart and a common three-dimensional orthonormal basis. The positive ranks are n+1. Require the PSTF fixed-point identities, summable mode values at the centre and one summable uniform majorant of the composed derivative norms. Uniform convergence supplies the locally uniform hypothesis of [infinite_pstf_sky_screen_derivative](CMBLean/InfiniteAngularSky.lean). The chosen tangent vector maps to the screened vector. The limit differentiates the sum and the screened differences have the stated sum. Separating the two parts into independent series would require extra convergence control.

**3. Fixed-rank projection.** Let P(U) divide the sphere integral against the diagonal of U by the manuscript normalisation at its rank. For this test the rest space is finite-dimensional and real with its Borel structure. For each mode assume continuity on the sphere and a uniform bound u(n), summable over n. The product with the test has majorant u(n) times the absolute diagonal of U. The latter is continuous on the compact sphere and the area measure is finite. Dominated summation gives the projection of the sum as the limit of the sums of individual projections.

For the parameter derivative assume each mode differentiable on an open ball about the evaluation point. Both the modes and their first derivatives are continuous in direction, with separate summable uniform bounds u(n) and w(n) valid on that whole ball and sphere. At fixed direction the value bound gives summability at the centre and the derivative bound permits termwise differentiation. The derivative of the tested sky is dominated by the sum of w(n) times the absolute diagonal of U. Differentiate under the integral, divide by the fixed normalisation and apply the projection result separately to the mode values and derivatives. This gives all three conclusions of [sky_tail_projected_derivative](CMBLean/SkyTails.lean#L86). It gives no bound uniform in ℓ.

**4. Statements inspected.** [Printed types](evidence/sky-tails/exported-types.json) · [Transitive axioms](evidence/sky-tails/axioms.json) · [Declaration links](evidence/programme-ii/v1.2.5-links.csv)

| Declaration | Verified content | Scope |
|---|---|---|
| `sky_tail_uniform` | Finite subsums converge uniformly | Summable majorant on the given set |
| `sky_tail_pstf` | Derivative of the infinite sky and sum of its screened terms | Centre values and chart derivative bounds |
| `sky_tail_projection` | Projection commutes with summation | Continuous sphere restrictions and fixed tensor |
| `sky_tail_projected_derivative` | Derivative of the projection and both projected series | Common sphere and summable bounds for values and derivatives |
| `sky_tail_amplitude_control` | Absolute value at most 1/k and derivative one at zero for sin(kt)/k | Positive real frequency |

**5. Failure and independent checks.** Taking k to infinity in the last example gives uniform decay of the functions while the derivatives at zero stay one. Even the frequencies 2ⁿ give a summable sequence of amplitude bounds with derivatives at zero that fail to sum. This explains the derivative hypothesis.

The [exact polynomial tests](scripts/test-proof-order.py) use z equal to the cosine of the polar angle, B = 1 + tz + (tz)² and tails B · (tz/2)ⁿ. Each input is the difference of consecutive tails. Sum the first m inputs. The omitted tail is B times (tz/2)ᵐ. Its absolute value for |t| ≤ 1 is at most 3/2ᵐ and its derivative is bounded by 3(m+1)/2ᵐ. Compare termwise monomial integration and differentiation against the closed tail and its product rule, using Rodrigues polynomials and the Legendre coefficient normalisation. The limiting coefficients are 1+t²/3, t, 2t²/3 and zero above rank two. Ranks 0–6, t in {−1, −1/3, 0, 2/5, 1} and m from 1 to 20 give 700 comparisons, 537 with a nonzero derivative tail. The initial test used floating-point division for an empty moment sum. Starting that coefficient in rational arithmetic restored exact equality. The export checks reject 22 mutations, including changes to the projected derivative type or axiom set.

**6. Build and preservation.** [Run 52056954148](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/52056954148) at [b0deec44](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/b0deec44da3b9b17676f5d4e3b2d430405fe5219) restored 596 files and checked 580 exports among 1,873 compiled project constants. The independent source archive matched SHA-256 `aa2a8cdef9506bd41e7857d2c763807d9e78a429b8d12df9cb7515432dc936d5`. The [build record](evidence/sky-tails/verification.json) identifies all proof inputs, the compiled reference digest and the evidence artefact. All 563 Programme I and twelve T21 printed statements and transitive axiom sets agree with their preceding evidence. The 26 original claim relations and Programme I dependency table are unchanged. The follow-up adds the evidence, tests and documentation with the same Lean sources and pins.

**7. Reading and next obligation.** [Current situation](README.md#programme-ii--primary-claims) now records the physical result and proof for each completed v5 module. The entries for [C9](README.md#v5-c9) and [C10](README.md#v5-c10) distinguish the manuscript equations from the released proofs and remaining implications. Both claims remain open and the approved figure is unchanged. The [first README preview](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/e9c5c34cfdb3f4b0c8010d29640bfebda499e493/README.md#v5-c1) showed a literal inline rank after a hyphen in the T22 paragraph. The correction places the rank after the tensor and separates the delimiter from the punctuation. The five new displays and all 1,065 audit expressions rendered in that preview. Inspection of the rendered symbols at [1608b8d3](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/1608b8d3f1f8621ffddccb98be6eea523a84bc1f/README.md#v5-c10) also found an exclamation mark in the angular gradient subscript after Markdown removed a spacing escape. The final expression uses a plain theta subscript. Next, apply the first-order temperature convention of v5 Eq. (15) with the mean subtraction of v5 Eq. (37). The Thomson gain, density source and collision rank coefficients require separate proofs.

## Dipole and velocity square

**v2.1.1 · T21 · CERTIFIED within the finite-sky contract.** [LowVelocity](CMBLean/LowVelocity.lean) adds seven statements to the [five higher-rank results](#finite-velocity-projection). The [group register](evidence/programme-ii/v1.2.5-groups.csv) relates T21 to C1 and C2 and to the later projection needed for C9. C9 and C10 remain open. No Programme I statement or hypothesis changes.

**1. Edition and question.** In Paper 1, arXiv v5 (manuscript v1.2.5), Eq. (64) holds for ℓ ≥ 2. Its following paragraph specifies the Newtonian input dipole and explains the effect of substituting the CDM dipole. App. I, Eq. (I10) and the text that follows distinguish the angular and bolometric transformations. For Paper 1, arXiv v4 (manuscript v1.1.6), the relabelling equation is Eq. (75). The text following it allows inputs from either threading at the order retained there. At rank two the first-order dipole change contributes at second order, without a growing factor of rank. The v5 qualification is essential if that term is retained. The separate Doppler term is v4 Eq. (74) or v5 Eq. (63). See the [equation correspondence](evidence/programme-ii/equations.csv). The new dipole result is a direct calculation at rank one. It does not extend the stated range of v5 Eq. (64) by substitution.

**2. Hypotheses and projection.** Use a real rest space, a common orthonormal basis indexed by Fin 3 and the Borel structure for the sphere tests. The sky has a constant c and a finite set s of positive-rank modes. Index i denotes rank i+1. Each member is fixed by PSTF projection. A rank-one test U is automatically PSTF. Write w = v·e and let g be differentiation along the screen projection of the arbitrary velocity v. The radial and angular terms have common real weights a and d. The derivative of c vanishes pointwise. The product acw contributes ac U(v) even for empty s, by [common_label_dipole_test](CMBLean/MultipoleRelabelling.lean) with vector −acv. Continuity on the compact sphere permits integration of the finite sum term by term.

The [single-mode tests](CMBLean/AccelerationHierarchy.lean) remove every positive-rank input except the quadrupole. If 1 belongs to s, its contraction with v pairs with U with coefficient 2(a+3d)/5. Otherwise the contribution vanishes. Thus the angular part alone has coefficient 6/5. This calculation precedes the separate Doppler shift. It uses the same test normalisation as [FiniteVelocity](CMBLean/FiniteVelocity.lean).

**3. Sign and trace.** On a unit direction e, w² is the sum of |v|²/3 and the diagonal of the PSTF part of v ⊗ v. The unit constraint applies to e. The speed can be arbitrary, including zero. For a rank-two PSTF test only the second part contributes. Changing the incoming dipole D to D−v changes its angular response by g(−w) = w²−|v|². The constant drops out, leaving the **positive** PSTF square. Equivalently, the raised angular weight is −1 and the change of input has a second minus sign. At the same target rank the octupole contraction has weight 3(a+4d)/7. It gives 12/7 for (0, 1) and zero for (−4, 1). The latter includes the modulation of unnormalised bolometric brightness.

**4. Statements reviewed.** The [printed types](evidence/low-velocity/exported-types.json) and [transitive axiom sets](evidence/low-velocity/axioms.json) use the CMBLean namespace. The [declaration links](evidence/programme-ii/v1.2.5-links.csv) assign these seven results to T21 and C2.

| Declaration | Content | Restriction |
|---|---|---|
| `velocity_monopole_derivative` | Screen derivative of the constant is zero | Pointwise, arbitrary direction |
| `finite_velocity_dipole` | Monopole product and optional quadrupole contraction | Arbitrary finite support and both weights |
| `velocity_angular_dipole` | Angular coefficient 6/5 or zero when the quadrupole is absent | Before the separate Doppler term |
| `velocity_square_split` | Isotropic part plus the diagonal of a PSTF tensor | Unit direction |
| `velocity_square_test` | Normalised sphere test of w² gives the raised pairing | PSTF rank-two test |
| `velocity_dipole_shift` | Replacing D by D−v adds the same pairing | Difference of angular terms at rank two |
| `velocity_quadrupole_weights` | Octupole weights 12/7 and zero | Pure angular and bolometric combinations respectively |

**5. Independent failure tests.** The [rational calculation](scripts/test-proof-order.py) integrates over the six signed axes with weight 1/30 each and the twelve signed edge midpoints with weight 1/15 each. The latter have two nonzero components of magnitude 1/√2. Sign symmetry cancels odd powers. The mass is one and the fourth moments are 1/5 on a single axis and 1/15 for two distinct axes. The required polynomial products have degree at most four. Multiply the sphere average by 3 at rank one and 15/2 at rank two. Use five velocities, five test vectors, the zero tensor, a five-element basis of symmetric trace-free matrices and one mixed matrix. Two monopoles and four weight pairs give 1,400 dipole checks. Evaluate both incoming dipoles separately in 175 quadrupole comparisons. Of these, 95 have a nonzero difference and detect either dropping the square or reversing its sign. The independent Rodrigues calculation checks both octupole weights for orders 0, 1 and 2. Retain the 2,080 original angular checks and 864 sparse cases. The register tests now reject 20 mutations, including a changed type and changed axiom set for the dipole shift.

**6. Build history.** The [figure integration build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51977976314) at [9e729009](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/9e729009c19c8d128cbde4dec40ecc45d7979502) checked 568 exports with the approved layout. The [first low-rank build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51978311521) at [618534c5](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/618534c552de1e724e556bbea9775cc181d9dbdf) failed in `velocity_square_test`. Simplifying the test left the partially applied sky function unchanged. The correction identifies the two functions pointwise before applying the test. It also removes unused measure and dimension assumptions from the two pointwise results.

[Run 51978924008](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51978924008) at [e9b42c1b](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/e9b42c1bc409aaa92e5bf786e99980f4e2be6b20) restored 592 files and checked 575 exports among 1,867 compiled project constants. The independent source archive matched SHA-256 `afad7a0270aa62dff20780fbb53f4fc5070e15c1851a5060923f3e5e9d5de376`. The [verification record](evidence/low-velocity/verification.json) gives the compiled reference digest, build artefact, source hashes and complete T21 membership. The printed types and transitive axioms agree for all 563 released and [five earlier v5 declarations](evidence/finite-velocity/verification.json). The 26 released claim relations and the Programme I dependency table are unchanged. The follow-up preserves the tested Lean files, toolchain and manifest and adds these records and regression checks.

**7. Limits and next test.** T21 proves the finite angular projections. The full second-order boost needs the unenhanced terms and a treatment of the directional mean. The collision kernel, density perturbation and higher-order transport conclusions remain outside T21. T22 begins with [SkyTails](PROOF-ORDER.md#v21--finite-hierarchy-and-scattering). Uniform decay of the amplitude alone is insufficient. The functions sin(nθ)/n tend uniformly to zero while their derivatives equal one at θ = 0. Require control of the first-derivative tails in transported frames before passing to the limit.

## Finite velocity projection

**Figure review · v2.1.0.** The approved [cumulative figure](figures/claims.svg) retains the eight certified claims and nine connections of the [released diagram](history/Programme-I-figure.md). Revision 3 adjusts their spacing to place C9 directly below C2. Agreement on a selected ray motivates the question of operator covariance on arbitrary fields. The second branch runs from C4 to C10 because individual source efficiency alone leaves the effect of a common remapping undecided. The solid inner and long-dashed outer frames mark programme scope. Both new claims remain open. The [preceding evidence build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51975080498) checked 568 exports at [e0f802b0](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/e0f802b051130e7bf1c681544a4ce36f5836d0c4). Figure integration changes no Lean source.

**v2.1.0 · T21 · PARTIAL.** Paper 1, arXiv v5 (manuscript v1.2.5), Eq. (40). The [five new exports](evidence/programme-ii/v1.2.5-links.csv) concern the angular part of the explicit velocity products. [FiniteVelocity](CMBLean/FiniteVelocity.lean) proves the [proposed projection](#first-finite-projection) and the exact coefficient deficit given there. Programme I, Paper 1 v4 (manuscript v1.1.6), retains its own Eq. (40) and both frozen sources remain untouched.

**1. Statement and domain.** Work in a real inner product space with Borel measure structure and a common orthonormal basis indexed by Fin 3. The sky consists of an arbitrary real constant c and a finite set s of positive-rank modes. Index i denotes rank i+1. Require the PSTF fixed-point equation only for members of s and for the target U. For target rank ℓ = m+2 the two relevant indices are m and m+2. Their membership indicators are independent. No vanishing hypothesis on the unused coefficients is needed. The statement is an equality against every such test U with the manuscript sphere normalisation.

**2. Derivation and reuse.** Multiply the sky by the radial component of v with weight a and differentiate along the screen projection of v with weight d. The derivative acts on the entire finite sky. The constant has zero derivative. Its product term is a pure dipole, removed by applying [common_label_higher_test](CMBLean/MultipoleRelabelling.lean) to the vector −acv. Each remaining integrand is continuous on the compact unit sphere. This justifies exchanging the finite sum and sphere integral. The [single-mode tests](CMBLean/AccelerationHierarchy.lean) supply the raised and contracted pairings from T04 and the vanishing of every other positive-rank contribution through T09. The weights are common across the finite set. The lower pairing has weight a−d(ℓ−1), the upper one has weight (a+d(ℓ+2))(ℓ+1)/(2ℓ+3).

**3. Statements inspected.** The [printed types](evidence/finite-velocity/exported-types.json) and [transitive axioms](evidence/finite-velocity/axioms.json) use the CMBLean namespace.

| Declaration | Verified content | Scope |
|---|---|---|
| `finite_velocity_projection` | Arbitrary weighted sum, including both membership tests | ℓ ≥ 2 |
| `finite_velocity_product` | Set a = 1 and d = 0. The lower factor is one. The upper factor is the function below. | ℓ ≥ 4 |
| `velocity_upper_deficit` | The weight (ℓ+1)/(2ℓ+3) lies strictly between zero and one half. Its deficit is 1/(4ℓ+6). | Natural ranks, coefficient only |
| `velocity_upper_limit` | The weight tends to one half along the natural ranks. | No interchange with a sky sum |
| `velocity_upper_four` | At rank four the weight is 5/11. | Difference from one half is 1/22 |

**4. Fidelity and failure tests.** The explicit product in v5 Eq. (40) carries no growing rank factor. Inserting the limit from v4 Eq. (40) at rank four changes the upper contribution even for one incoming rank-five mode. The [independent polynomial calculation](scripts/test-proof-order.py) uses the Rodrigues construction described [below](#first-finite-projection). In addition to the 2,080 earlier checks, test target ranks 2 through 13 and orders zero through the lesser of 4 and ℓ−1. For every order use all four neighbour patterns and all four earlier weight pairs. Keep the other admissible inputs through ℓ+3 with alternating amplitudes (−1)ⁿ(n+3)/(n+1). All 864 exact comparisons agree. Separate tests use a pure constant, the rank-five input and eight coefficient checks through rank one million. The extension test also rejects a changed printed type or axiom set for the new joint projection.

**5. Build and preservation.** [Run 51973190485](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51973190485) at [aa1f73ad](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/aa1f73ad6b4a7760815c3d38f1a175fd04bcc205) restored 586 files and checked 568 exports among 1,850 compiled project constants. The source ZIP matched an independent reconstruction with SHA-256 `2ef317cf57b3c60e9886b369c8559904a120a6a5be9a55e5e41fc2d4aa38b83e`. The [evidence record](evidence/finite-velocity/verification.json) identifies the tested Lean inputs, compiler pin, dependency manifest and build artefact. The [previous baseline](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51971315216) at 3247da7e verified all 563 Programme I statements. Their printed types, axiom sets and original dependency table agree. The 26 original claim relations are unchanged. The evidence follow-up preserves every Lean input and adds the sparse cases and checks against the five printed results.

**6. Outstanding work.** The dipole requires a separate calculation because the monopole product survives there. LowVelocity must also separate the trace and quadrupole of the velocity square. T22 retains the kernel, density, boost and collision assumptions. Passing to an infinite sky requires tail control. The result does not establish a full second-order temperature collision term or a transport law on the null shell. The reviewed scope of C1 is unchanged. C9 and C10 remain open. Preserve the [comparison ledger](evidence/programme-ii/coverage.csv) as the intake record.

## Reuse and new certificate groups

**v2.0.44 · Register and export checks.** The [identifier policy](VERSION_POLICY.md#universal-claim-and-certificate-identifiers) applies across programmes. Programme I refers to Paper 1, arXiv v4 (manuscript v1.1.6). Programme II refers to Paper 1, arXiv v5 (manuscript v1.2.5). Use the [edition comparison](#paper-1-editions-and-accepted-proof-order) to follow a moved equation. Check its hypotheses separately.

**Correction to the v2.0.43 presentation.** That review used PARTIAL for some v5 applications in rows bearing the original identifiers. This could be read as a change to the released claims. The [two tables](README.md#programme-ii--certificate-groups) now keep C1–C8, T00–T20 and their 26 relations certified within the original domains. Additional work has its own entries. The original diagram, caption, proofs, theorem maps and manuscript sources are unchanged. No application gains certification from a matching equation number.

| New group | Paper 1 v5 reference | What the earlier result leaves open |
|---|---|---|
| [T21](CONTRACTS.md#t21) | Eqs. (16), (40), (64), (I10) | Sum the neighbouring modes of a finite sky and treat low ranks. The individual T04 and T09 tests are inputs. |
| [T22](CONTRACTS.md#t22) | Eqs. (15)–(16), (36)–(40) | Project the supplied Thomson kernel and control the gain, density and velocity terms. |
| [T23](CONTRACTS.md#t23) | App. G, Tab. IV | Extend the T20 background to time and energy with explicit uniform bounds. |
| [T24](CONTRACTS.md#t24) | Eqs. (H1)–(H4) | Compare two source distances using T14 with the same observer prescription. |
| [T25](CONTRACTS.md#t25) | Eq. (H5), Sec. VII | Establish when one remapping suffices and test failure for distributed sources. Retain coherent power. |
| [T26](CONTRACTS.md#t26) | Eqs. (I1)–(I2) | Derive the operator law on arbitrary fields before specialising to the selected ray of T10. |
| [T27](CONTRACTS.md#t27) | Eqs. (I3)–(I4) | Derive the D³ transport factor from the D⁴ brightness transformation and the change of parameter. |
| [T28](CONTRACTS.md#t28) | Eqs. (I5)–(I10) | Compare both lifts at first order and project at fixed rank using T21. |

**Scope.** All eight [new groups](evidence/programme-ii/v1.2.5-groups.csv) are OPEN. C9 requires T26–T28 and uses T21 through T28. C10 requires T24–T25. C2 and C4 retain their original conclusions. No further primary claim is required by this allocation. The [proof order](PROOF-ORDER.md) assigns 24 of the 40 proposed modules to these groups. The remaining 16, including the aligned and statistical work, stay in the plan until their group boundaries are agreed. All 232 outstanding evidence rows remain in the comparison record.

**Checks.** The [register check](scripts/export_register.py) reads the original 563 names from the released type evidence. A canonical SHA-256 comparison covers their theorem rows, types, axiom sets, claim and group indices and the 26 links. The full active set must agree with the source declarations, both theorem maps and both print commands. Every additional export needs its own [v5 link](evidence/programme-ii/v1.2.5-links.csv), module, claim, manuscript digest and label correspondence. The compiled checks compare all printed types and transitive axioms with the allowed evidence and replay the original dependency table on its original domain.

The [temporary extension test](scripts/test-export-register.py) accepted a synthetic 564th record in memory and rejected 16 inconsistent variants covering names, imports, print commands, group and claim assignment, edition anchors, types and axioms. There are still 563 active declarations. The [reference test](scripts/test-proof-order.py) verifies exact correspondence of the inherited numbered anchors, both claim tables and the new group dependencies. No new Lean proof or release accompanies this review.

**Previous build and rendering.** The [final v2.0.43 run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51969505633) at [34b0f11b](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/34b0f11bd86c9374ca674f2e9fe310334d19fad6) restored 581 files. Its [source archive in the build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51969505633/artifacts/17921205659) matched the independently assembled ZIP with SHA-256 `a277fa8dadf56d6eda54f169c3a313cd90f9fb5ec33f2571c00fcd7248f3ab20`. All 563 printed types and axiom sets agreed. GitHub rendered 165 expressions in the repaired contracts, 192 in the README and 1,065 in the audit, including the 103 displays through the final Programme I review.

## Paper 1 editions and accepted proof order

**v2.0.43 · Step 5 accepted.** The [inventory](PROOF-ORDER.md#claim-inventory) and [contracts](CONTRACTS.md#accepted-step-5-scope) define the scope of Programme II. The [README](README.md#programme-ii--primary-claims) now gives the v5 claims, the next objectives, the physical arguments and the [v5 group map](README.md#programme-ii--certificate-groups). C1–C8 retain their released v4 certification. Their extended v5 questions have partial evidence. C9 and C10 are open. The v4 diagram and caption are unchanged.

**How to read the references.** Programme I covers Paper 1, arXiv v4 (manuscript v1.1.6). Programme II covers Paper 1, arXiv v5 (manuscript v1.2.5). In the comparisons below, unqualified Paper 1 references follow the v5 reading. The independent v4 review and Programme I history use v4. V4- and V5- identify observations. References to other papers retain those papers’ numbering. [Convention](VERSION_POLICY.md#paper-1-references) · [Equations](evidence/programme-ii/equations.csv) · [Labels](evidence/programme-ii/labels.csv)

| v4 · v1.1.6 | v5 · v1.2.5 | Evidence boundary |
|---|---|---|
| Eq. (40) | Eq. (40) | The upper velocity weight changes from the limiting 1/2 to the finite coefficient, 5/11 at rank four. The retained temperature convention still matters. |
| Eqs. (41)–(51) and (86) | Eqs. (J1)–(J12) | The aligned calculation moves to an appendix. Control of the amplitudes and damping remains necessary. |
| Eqs. (52)–(85) | Eqs. (41)–(74) | The scalar connection is v4 Eq. (61), now v5 Eq. (50). The earlier v4 Eq. (50) is v5 Eq. (J10). |
| Eqs. (87)–(91) | Eqs. (75)–(79) | Check the statistical assumptions and the fixed-rank limit separately. |
| Sec. V H | Sec. V G | Follow the label for the residual terms, including the revised qualifications in v5 App. G. |
| No numbered counterpart | Eqs. (H1)–(H5) and (I1)–(I10) | The two new numbered sequences have earlier ingredients in T14 and T10. Neither earlier theorem establishes the new conclusion. |

**Checks and next obligation.** The correspondence spans all 101 v4 and 116 v5 numbered rows. Equal numbers do not guarantee equal statements. The cross-edition check reads the published tables against both inventories and the 26 original claim links. It rejected 61 changes in a separate trial, including each omitted group row in either edition, each broken claim link and nine changes to edition or anchor information. The [v2.0.42 build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51965984561) preserves the 563 declarations. This checkpoint changes documentation and its checks only. The [next task](NEXT.md#future-situation) is to validate the retained subset and active theorem register before the first new export.

**Reproduction and rendering.** The [v2.0.43 edition check](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51969297340) at [8c1504e8](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/8c1504e8bf9107e29a9f80b2a6bf9c622af188b1) uses 581 files. The independently reconstructed source ZIP has SHA-256 `7f95acfa32ac869329a7b3a3bf2f0bc35c8ae1487036c6f570d643d1ed0b251b`. All 29 local checks passed after extraction, including the checks against both frozen manuscripts. GitHub rendered 192 mathematical expressions in the README and 1,065 in this audit, including all 103 displays through the final Programme I review. In the v5 contract for Eqs. (J9)–(J11), Markdown treated two subscript stars as emphasis. The documentation follow-up protects the three occurrences of the emission scale factor. It changes only CONTRACTS.md, AUDIT.md and NEXT.md. The source ZIP for the follow-up has its own commit identity and digest.

## Proof order across editions

**v2.0.42 · Step 5 proposal.** [Claim inventory and proof contracts](PROOF-ORDER.md) · [Outstanding comparisons](evidence/programme-ii/gap-routing.csv) · [Test](scripts/test-proof-order.py). This review groups the missing implications in the [Step 4 comparison](#step-4-reconciliation). No comparison changes status. The two frozen manuscripts, 563 declarations and all edition mappings are unchanged.

### What transfers

Read the [26 original links](evidence/programme-ii/v1.1.6-groups.csv) against the actual claims. Of these, 22 are direct. The aligned residual in T16 tests coefficients for C2. The point mass in T15 fixes normalisation for C4. T20 consumes T03 for general shear and T10 for the endpoint variation in C8. These four links give no general transport identity, distributed remapping theorem or tensor evolution. Keep both compiled uses and their original claim assignments.

The proposed inventory extends C1 to the retained scattering terms and aligned estimates on their respective domains. C5 needs a time-dependent background and uniform estimates before the revised exhaustion claim can transfer. For C3 and C8 the scalar restriction matters. Injectivity of a Hessian map alone says nothing about whether its image contains transverse modes. Contracting its trace-free Fourier symbol with the wavevector gives $`-2|k|^2 k_j/3`$ on a unit scalar amplitude. This excludes a nonzero transverse image for a nonzero flat mode. A harmonic quadratic with constant trace-free Hessian shows why that domain matters. For C6 and C7 distinguish vanishing odd moments from independence. Two identical symmetric random signs have zero cubic products but unit cross moment. The independence argument cannot be used for that pair.

**Two proposed additions.** C9 asks for the operator identity on arbitrary test functions. A nonzero residual detects the energy factor, whereas two zero residuals cannot. Use a common incoming surface and physical endpoints only for the consequence about solutions. C10 asks when a common deflection can be taken outside an integral. Common shifts on source support suffice. The continuous example in [App. H](#source-distance-and-remapping-across-editions) disproves universal equality. At a unit real mode an error of ±ε changes the power by $`\pm2\varepsilon+\varepsilon^2`$. Thus the geometrical ratios cannot fix the sign. Both labels remain provisional pending review.

### From the evidence to the order

The 232 outstanding records collapse to 146 distinct triples of the two edition keys and classification. These comprise 49 revised, 16 new and 81 unresolved comparisons. The new table links to the original records, including multiple witnesses for one comparison. Of these comparisons 115 require proposed proofs, 106 require explicit inputs, 80 carry scope restrictions and 13 call for source checks. The columns overlap. The 31 without a proposed proof remain visible. In particular the V5-064 attribution to Eq. (71) of astro-ph/9808163 requires a citation correction in a subsequent manuscript edition. The denominator in the angular test is unaffected.

The [proposed order](PROOF-ORDER.md#reading-the-order) has 40 modules and 42 direct dependencies between them. The finite test feeds both the collision and boost branches. Neither branch assumes the other. The source integral and the change of threading can be checked separately. Matter growth is used only in its aligned specialisation. The final comparison brings in the scalar and statistical restrictions. A physical input in a row remains a hypothesis even when all its proposed lemmas have been proved.

### First finite projection

Use a common orthonormal basis indexed by Fin 3 in the real rest space, a vector v, a finite set of incoming ranks and an arbitrary PSTF test U of rank ℓ ≥ 2. Each input is PSTF in that basis. Missing neighbours contribute zero. On the unit sphere write w = v·e and $`g=(v-we)\cdot\partial_e`$. Use the same real weights a and d for every term. Let R be the pairing of U with the PSTF lift of the lower input by v, and C its pairing with the contraction of the upper input by v. The proposed finite test is

```math
\mathrm{Test}_U\big[(aw+dg)F\big]
=\big[a-d(\ell-1)\big]R
 +\frac{(\ell+1)\big[a+d(\ell+2)\big]}{2\ell+3}C .
```

In [AccelerationHierarchy.lean](CMBLean/AccelerationHierarchy.lean) apply `acceleration_raised_mode_test` at m = ℓ−2 and `acceleration_contracted_mode_test` at m = ℓ. Their common input rank is written m+1 in the printed types. For every other positive input use `acceleration_other_mode_test` with both target inequalities. This last support result is linked through T09. The monopole has zero angular derivative and its product with w is pure dipole. Use linearity of the finite sum. A statement about an infinite sky would need a separate tail estimate.

For v5 Eq. (40), a = 1 and d = 0. At ℓ > 3 the lower coefficient is one. The upper coefficient is positive and its deficit from one half is

```math
\frac12-\frac{\ell+1}{2\ell+3}=\frac{1}{4\ell+6}.
```

This proves boundedness and gives the limit at the coefficient level. At four the upper coefficient is 5/11. A collision source still needs the kernel, transformation to the baryon frame, the density expansion and the temperature convention. For the App. I use, at two the angular coefficient is 12/7 and the bolometric coefficient vanishes. At three the latter is 4/9, so the zero at two cannot justify truncation.

**Independent test.** Take the polar axis along v with unit length. For associated Legendre order m remove the common phase and factor $`(1-x^2)^{m/2}`$. Generate the remaining polynomials by Rodrigues' formula. On a monomial of degree k the reduced operator gives $`dkx^{k-1}+[a-d(k+m)]x^{k+1}`$. Decompose by descending degree. In this basis R carries the factor $`(\ell-m)/(2\ell-1)`$ and C the factor $`(\ell+1+m)/(\ell+1)`$. Test orders zero through four, every admissible single input through degree 13 and alternating rational mixtures. Use weights (1,0), (0,1), (−4,1) and (2/3,−5/7). All 2,080 exact projections agreed. These checks include the dipole and monopole separately. The quantified finite-sum identity still awaits Lean.

**Negative checks.** In temporary copies the validator rejected 1,022 changes to the routing table, 160 to the order and 26 to the claim links. Each routing row was deleted, duplicated, detached from its records, given an invalid edition key, assigned an unknown module, given a different test or stripped of all actions. Each module was removed, repeated, made dependent on itself or assigned an unknown group. Each released group link was individually omitted from the proposed table.

**Decision pending.** Review the eight extensions and the two candidate boundaries together with the order. Acceptance triggers the four README changes under [§11](VERSION_POLICY.md#programme-ii-in-the-readme). Before the first export, validate preservation of the released subset and full coverage of the extended active set, including rejection of mutations to names, types, axiom sets, mappings and edition anchors. The released diagram remains unchanged.

**Cartesian check.** Take q and b from the permutations of (1,i,0) in order 012, 021, 102, 120, 201, 210. Both bilinear squares vanish. For test index h use b at h and q at (n+ℓ+2h) modulo six. Sum powers of q·e from n = 0 to 11 with amplitudes (−1)ⁿ(n+1)/(n+2). Test against the ℓth power of b·e for ℓ from 2 to 9, v in {(1,2,−1), (2,−1,3), (−2,−3,1)} and weights (1,0), (0,1), (−4,1) or (2,−3). Differentiate the powers, subtract the radial part and average Cartesian monomials on the sphere. With the pairing factor ℓ!/(2ℓ+1)!! all 1,152 real and imaginary components agreed exactly, 1,146 nonzero.

**Rendering.** Two GitHub loads failed on the last 26 inline expressions despite 1,457 local passes. The revision sets 392 short quantities directly in Unicode. All substitutions agree with the originals. All 1,065 remaining expressions passed after Markdown parsing, including 103 unchanged displays.

**Reproduction at v2.0.42.** [Run 51964610476](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51964610476) at [b5a2ae29](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/b5a2ae29270c7258999e45e51676fc1a777430cd) restored 581 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 27 test scripts passed. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51964610476/artifacts/17919445211) contains the source ZIP for that commit with SHA-256 `bfe562968106d7d976453d6b5ca9b7b1bc67dbfb3c000c55ace8fb9533df7582`. An independent reconstruction matched. Evidence SHA-256 `a7d52585dfa56ea7ebdd15991086abd5d1ba7d10af1a4b5fd25fe30caaf96f59`. Compiled references `c5d9933e28e26e743b13e0279bc42b738649ae1d130fb782a9ca6ae9134f5926`. Both frozen editions passed all three manifests. Only the audit and handoff changed afterwards.

## Collisionless transport across editions

**v2.0.41 · v5 App. I and completion of Step 4.** The [revised reading](evidence/programme-ii/v1.2.5-claims.csv) covers V5-201–213 at lines 2248–2376. The [earlier reading](evidence/programme-ii/v1.1.6-claims.csv) gives the phase-space argument after v4 Eq. (9), v4 Secs. V C and VI B, and v4 App. D. All ten [App. I displays](evidence/programme-ii/equations.csv) are new as numbered rows. v5 Eq. (I10) repeats the angular operator of v4 Eq. (75), now v5 Eq. (64), with a restriction on the input. The comparison retains the three earlier relations at V5-201 and two at V5-202.

### One shell and a common receiver

**v5 Eqs. (I1)–(I2), V5-201–203.** Work on an overlap of smooth local descriptions of the future null shell with zero momentum removed. For a unit future timelike field u, the inverse of p = E(u+e) is $`E=-p\cdot u>0`$ and e = p/E−u. The null condition gives a unit spatial direction. The [photon split](CMBLean/PhotonBoost.lean) and [reconstruction](CMBLean/FixedEndpoint.lean) supply the eventwise algebra. Smooth changes of direction charts and the lifted spray remain to be formalised.

Let $`\phi=q_N^{-1}\circ q_C`$, $`Uf=f\circ\phi`$ and $`D=E_C/(U E_N)`$. Differentiate $`q_N\circ\phi=q_C`$ along the pulled-back affine spray. Invertibility of the tangent map gives

```math
d\phi\,\mathcal X_C=\mathcal X_N\circ\phi,\qquad
\mathcal X_C(Uf)=U(\mathcal X_N f),\qquad
\mathcal L_C(Uf)=D^{-1}U(\mathcal L_N f).
```

The last equality divides by the CDM energy. Even a perfect match of homogeneous solutions cannot distinguish this factor from one. A nonzero residual can.

For collisionless solutions the difference along a common characteristic has zero derivative. It vanishes at emission if the physical incoming values agree. Restrict the domain to rays of a unique flow with a specified transverse incoming intersection. A tangential initial surface need not determine a solution. Multiple paths to a spatial point require their momentum labels. [T10](CMBLean/FixedEndpoint.lean) compares supplied traces on selected rays. With finite energy moments and the same physical receiver basis, equality extends to brightness and well-defined multipole tests. Existence of the flow and the intersection rule remain inputs. Changing the receiver changes the question.

### The two Doppler powers

**v5 Eqs. (I3)–(I4), V5-204–205.** By the [energy rate](CMBLean/PhotonEnergyRate.lean), the affine log-energy derivative is −EZ in each description. Subtract the two and divide by the CDM energy. D depends on position and direction alone, so its vertical energy derivative vanishes. Writing U₀ for the directional pullback gives

```math
\mathcal T_C\log D=-Z_C+D^{-1}U_0 Z_N,\qquad
\mathcal T_C(U_0 P)=D^{-1}U_0(\mathcal T_N P).
```

The second relation uses (I2) on energy-independent tests P. The third moment gains three powers from the energy and one from the measure. For transport, integrate the redshift derivative by parts with vanishing E⁴ f at both ends, finite moments and domination for the streaming derivative. This yields $`\mathcal H_i=\mathcal T_i+4Z_i`$. The product rule then gives

```math
\begin{aligned}
\mathcal H_C(D^4 U_0 P)
&=D^4\{\mathcal T_C(U_0P)+4(\mathcal T_C\log D+Z_C)U_0P\}\\
&=D^3 U_0(\mathcal H_N P).
\end{aligned}
```

[Energy integration](CMBLean/BolometricEnergy.lean) and the [brightness equation](CMBLean/BrightnessLiouville.lean) supply separate ingredients. The [event boost](CONTRACTS.md#t07--fourth-power-brightness-boost) alone supplies no streaming identity.

### Variation of the streaming operator

**v5 Eq. (I5), V5-206.** At fixed direction labels the inverse angular map gives +g. Scale the tilt by a parameter about zero. The first derivatives of the two weighted pullbacks in (I4) are A = g−4w and A+w. Thus $`\delta\mathcal H+\mathcal H_N A=(A+w)\mathcal H_N`$, or

```math
\delta\mathcal H=[g-4w,\mathcal H_N]+w\mathcal H_N,\qquad [A,B]=AB-BA .
```

Velocity varies along the ray. The commutator differentiates its coefficients. The last term comes from energy normalisation and survives on general tests.

**v5 Eqs. (I6)–(I8), V5-207–210.** The horizontal lift transports e with vanishing projected derivative, including the spatial connection. At the FLRW member, X = u+e, $`\nabla_Xu=He`$ and orthogonality gives $`\nabla_Xe=Hu`$, hence $`\nabla_XX=HX`$. The direction variation is −v+wX. Its derivative contributes $`-P\nabla_Xv`$ on the original screen P. The variation of the rest projector acting on Hu contributes −HPv since the timelike norm is −1. This is the [moving-projector term](CMBLean/MovingScreen.lean) of Eqs. (D3)–(D5) per unit Newtonian energy.

Put $`\Delta K=P(\nabla_X v+Hv)`$. The same momentum gives $`X_N=D X_C`$. The base and screen components therefore give the following pushforwards through first order, with the two screens identified at background order.

```math
\begin{aligned}
\mathcal F_*\mathcal S_N &=D\mathcal S_C-\Delta K\cdot\partial_{e_C},\\
\mathcal F_*\mathcal T_N &=D\mathcal S_C-(\Delta K+K_{N\perp})\cdot\partial_{e_C}
=D\mathcal T_C .
\end{aligned}
```

The Jacobian correction on the Newtonian vertical rate and the correction from D multiplying the CDM rate are products of first-order quantities. Adding the expansion term twice spoils the equality. T08 proves the rate variation for supplied families. Constructing the horizontal family and controlling the pushforward remainder are separate obligations.

**v5 Eq. (I9), V5-211.** Substitute D = 1−w to first order in (I3) with background redshift H. This gives $`\Delta Z=X(w)+Hw`$. The background derivative of e pairs to zero with v, leaving the temporal derivative contracted with e and the spatial gradient contracted twice with e. A constant longitudinal tilt still contributes Hw. A first derivative alone yields a little-o remainder. A uniform local bound on the second variation suffices for a quadratic coefficient error at fixed rank. No rank-uniform estimate or complete second-order low-rank evolution follows.

### Adjacent multipoles and the rank cutoff

**v5 Eq. (I10) and lines 2368–2376, V5-212–213.** For finite three-dimensional PSTF expansions use the [raised and contracted tests](CMBLean/AccelerationHierarchy.lean) at indices ℓ−2 and ℓ. For multiplication by aw and angular differentiation dg the weights at target rank ℓ ≥ 2 are

```math
a-d(\ell-1),\qquad
\frac{(\ell+1)[a+d(\ell+2)]}{2\ell+3}.
```

| Action | Lower input | Upper input | Upper at rank two |
|---|---:|---:|---:|
| Angular, (0,1) | −(ℓ − 1) | $`(\ell+1)(\ell+2)/(2\ell+3)`$ | 12/7 |
| Brightness, (−4,1) | −(ℓ + 3) | $`(\ell+1)(\ell-2)/(2\ell+3)`$ | 0 |

The [finite relabelling proof](CMBLean/MultipoleRelabelling.lean) uses the angular row. The common-label temperature dipole shifts by −v and the angular quadrupole contraction at target rank one carries 6/5. Keep the Newtonian inputs in (I10). Substituting the CDM dipole at rank two adds $`v_{\langle a}v_{b\rangle}`$, consistent with the revised qualification after Eq. (64). The earlier permission to use either threading at lines 2070–2089 cannot be extended to the full quadratic quadrupole. The brightness row concerns the unnormalised moment. A temperature contrast requires the directional mean and reference variation.

For a cutoff at three, take a pure rank-four input with nonzero velocity contraction. Projecting first removes it. Boosting first leaves a rank-three coefficient of 20/9 for the angular part and 4/9 for brightness. The rank-two zero therefore gives no general closure. Infinite expansions also need convergence of the differentiated series.

### Step 4 reconciliation

The [ledger](evidence/programme-ii/coverage.csv) adds 26 comparisons in 53 rows. Twelve are remapped within scope, nine are conditional and five are new. The 48 references reuse 39 declarations across T00, T03, T04 and T06–T10. Five new relations have no earlier key. None of the earlier links is counted again.

All 164 earlier and 229 revised observations occur as primary keys in their respective editions. The 404 comparisons comprise 135 inherited, 90 remapped, 49 strengthened or revised, 16 new, 81 unresolved and 33 contextual relations. Split and merged statements account for multiple comparisons at one observation. The 1,303 rows include 1,127 original links, 60 references and 116 rows without a declaration. All 26 [claim-to-group witnesses](evidence/programme-ii/v1.1.6-groups.csv) remain traceable, including the four indirect relations in the [export review](#reconciliation-of-exports-and-claim-links).

| Revised observations counted once | Count |
|---|---:|
| Evidence within scope and no conditional or open relation | 100 |
| Both evidence within scope and a conditional or open relation | 68 |
| Conditional or open relation without evidence within scope | 59 |
| Context only, V5-030 and V5-183 | 2 |

The 127 observations with outstanding questions include all thirteen in App. I. These counts describe relations to the existing evidence. Several gaps can share one proof obligation. Step 5 must first separate missing mathematics from physical inputs, scope restrictions and citation issues, then specify the weakest additional statements and their dependencies. C9 and C10 remain provisional.

**Checks.** The [comparison tests](scripts/test-coverage.py) ran 160 positive-energy chart and brightness cases. For a boost of rapidity β along one axis use the direction cosine μ and $`D=\cosh\beta-\mu\sinh\beta`$. The invariant x−μt tests common data. The field $`t+2x+\mu^2+E^3`$ detects an incorrect normalisation, and an exponential energy profile tests the two moment powers. Of 90 operator variations, 80 detected a reversed commutator and 48 detected omission of the normalisation term. The 96 lift variations include 32 cases sensitive to freezing the projector. Descending polynomial decomposition checked 510 angular coefficients through input rank 16. These finite tests do not certify the operator statements.

**Negative tests.** The first source-mutation pass stopped on a search phrase spanning a line break. After shortening the phrase, all six changes to the earlier copy and fifteen to the revised copy were rejected. The ledger accepted reversed order and rejected 682 targeted changes. A separate pass rejected each deletion and duplication, 1,187 role changes and three mutations per conditional or open row, 4,489 checks in all. These include cases already in the targeted pass.

**Independent checks.** For a flat FLRW test take exponential expansion with H = 0, 0.3 or 1 and scale factor one at time zero. Use five unit directions, the three positive coordinate axes, (2,−1,2)/3 and (−2,1,2)/3. Take velocities (0,0,0), (0.2,0,0), (−0.3,0.25,0.1) and (0.3,0.4,−0.2) with derivatives along the ray (0,0,0), (0.1,0.2,−0.1) and (−0.2,0.1,0.3). Use a linear velocity profile in time. Along the ray from the origin evaluate the Newtonian distribution with amplitude $`3+2t+(0.3,-0.2,0.4)\cdot x+n_1^2`$ multiplying $`e^{-E_N}`$, where n is the constant Newtonian direction. Boost the photon into the moving frame and invert the boost at each quadrature energy. Compute the CDM redshift separately by contracting the covariant observer gradient with the normalised null tangent twice.

A 128-point Gauss–Legendre rule on [0,100] and fourth-order centred differences of step 0.001 gave relative errors below 10⁻¹³ for the brightness and 10⁻¹¹ for the transported residual in all 180 cases. The absolute log-rate error was below 10⁻¹². For a further check of the angular projection use associated Legendre functions of orders 1–3 and input degrees from the order to 12. With a tilt along the polar axis, differentiate the polynomial representation by complex step 10⁻¹⁸ and project onto allowed degrees within two of the input using 96 Gauss–Legendre nodes. All 312 angular and modulated coefficients agreed with the associated Legendre recurrence to within 10⁻¹².

**Reproduction at v2.0.41.** [Run 51922833828](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51922833828) at [300bbfa4](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/300bbfa46eb46d3d893cb9296bde685a31026c5a) restored 578 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51922833828/artifacts/17903200757) contains the source ZIP for that commit with SHA-256 `64582a17eda2d98a9ad95603b801581cc4004b9c369668698be139e0e2dd4e7c`. Independent reconstructions in two workspaces gave that same source checksum. The evidence archive has SHA-256 `c3ba9b218eeb4b9b6287fe7c792970557cc6bf0fdeadfe66fdb658886ac81651`. The compiled reference digest is `c5d9933e28e26e743b13e0279bc42b738649ae1d130fb782a9ca6ae9134f5926`. The pinned editions passed all three manifests. The following documentation commit adds the verification record in AUDIT.md and NEXT.md.

## Source distance and remapping across editions

**v2.0.40 · v5 App. H, Eqs. (H1)–(H5) and Fig. 2.** The [eight observations V5-193–200](evidence/programme-ii/v1.2.5-claims.csv) cover lines 2165–2246, including the unnumbered footnote. The [earlier reading](evidence/programme-ii/v1.1.6-claims.csv) gives the displacement at V4-089, the two ratios in the caption at V4-090, the integral exchange at V4-101, the qualification about secondaries at V4-105, the primary potential at V4-124 and the two transverse coordinates at V4-159. [Eqs. (54), (56), (69) and (87)](evidence/programme-ii/equations.csv) become (43), (45), (58) and (75). The primary formula survives in Sec. VII. App. H extends the comparison to separate source distances.

### The observer in Eq. (H1)

Write r for lens distance, s for source distance and $b=\chi_\ast$ for last scattering, with 0 < s ≤ b. On the flat scalar Born ray put $`F(r,\theta)=(\Phi_A-\Phi_H)(r\theta,\eta_0-r)`$. The [scalar connection and normalisation](CONTRACTS.md#t11--conformal-spatial-connection) supply the transverse difference on the T13 domain. [T14](CMBLean/LineOfSight.lean) integrates the displacement with weight −(s−r). Dividing by s and differentiating the potential along the angular ray give the same sign. At positive r,

```math
K_s(r)=\frac1r-\frac1s,\qquad
-\nabla_\theta(K_s F)=-K_s r\,\nabla_\perp F
=-\left(1-\frac rs\right)\nabla_\perp F .
```

Here the transverse derivative acts on the spatial field before evaluation. The printed `lens_potential_direction` gives this chain rule at fixed r. The point-mass check in [App. F](#signed-bending-and-source-displacement-across-editions) tests normalisation away from the mass. Neither step justifies differentiating a divergent integral.

A nonzero constant C gives $`-C[\log(s/\epsilon)-1+\epsilon/s]`$ with a lower cutoff ε. Its deflection vanishes even though its absolute potential has no finite limit. One sufficient prescription is to choose a fixed direction θ₀ and use

```math
\widehat\psi_s(\theta)=-\int_0^s K_s(r)
       [F(r,\theta)-F(r,\theta_0)]\,dr .
```

Assume measurability in r and continuous spatial differentiability on the rays through a convex angular neighbourhood containing both directions. Let the transverse gradient there be bounded by an integrable function M of r on (0,b). The mean value bound on the difference is $`r M(r)|\theta-\theta_0|`$. Multiplication by the kernel leaves at most $`M(r)|\theta-\theta_0|`$. The angular derivative of the weighted difference is bounded by M. Dominated convergence now gives the deflection, independent of the fixed reference. This defines angular differences for each screen. The unsubtracted integral requires separate convergence, for example absolute integrability of F/r near zero.

### Foreground, peak and first moment

Eq. (H2) sets $`W_s(r)=1-r/s`$ on [0,s] and zero for r > s. Its values at the observer and source are one and zero. The zero extension in `distributed_source_swap` excludes r = 0, which is immaterial to integration. It does not determine the point value there. Eq. (H3) compares the same lens on both screens. With x = s/b and 0 ≤ r < s,

```math
\frac{W_b(r)}{W_s(r)}
=\frac{s(b-r)}{b(s-r)}=x+\frac{1-x}{1-r/s}.
```

The ratio starts at one. For s < b it diverges as r approaches s from below. For coincident sources it is one throughout the open foreground. Division at the source is undefined in both cases. Between s and b only the farther screen receives a contribution.

The Fig. 2 inset integrates both kernels to s. The footnote at lines 2197–2209 introduces the first moment on that same interval.

| Integrand on [0,s] | Own screen | Last scattering | Far divided by own | At s = b/2 |
|---|---:|---:|---:|---:|
| Efficiency | s/2 | s(1−x/2) | 2−x | 3/2 |
| Distance times efficiency | s²/6 | s²(1/2 − x/3) | 3−2x | 2 |

Completing the square gives $`rW_s(r)=s/4-(r-s/2)^2/s`$. Evaluating Eq. (H3) at this nearer peak gives 2−x again. Integrating the distance-weighted curves gives the second row. Fig. 2 shows x = 0.2, 0.5, 0.8 and 1, and its inset uses the first row. No source statistics enter these ratios.

### Subtraction at fixed angle

Use the same ε on both rays before subtracting. The inverse lens distances cancel on [ε,s]. Provided F is integrable on [0,b] at the chosen angle, taking the limit gives Eq. (H4) even when the two separate potentials diverge.

```math
\begin{aligned}
\lim_{\epsilon\downarrow0}
  (\psi_b^\epsilon-\psi_s^\epsilon)
&=-\left(\frac1s-\frac1b\right)\int_0^s F\,dr\\
&\quad-\int_s^b\left(\frac1r-\frac1b\right)F\,dr .
\end{aligned}
```

For a constant C this is −C log(b/s). For $`F=c(\theta)r^p`$ with p > 0 it is $`-c(\theta)(b^p-s^p)/[p(p+1)]`$. The first coefficient in Eq. (H4) is constant along the ray, but the foreground integral can vary across the sky. Both terms vanish at s = b. Subtracting the fixed reference direction instead gives the right side at θ minus the same expression at θ₀. Confusing these conventions loses an angle-independent offset.

**Power at fixed geometry.** Take one flat angular coordinate and F = u rθ. The shift for distance t is −ut/2. For a unit Fourier mode on two planes with real coherent amplitudes A and B, the common-screen power minus the individually shifted power is

```math
|(A+B)e^{-iub/2}|^2-
|Ae^{-ius/2}+Be^{-iub/2}|^2
=2AB\left[1-\cos\left(\frac{u(b-s)}{2}\right)\right].
```

Reversing B reverses every nonzero difference with the same lens. A common random phase leaves this example unchanged. Equal phases after transport or a vanishing cross term give zero. This mode calculation rules out a sign inference from geometry alone. A prediction for the CMB spectrum requires the joint statistics of the sources and lenses.

### When the two operations agree

In Eq. (H5) fix the observed direction. If both evaluations are integrable and the angular maps agree for almost every contributing distance with respect to the source measure, the integrands agree there. This covers a primary shell represented by a point mass at b. For a finite shell the absolute difference is bounded by the integral of $`L(s)|\alpha_s-\alpha_b|`$ when the angular source has Lipschitz bound L along the two evaluations. A narrow shell needs control of that bound and of the deflection variation.

For the [continuous test](CONTRACTS.md#sequential-lean-work-after-reconciliation) take $`F=u r^2\theta^2/2`$ and $`S(s,\theta)=\theta`$. Direct integration of Eq. (H1) gives $`\psi_s=-u s^2\theta^2/12`$ and $`\alpha_s=-u s^2\theta/6`$. With the individually remapped integral first,

```math
\int_0^b(\theta+\alpha_s)\,ds-b(\theta+\alpha_b)
=-\frac{u\theta b^3}{18}+\frac{u\theta b^3}{6}
=\frac{u\theta b^3}{9}.
```

This vanishes for zero field or at θ = 0 and otherwise differs from zero for b > 0. For two atoms of weights 2 and −1 at s and b the difference is $`u\theta(b^2-s^2)/3`$. For a uniform probability density on [s,b] its magnitude is bounded by $`|u\theta|b(b-s)/3`$. The thin-shell limit therefore follows directly in this example. Fubini in T14 exchanges the order of two integrations while preserving the source-dependent kernel. Replacing that kernel by a common remapping changes what is integrated.

### App. H evidence and open obligations

The [ledger](evidence/programme-ii/coverage.csv) adds 13 comparisons in 16 rows. Four comparisons reuse T14 results within their hypotheses, four require further conditions and five remain open. The 12 roles beginning with `reference/` cite existing links with the original role and printed scope. They add zero links to the 1,127 already reviewed. A dash in the earlier key marks the new peak and moment comparison or the split potential formula. Earlier supporting passages remain indexed. Rows without a declaration carry no claim of formal coverage.

The [tests](scripts/test-coverage.py) check 288 foreground cases, 384 common cutoffs, 60 triangular integrals, 144 two-plane and finite-width cases and 15 Fourier power differences. They include the 36 continuous remapping cases and the zero-field control. The comparison still requires Lean statements for the observer prescription, pointwise support at zero, the ratios and first moments, the common-cutoff split, the power counterexample and the two directions of the remapping comparison. The [earlier inset checks](scripts/test-efficiency.py) remain separate. C10 is provisional.

**Negative tests.** An initial test accepted a change to the v4 Tab. IV qualification because it checked only the presence of secondaries. The revised check requires the statement that each has its own efficiency. It rejected all 13 changes to the two source copies, including the footnote ratios, behind-source support and the sign in Eq. (H4). The ledger check accepted reversed row order and rejected 203 changes to rows or their antecedents, including lost source keys, missing original witnesses and unsupported changes in scope.

A separate pass over all 1,250 rows rejected every single deletion and duplication, all 1,139 changes of role (1,127 original and 12 cross-referenced), and all three changes at each of the 210 conditional or open rows (unconditional transfer, missing argument or missing test). These 4,269 checks overlap the targeted tests above.

**Independent checks.** Take $`F=1+e^{-r}\sin(r\theta)`$. Evaluate the reference-subtracted integral with 96-point Gauss–Legendre quadrature and differentiate by a fourth-order centred difference of step 0.0002. For z = −1 + iθ the exact gradient is $`-\Re[(e^{zs}-1-zs)/(sz^2)]`$. Use b in {0.5, 1, 3, 8}, x in {0.05, 0.2, 0.5, 0.8, 1}, θ in {−2, −0.25, 0, 0.5, 3} and θ₀ in {−1, 0, 1}. Across these 300 cases the maximum absolute gradient error was below 2 × 10⁻¹². The direct difference between the two regularised screens agreed with Eq. (H4) evaluated at θ minus its value at θ₀ to within 5 × 10⁻¹⁴.

For the power check, sample two real cosines on 1,024 equally spaced angles in [0,2π) at distances 1 and 2. Take amplitudes 2 and 2B with B in {−2, −1, 0, 1, 2}, common phase in {0, 0.5, π/2}, frequency n in {1, 3, 7, 31} and u in {0, 1, 2}. Normalise the discrete Fourier transform by the sample count. The excess of common over individual power at positive frequency n agreed with $`2B[1-\cos(nu/2)]`$ within 10⁻¹³ in all 180 cases.

**Reproduction at v2.0.40.** [Run 51919331383](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51919331383) at [3d905e83](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/3d905e8305449d7a8c508d9ac4cd2a437c509c06) restored 578 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51919331383/artifacts/17901222711) contains the source ZIP for that commit with SHA-256 `39ea97c72938208c1532196ddd4aea7f1da362ae59545c3cfec425c001bb6ba8`. An independent reconstruction gave the same checksum. The evidence archive has SHA-256 `7f2c427dc98fc9b484d8617cddbf018dc1d673f6f6a5f498d2f16ac6f96c3383`. The compiled reference digest is `c5d9933e28e26e743b13e0279bc42b738649ae1d130fb782a9ca6ae9134f5926`. The source checks covered both frozen editions and all three manifests. The GitHub preview rendered all 1,406 expressions, including 95 displays, through the last equation of Programme I. The four expressions in the independent checks above bring the total to 1,410 in the documentation commit. The Lean sources and tests are unchanged.

## Emission and observer maps across editions

**v2.0.39 · v5 App. G and Tab. IV.** The [comparison](evidence/programme-ii/coverage.csv) matches [V4-158–164](evidence/programme-ii/v1.1.6-claims.csv) to [V5-187–192](evidence/programme-ii/v1.2.5-claims.csv). The v4 table at lines 2948–3054 counted primary and secondary lensing separately. The revised text at lines 2113–2163 and `tables/enumeration.tex` combine them and move the final three qualifications into the prose. v4 Sec. V H becomes v5 Sec. V G. The [label index](evidence/programme-ii/labels.csv) locates both tables. App. G has no numbered equations.

### What the six rows count

Fix a ray and the physical endpoints. Three spatial coordinates, a unit direction with two tangent coordinates and one positive energy specify the emission arguments. The observer contributes three independent components of velocity before the ray constraints are imposed. The [fixed-endpoint comparison](CMBLean/FixedEndpoint.lean) compares two descriptions of the same photon. A change of physical receiver is a separate variation.

| Revised row | Earlier row | [T20](CMBLean/SkyObservation.lean) axes | Action on the first-order field | Rank dependence at fixed shift |
|---|---|---|---|---|
| Transverse position | 1 and 2 | 0, 1 | Spatial gradient at each source | Can grow with observed rank |
| Radial position | 3 | 2 | Time delay and displacement of the emitting surface | Requires uniform radial control |
| Emission direction | 4 | 3, 4 | Intrinsic angular derivative at fixed position | Bounded with the stated local amplitudes |
| Fractional energy | 5 | 5 | $`E\partial_E f^{(1)}`$ before integration | Requires control in the chosen observable |
| Transverse receiver velocity | 6 | 6, 7 | Angular derivative at the receiver | Can grow with observed rank |
| Longitudinal receiver velocity | 7 | 8 | Doppler modulation | Bounded for a bounded response |

The six rows account for 2 + 1 + 2 + 1 + 2 + 1 = 9 coordinates. The count applies to the first variation of this map. It supplies no general amplitude for non-aligned modes. The revised caption drops that inference and points to Tabs. I and II in place of the old convention column. The numerical TE cross contribution survives in Tab. II as an external estimate.

**Position and direction.** In v5 Eqs. (43)–(45), formerly v4 Eqs. (54)–(56), differentiating the source position along an angular variation gives $`-(s-r)\nabla_\perp\tau_E`$. The intrinsic derivative enters with a plus sign before integration and pairs with minus the accumulated direction change afterwards. For a source at *s* > 0 the [displacement](CMBLean/LineOfSight.lean) has the signed force weight −(s−r). Dividing by *s* gives efficiency (s−r)/s in front and zero behind. The same axes are used for each source. The exchange of integrals in v5 Eq. (58), formerly v4 Eq. (69), requires integrability on the foreground triangle and retains the source distance.

**Rank estimate.** Write $`S_\ell`$ for the contribution of axes 0, 1, 6 and 7. For a differentiable family, fixed point and shift *v*, and eventual bounds as in the [original review](#table-iv-and-the-nine-components), T20 gives

```math
\left|DF_\ell(x)[v]-S_\ell\right|
\le |v_2|R+3M(|v_3|+|v_4|)+|v_5|E_b+|v_8|L.
```

The quotient of the remainder by ℓ tends to zero. The two screen pairs can cancel. Neither their amplitude nor linear growth follows from the count. Along an intrinsic great circle, the odd part $`b\sin u+d\sin(2u)`$ has slope b+2d at zero. The bound is 3M if both amplitudes have modulus at most *M*. The local rank cut alone leaves amplitudes uncontrolled. Likewise $`\sin(m^2 x_\perp+m\chi)`$ has wave number ratio 1/m and radial slope *m* at the origin. At ℓ = m² this is sublinear but unbounded. Near transversality alone cannot establish the stated order-one delay estimate.

### Spectral and receiver responses

For a fractional change of the energy argument, the fourth row differentiates the spectrum. For an energy-independent shift the [bolometric identity](CMBLean/BolometricEnergy.lean) used at V4-037 and V5-045 gives, with the integrability and boundary assumptions of Eq. (20),

```math
\int_0^\infty E^4\partial_E f^{(1)}\,dE
=-4\int_0^\infty E^3 f^{(1)}\,dE.
```

On a finite band one must add the upper minus lower values of $`E^4f^{(1)}`$. To separate the two notions of bounded response, take the signed perturbation $`f_n(E)=e^{-E}\sin(n(E-1))`$ in dimensionless energy. At *E* = 1 its logarithmic-energy derivative is n/e. Its brightness moment is the imaginary part of $`6e^{-in}/(1-in)^4`$, which tends to zero. Thus even a uniformly bounded integrated moment cannot control a pointwise spectral slope. The [T20 bound](CMBLean/SkyObservation.lean) must be supplied for the quantity to which it is applied. Rees–Sciama and moving-lens potential gradients do not differentiate the fine angular pattern.

For $`d=v_R\cdot e`$ the [boost](CMBLean/PhotonBoost.lean) gives fractional photon energy change −d and projected label shift $`-Pv_R`$. If ρ is the derivative of the ratio of the old to the new reference temperature, the corresponding temperature contrast varies by $`(\rho-d)(1+\tau)`$. Returning to a [fixed angular label](CMBLean/MultipoleRelabelling.lean) adds $`+Pv_R\cdot\partial_e\tau`$. This distinguishes the dipole and modulation from the potentially enhanced term. v5 Eqs. (62)–(64), formerly v4 Eqs. (73)–(75), concern relabelling. Their angular truncation does not give the full quadratic boost.

### Background and perturbation order

Let λ count perturbation order. For a path $`\gamma(\lambda)=x+\lambda v+O(\lambda^2)`$ on the nine arguments, the quadratic coefficient of $`\lambda F(\gamma(\lambda))`$ is DF(x)[v]. The [retained map theorem](CMBLean/SkyObservation.lean) isolates this coefficient after subtracting intrinsic emission and the separately ordered collision source. A second-order deflection of a smooth linear sky contributes at cubic order.

V5-191 distinguishes $`\bar\tau=0`$ from a homogeneous isotropic distribution $`B(t,E)=\bar f(t,E)`$. The latter can change with emission time. Put z = (t,E) and write the two shifts as $a=(a_t,a_E)$ and $b=(b_t,b_E)$ with no factorial in the second coefficient. For twice continuously differentiable *B*,

```math
\begin{aligned}
B(z+\lambda a+\lambda^2 b)
&= B(z)+\lambda(B_t a_t+B_E a_E)\\
&\quad+\lambda^2\left(B_t b_t+B_E b_E
+\tfrac12 B_{tt}a_t^2+B_{tE}a_t a_E+\tfrac12 B_{EE}a_E^2\right)
+o(\lambda^2).
\end{aligned}
```

At fixed time and energy, transverse and angular derivatives vanish. Fixing time alone recovers the earlier energy derivative after converting a fractional shift to $`a_E=E v_5`$. This background calculation adds no coordinate to Tab. IV. For $`B=t^2+3tE+2E^2`$ at (1,3) the linear functional is $`11a_t+15a_E`$ and the quadratic coefficient is $`11b_t+15b_E+a_t^2+3a_t a_E+2a_E^2`$. The joint derivative and the Hessian remain outside the printed energy-only result.

### Scalar and tensor screen curls

The [direction rate](CMBLean/PhotonDirectionRate.lean) is $`-E K_\perp`$. The [shear operator](CMBLean/SkyShear.lean) accepts general PSTF shear. Neither the source of that shear nor the tensor connection introduces an additional map coordinate. The magnetic Weyl constraint in [App. E](#tensor-shear-and-intrinsic-curvature-across-editions) concerns a spatial tensor curl. Here the derivative is instead taken on the sky.

A twice differentiable scalar Born potential has zero angular curl by symmetry of its Hessian. For a tensor check use a flat background, a past ray with outward unit direction *n*, η = −r and $`\boldsymbol{x}=r\boldsymbol{n}`$. Set $`h_{xy}=h_{yx}=H(\eta-z)`$ with other components zero. This transverse trace-free cross wave is a test perturbation. With $`P=I-nn^{\mathsf T}`$, the tensor part of [Dai, Eq. (5)](https://arxiv.org/pdf/1311.3662v2#page=2) in these conventions is

```math
\alpha=P\left[\tfrac12 h(0)n-\frac1s\int_0^s h n\,dr
+\frac1{2s}\int_0^s(s-r)\nabla(h_{ij}n^in^j)\,dr\right].
```

Use angular coordinates $`n=(\sqrt{1-u^2-v^2},u,v)`$ near the positive *x* axis. At the centre, differentiating the *z* component along *u* gives $`\partial_u\alpha_z=-s^{-1}\int_0^s(s-r)H'(-r)\,dr`$. The other cross derivative is $`\partial_v\alpha_y=s^{-1}\int_0^s rH'(-r)\,dr`$. In this orientation,

```math
\partial_u\alpha_z-\partial_v\alpha_y=H(-s)-H(0).
```

A constant perturbation gives zero. A wave with unequal endpoint values can therefore give nonzero curl at Born order. This example checks the possibility in V5-192. It supplies neither a general tensor transfer function nor a polarisation calculation. The scalar post-Born example in the [earlier review](#table-iv-and-the-nine-components) changes the ray quadratically and acts on the linear sky cubically.

**Evidence and remaining work.** The [comparison tests](scripts/test-coverage.py) check 1,152 map variations, 81 time and energy paths, eight spectra, 30 finite bands, 162 receiver boosts and 36 scalar and 36 tensor screen curls. The [earlier tests](scripts/test-appendix-g.py) retain the independent checks of intrinsic slopes, radial counterexamples, loss of bounds and two-plane order. The 17 comparisons add 38 links to 26 distinct declarations. All 26 occur elsewhere in the comparison, so the total number of distinct declarations remains 357. All 1,127 links in the v1.1.6 register now have a comparison. The radial estimate and general screen-curl derivation remain open. The revised energy and background statements require the additional arguments above. No Lean declaration or certificate changes.

**Negative tests.** On disposable copies the checker rejected deletion or duplication of each of the 1,234 rows, changes of role for all 1,127 declaration links and 47 exchanges between comparisons for the same App. G observation. For each of the 201 open or conditional rows it rejected unconditional transfer and omission of the missing argument or next test. For all 42 added rows it also rejected changes to the assigned check or loss of either primary key from the supporting passages. Eleven changes to the source copies failed the table and scope tests, including reversal of the spectral sign and replacement of cubic by quadratic order.

**Independent checks.** For the cross wave take a cosine profile with angular frequencies 0, 0.2, 1, 3 and 5, phases 0, 0.2, 1.4 and π/2 and distances 0.1, 0.8, 1, 1.5 and 3. Integrate the linearised geodesic acceleration on the unperturbed ray, including the observer tetrad. A 96-point Gauss–Legendre rule and fourth-order centred angular differences with step 0.0001 reproduced the endpoint curl in all 100 cases to within 10⁻¹¹. Direct quadrature of both spectral moments on [0,64], with the same rule on panels of width 1/n for n = 1, 2, 4, 8, 16, 32, 64 and 128, agreed with the half-line values to within 10⁻¹³. These numerical checks supplement the polynomial and moment tests.

**Reproduction at v2.0.39.** [Run 51907561058](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51907561058) at [68ef4926](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/68ef4926f7c8c1b17fa4086a2f9bc1fa76494697) restored 578 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/51907561058/artifacts/17896667880) contains the source ZIP for that commit with SHA-256 `afd2b8698243384488995857cdc88790a28a5f4a4ac59015b384088e60d30883`. The independently reconstructed ZIP has the same digest. The evidence archive has SHA-256 `0c3fb3e722c624560db0a16c67c7dd7d9b263515a6f1a16154c0978824140202`. The compiled reference digest is `c5d9933e28e26e743b13e0279bc42b738649ae1d130fb782a9ca6ae9134f5926`. Both pinned editions passed the source checks against all three manifests. GitHub displayed all 1,373 mathematical expressions on the tested revision, including 89 displays across the two programmes.

## Signed bending and source displacement across editions

**v2.0.38**

**v5 App. F.** The [ledger](evidence/programme-ii/coverage.csv) compares V4-157 with V5-184–186. The older text refers to the sign convention of v4 Eq. (50), now v5 Eq. (J10). The revised text fixes the impact direction and gives the two derivatives and their common primitive. The final argument from the unweighted bend to the aligned operator is unchanged.

### Two signed contributions

Take *c* = 1, m = GM, *b* > 0 and $`R(z)=\sqrt{b^2+z^2}`$. The positive transverse direction points from the mass towards the unperturbed ray. In the static scalar weak-field example $`\Phi_A=-m/R`$ and $`\Phi_H=m/R`$. Identifying $`\Phi_C`$ with $`\Phi_H`$ uses the [scalar curvature hypotheses](CMBLean/CurvaturePotential.lean) of v5 Eq. (56). The opposite signs in v5 Eqs. (41) and (51), previously v4 Eqs. (52) and (62), give

```math
-\partial_b\Phi_A=+\partial_b\Phi_H=-\frac{mb}{R^3},\qquad
B(z)=-\frac{m}{b}\left(1+\frac{z}{R}\right).
```

Here *B* is the accumulated signed contribution of **one** term. At fixed *b*, $`(z/R)'=b^2/R^3`$. The incoming limit fixes the constant in *B*. For *m* > 0 the single and total curves in Fig. 1 show −B and −2B in units of m/b.

| Quantity | Incoming limit | Closest approach | Outgoing limit |
|---|---:|---:|---:|
| Either contribution | 0 | −m/b | −2m/b |
| Signed sum | 0 | −2m/b | −4m/b |

[T15](CMBLean/PointMass.lean) proves absolute integrability and the complete-ray result for either sign of *m*, given the opposite curvature gradient. The magnitude 4m/b requires *m* ≥ 0. The case *b* = 0 is excluded. Two steps remain for the revised presentation. The first identifies the force by differentiating both potentials at fixed *z*. The second gives the signed integral from −∞ to arbitrary finite *z*. The private derivative and limit lemmas in T15 support the latter. This is the same finite-interval obligation recorded for v4 Fig. 1 at V4-081.

### A ray with zero net bend and nonzero displacement

Let *r* increase from the receiver towards a source at *s* > 0. For a continuous transverse force $`F=\nabla_\perp(\Phi_A-\Phi_H)`$ on the background ray, the [line-of-sight identities](CMBLean/LineOfSight.lean) distinguish

```math
d(s)=-\int_0^s F(r)\,dr,\qquad
\delta x_\perp(s)=\int_0^s d(r)\,dr
=-\int_0^s(s-r)F(r)\,dr .
```

In v5 Eqs. (43)–(45), formerly v4 Eqs. (54)–(56), the primary response is $`X(\delta x_\perp)-B_E(d)`$, where *X* and $`B_E`$ are the position and intrinsic direction derivatives at emission. The angular displacement is $`\delta x_\perp/s`$. Splitting at r₁ requires propagation of the direction already accumulated. If each segment starts with zero local change, the full displacement is $`\delta x_{01}+\delta x_{12}+(s-r_1)d_{01}`$.

For a point mass at distance *L* with U = s−L, put z = r−L. The signed sum on this finite interval is $`2[B(U)-B(-L)]`$. Integrating the accumulated direction gives

```math
\delta x_\perp=-\frac{2m}{b}
\left[R(U)-R(L)+\frac{sL}{R(L)}\right].
```

Place two equal weak lenses on opposite transverse sides of the same straight ray. Use one fixed screen axis and superpose the first-order contributions. All entries in the last two columns are in units of m/b.

| Lens | L/b | U/b | *d* | $`\delta x_\perp/s`$ |
|---|---:|---:|---:|---:|
| Nearer receiver | 3/4 | 4/3 | −14/5 | −8/5 |
| Nearer source | 4/3 | 3/4 | +14/5 | +6/5 |
| Sum | | | 0 | −2/5 |

The intrinsic emission term vanishes. The nearer lens acts over a longer remaining distance, so the source position still changes. This example uses the Born approximation and omits lens coupling.

### Aligned angular action

On a common axis the [normalised section derivative](CMBLean/ConformalNormalisation.lean) and the acceleration term both use $`(1-\mu^2)\partial_\mu`$. The section term changes sign on transfer from the transport side. Thus the difference of the two gradient amplitudes multiplies the same [Legendre pair](CMBLean/AlignedBeta.lean). For ℓ ≥ 4 the difference between the positive upper and lower weights is

```math
\frac{(\ell+1)(\ell+2)}{2\ell+3}-\frac{\ell(\ell-1)}{2\ell-1}
=1+\frac{1}{(2\ell-1)(2\ell+3)}.
```

Equal neighbours cancel the leading rank dependence and retain this residual. The derivative approximation for a varying sequence still needs control of the finite differences in Sec. VI C.

**Checks.** The [comparison tests](scripts/test-coverage.py) cover 108 signed derivatives, 432 finite segments, 1,008 joins and 348 aligned combinations at ranks 4–32. These supplement the [original checks](scripts/test-appendix-f.py) of 36 signed cases, 192 finite rays and 273 angular projections. Seven comparisons add 20 links to 20 distinct declarations. No theorem or certificate changes.

**Reproduction at v2.0.38.** [Run 50941214423](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50941214423) at [97613c29](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/97613c29e8143ca596d04c3a0449de3688cd5462) restored 578 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50941214423/artifacts/17498292645) contains the source ZIP for that commit with SHA-256 `8401d475556bb076ef193ee05c8886bb835316a83a2387b61b4e372c57e37ee3`. The independently reconstructed ZIP has the same digest. The evidence archive has SHA-256 `00f2a3a9e5fd1d7e17e5d404fa0707c2e25b27e2a22d28d03d4222e380219753`. The compiled reference digest is `c5d9933e28e26e743b13e0279bc42b738649ae1d130fb782a9ca6ae9134f5926`.

**Negative tests.** Checks against both pinned manuscripts passed. The ledger checker rejected deletion and duplication of each of the 1,192 rows, changes to each of the 1,089 declaration roles and 140 exchanges of evidence between App. F comparisons. For every one of the 196 open or conditional rows it rejected unconditional transfer, omission of the missing argument and omission of the next test.

**Presentation of the record.** On [the tested revision](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/97613c29e8143ca596d04c3a0449de3688cd5462/AUDIT.md), GitHub rejected five operator names and failed to render all 247 expressions after the first 1,600. Markdown also absorbed some stars and subscripts. Three displays in Secs. III–IV had single delimiters and one in the v1.7.1 record ran into a list item. Both programmes now use ordinary type for simple quantities and separate blocks for displayed equations. The [released audit](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/f3e2595924d2f6bcb24427d739ea39a8bb7cc04f/AUDIT.md) preserves the original Programme I typography.

## Tensor shear and intrinsic curvature across editions

**v2.0.37**

**v5 App. E.** The [ledger](evidence/programme-ii/coverage.csv) compares V4-154–156 with V5-178–183. The revised text separates the Weyl projections, transport, choice of normal, scalar obstruction, tensor Gauss relation and intensity restriction. Eq. (E1) is unchanged. Its parent equation moves from v4 Eq. (66) to v5 Eq. (55).

### What carries over to tensor shear

For a given PSTF shear, the screen derivative uses only the direction and the shear at the event. The [operator proof](CMBLean/SkyShear.lean) takes an input of rank n = m+2 with no scalar alignment. The [low-rank reductions](CMBLean/ShearLongitudinal.lean) treat the monopole and dipole separately. For target ℓ > 3, put $`c_2=(\ell+1)(\ell+2)/[(2\ell+3)(2\ell+5)]`$. The [brightness rows](CMBLean/ShearHierarchy.lean) give the following left-hand coefficients.

| Input rank | Redshift | Angular derivative | Sum |
|---|---:|---:|---:|
| ℓ − 2 | 4 | ℓ − 2 | ℓ + 2 |
| ℓ | $`8\ell/(2\ell+3)`$ | $`-3\ell/(2\ell+3)`$ | $`5\ell/(2\ell+3)`$ |
| ℓ + 2 | 4c₂ | −(ℓ + 3)c₂ | −(ℓ − 1)c₂ |

Moving the angular term alone to the source reverses the third column. The tensor contribution uses the existing transverse displacement coordinates. The frame result compares solutions on the same selected ray with common physical endpoints. Neither result determines the displacement amplitude.

For a vorticity-free congruence the magnetic constraint gives $`H_{ab}=(\mathrm{curl}\,\sigma)_{ab}`$ in the orientation of [Ellis and van Elst, Eq. (34)](https://arxiv.org/pdf/gr-qc/9812046#page=10). At linear order on flat FLRW sections the symmetric curl annihilates a scalar PSTF Hessian. On the two transverse tensor polarisations it interchanges the polarisations up to phase, scale and sign. The statement that waves carry both Weyl projections allows nodes of either field. The [tensor evolution equations](https://arxiv.org/pdf/astro-ph/9906474#page=8) and the [polarisation hierarchy](https://arxiv.org/pdf/astro-ph/9911481#page=9) are separate physical inputs.

### The scalar obstruction

Commuting flat spatial derivatives gives

```math
D^aD_{\langle a}D_{b\rangle}S
=D_bD^2S-\tfrac13D_bD^2S
=\tfrac23D_bD^2S .
```

At nonzero wavevector *k* the divergence symbol is $`-2i\,k_b |k|^2/3`$. Transversality forces the scalar amplitude to vanish. The [flat Hessian results](CMBLean/CurvaturePotential.lean) establish the symbol and injectivity. Injectivity alone says nothing about the intersection of its image with the transverse subspace. On an unrestricted flat patch S = x² − y² has constant trace-free Hessian $`\mathrm{diag}(2,-2,0)`$ with zero divergence. This polynomial lies outside the nonzero Fourier-mode argument. The directional contrast in T20 excludes a specified conformal representation by a different argument.

### Shear and curvature on one slice

Combining the [shear propagation equation](https://arxiv.org/pdf/gr-qc/9812046#page=10) with the [Gauss equation](https://arxiv.org/pdf/gr-qc/9812046#page=13) gives a shear coefficient $`2\Theta/3-\Theta=-H`$ and a stress coefficient 1 − 1/2 = 1/2. T13 takes these field relations as premises. For a supplied linear sector projection and fixed Θ = 3H, the term quadratic in shear is retained separately. The linear term is

```math
{}^{(3)}R^T_{ab}=E^T_{ab}+\tfrac12\pi^T_{ab}-H\sigma^T_{ab}.
```

**Qualification for both editions.** A nonzero tensor shear alone does not imply nonzero intrinsic tensor curvature at the same instant. For a check, choose unit lapse and zero shift with $`h_{ij}=a^2[(1+2\epsilon\phi)\delta_{ij}+\epsilon q(t)T_{ij}]`$, where *T* is a transverse trace-free harmonic of comoving wavenumber k ≠ 0. In mixed components the first-order coefficients are

```math
\sigma^i{}_j{}^T=\tfrac12\dot q\,T^i{}_j,\qquad
{}^{(3)}R^i{}_j{}^T=\frac{|k|^2}{2a^2}q\,T^i{}_j .
```

The inverse metric cancels the expansion terms in the trace-free part of $`h^{-1}\dot h/2`$. A slice with *q* = 0 and $`\dot q\ne0`$ has tensor shear but zero intrinsic tensor curvature. With zero stress, Eq. (E1) then gives $`E^T=H\sigma^T`$. A turning point with q ≠ 0 and $`\dot q=0`$ gives the converse. A general tensor metric requires a tensor connection perturbation. The scalar point-mass division into equal halves has no justification here.

**Checks and open arguments.** The [comparison tests](scripts/test-coverage.py) check all ten independent symmetric third derivatives, 52 tensor modes at 26 wavevectors and 1,872 slice cases. Of these, 624 have shear alone and 624 have intrinsic tensor curvature alone. The [angular and Gauss checks](scripts/test-appendix-e.py) retain 140 sphere projections, 124 nonzero divergence tests and 72 projected Gauss cases. The ten comparisons add 26 links to 24 declarations. Four issues remain open for the proof inventory. They concern the magnetic constraint, shear of the perturbed normal, the spatial divergence argument and the inference from instantaneous shear to spatial geometry. The last requires the qualification above. No programme certificate changes.

**Reproduction at v2.0.37.** [Run 50869857305](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50869857305) at [a924e8490a46e78e3e70d1e0f74ac07d47a401e6](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/a924e8490a46e78e3e70d1e0f74ac07d47a401e6) restored 578 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50869857305/artifacts/17468331667) contains the source ZIP for that commit with SHA-256 `16d0635c7e1bec0bf5121b597e781617aceb7940031ae33071eba999d9a75720`. The independently reconstructed archive has the same digest. The evidence archive has SHA-256 `4b666414efd844b008ce2cd1f1850ae2b174c93d9aad9f56ec1c37eddaa1d132`. Local checks against both verified manuscripts passed. The checker rejected deletion and duplication of each of the 1,169 rows, changes to each of the 1,069 evidence roles and 45 exchanges of evidence between App. E comparisons. For each of the 194 open or conditional rows it rejected unconditional transfer and omission of either the missing argument or the next test.

## The moving projector across editions

**v2.0.36**

**v5 App. D.** The [ledger](evidence/programme-ii/coverage.csv) matches V4-149–153 to V5-172–177. All five displays and the six lines deriving the second contribution to Eq. (D3) agree verbatim. The revised reading gives that contribution its own entry, V5-175. The reference after Eq. (D2) now points to the relabelling subsection. The revised introduction drops the claim that the two derivations share no step.

**One photon.** Let p = E(u+e), with *E* > 0, u² = −1, u·e = 0 and e² = 1. For a spatial tilt *v* with v² < 1, the [finite boost](CMBLean/PhotonBoost.lean) gives $`\tilde E/E=\gamma(1-v\cdot e)`$. At rest the derivative of γ vanishes. To first order, writing c = v·e,

```math
\delta E=-Ec,\qquad \delta e=-v+c(u+e),\qquad
u\cdot\delta e=-c,\qquad e\cdot\delta e=0.
```

Even a longitudinal tilt changes the time component. The original rest projection gives $`h\,\delta e=-Pv`$ with $`P=h-e\otimes e^\flat`$.

**Which derivative changes the rate?** Write a prime for $`\nabla_p`$ along an affine null geodesic and δ for the difference of first variations at a common FLRW member. Put R = e′. Differentiating $`hR=-EK_\perp`$ and comparing on the original screen gives

```math
-E P\delta K_\perp
= P\delta R + (u\cdot R)Pv
= -P\nabla_p v - EH Pv .
```

The base rate vanishes, so its product with the energy variation drops out. The derivative of c p/E is parallel to *p*. Hence $`P\delta R=-P\nabla_p v`$. This uses the same photon in both descriptions. If the photon varies with the family parameter, the common variation cancels when the two background gradients agree. In the projector term P u = 0 kills the variation of the contracted slot. Varying the full screen gives the same result since e·R = 0 and Pe = 0.

For Eq. (D4), metric compatibility, p′ = 0 and u·u′ = 0 imply

```math
u\cdot R=-e\cdot u'=\frac{E'}{E}
=-E\left(\frac{\Theta}{3}+A\cdot e+\sigma_{ab}e^ae^b\right).
```

Only −EH multiplies the first-order tilt. Dividing by −E gives the **positive** H Pv in Eq. (D5). Differentiating at fixed projector retains only $`P\nabla_p v/E`$. The [kinematic derivation](CMBLean/MovingScreen.lean) recovers the same sign from the acceleration shift in Eq. (8). The trace part of the velocity gradient is longitudinal.

**Scope of the proofs.** T00 proves the [energy derivative](CMBLean/PhotonEnergyRate.lean) and the [rest components of the direction law](CMBLean/PhotonDirectionRate.lean). Rest projection removes the temporal component. T08 proves the FLRW pairing and the rate difference for differentiable families satisfying Eq. (D3) near the base point. The exact intermediate equality $`u\cdot R=E'/E`$ for a general threading remains to be assembled in Lean. This gap in V5-176 leaves the FLRW first variation intact. The eight comparison entries link 28 pieces of evidence to 21 distinct declarations. No certificate changes.

### A finite tilt check

The [independent test](scripts/test-coverage.py) uses a parallel frame at one event with u′ = EH e. Write $`U=\gamma(u+s w)`$ with *w* spatial and unit at the event, $`d=h\nabla_p w/E`$, $`a=1-s(w\cdot e)>0`$ and constant parameter *s*. Differentiated orthogonality gives $`w'/E=d+H(w\cdot e)u`$. The test normalises *U* before differentiating, including the derivative of γ when w·d is nonzero.

For F = −U·p and $`\tilde e=p/F-U`$, project the tilted rate back onto the original screen. Substitution of F = γ E a cancels the two derivatives of γ and gives the local identity

```math
P\tilde K_\perp
=\frac{s}{a}P(d+Hw)+\frac{s^2}{a^2}(d\cdot e)Pw .
```

The coefficient of *s* is Eq. (D5) for tilt direction *w*. At finite *s* the exact value differs from the linear prediction in 848 of 1,152 rational examples. For *d* = 0 the fixed-projector value vanishes while the moving result is sH Pw/a, nonzero in 192 cases. The examples include expansion, contraction and zero expansion. These controls supplement the [paired first variations](scripts/test-appendix-d.py). They give no general finite replacement for Eq. (D5).

**Reproduction at v2.0.36.** [Run 50865586357](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50865586357) at [2206af38d63706dc0e8878e3d494edeb70d811d0](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/2206af38d63706dc0e8878e3d494edeb70d811d0) restored 578 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50865586357/artifacts/17466887034) contains the source ZIP for that commit with SHA-256 `3df567ee6911d6a58371be9685bc100f3b7793b3bf1dd31c57db8e844627f50e`. The independently reconstructed archive has the same digest. The evidence archive has SHA-256 `d8bba4db473311e003e1378ee2c98440184dbe1e7cc02f31b97dbce34de67bd4`. Local checks against both verified manuscripts passed. The checker rejected deletion and duplication of each of 1,138 rows, changes to each of 1,043 evidence roles and ten exchanges of evidence between the two parts of V4-151. For each of the 190 open or conditional rows, it rejected unconditional transfer and omission of either the missing argument or the next test.

## Quartic remainder across editions

**v2.0.35**

[App. C](evidence/programme-ii/coverage.csv) pairs V4-145–148 with V5-163–168. The three finite-band tests V5-169–171 are new. Of eleven comparisons, six are inherited within scope, one records an omission, one concerns a separate geometric estimate and three concern numerical evidence. The 44 links to C6/T18 bring the total to 1,015 for 323 comparisons. They refer to the same 357 distinct exports. The [Sec. VII analysis](#quartic-lensing-across-editions) supplies the field hypotheses and the distinction between the retained expansion and the full plane integral.

**v5 Eqs. (C1) and (C2).** The revised appendix omits the opening three-dimensional mode-volume convention. The planar measure is unchanged. Translation and reflection give $`\boldsymbol L=\boldsymbol\ell-\boldsymbol\ell'`$ with unit absolute Jacobian. The [explicit correction](CMBLean/SkySpectrum.lean) retains the loss and evaluates the source at $`\boldsymbol\ell-\boldsymbol L`$. Identification of another representing density is only almost everywhere. The mixed term in the square is $`-2\ell L^3\mu`$. At either zero vector the Cartesian formula still applies.

**v5 Eq. (C3).** For ℓ > 0, $`0\le L\le\ell/2`$ and |μ| ≤ 1, put a = ℓ − Lμ and $`\rho=|\boldsymbol\ell-\boldsymbol L|`$. The [direct argument](#fourier-substitution-and-angular-average) uses $`\rho+a\ge\ell`$ to bound the error in the radius by L³/ℓ² uniformly in angle. The [printed derivatives and error bound](CMBLean/SkyLocal.lean) apply to the composition with the spectrum under a common third-derivative bound. They yield an error at most ML³/2 on the specified local interval. The separate norm estimate remains open as a Lean statement. Primes in the revision refer to ℓ.

**v5 Eq. (C4).** V4-148 splits into the [circle moments](CMBLean/CircleMoments.lean), [leading subtraction](CMBLean/SkyRetained.lean) and coefficient calculation. The product of the mixed kernel term and the linear spectral shift contributes $`2\langle\mu^2\rangle=1`$ to the slope. Curvature of the radius adds $`(\langle\mu^2\rangle-\langle\mu^4\rangle)/2=1/16`$. The level and second derivative have weights 1 and 3/16. With measure L dL/(2π), the quadratic term cancels $`\ell^2 R C_\ell`$ exactly. The bracket factors out of the fifth moment through the retained order. For the [full limit](CMBLean/SkyPlaneLimit.lean) the local smoothness and weighted tail conditions remain essential.

### Finite lens band and Gaussian cutoffs

Set ℓ₀ = 1, t = L/r, $W(t)=(t-1/2)^2(1-t)^2$ on [1/2,1] and $`D=1+L^2-2L\mu`$. For a local power law the residual is the t⁵ W(t) weighted mean of

```math
\frac{\langle(\mu-L)^2 D^{-n/2}\rangle-1/2}{L^2}.
```

The [independent calculation](scripts/test-coverage.py) pairs opposite angles before subtraction. For 0 < L < 1, writing $`2L(\mu-L)=1-L^2-D`$ and using $`\langle D^{-1}\rangle=(1-L^2)^{-1}`$ and $`\langle D^{-2}\rangle=(1+L^2)/(1-L^2)^3`$ gives exact controls $`1,0,1/[2(1-L^2)]`$ for n = 0,2,4. Thus the zero at *n* = 2 holds throughout this band. The other root 8/3 of the leading bracket has no such implication. Only radii in [0.6,1.4] are sampled. A singular power law at zero would require a bounded continuous extension before applying the global source bound.

| *r* | *n* = 0 | *n* = 1 | *n* = 2 | *n* = 3 | *n* = 4 |
|---|---:|---:|---:|---:|---:|
| 0.025 | 1 | 0.312510 | 0 | 0.062510 | 0.500205 |
| 0.4 | 1 | 0.315035 | 0 | 0.065110 | 0.558941 |

For the five radii 0.025, 0.05, 0.1, 0.2, 0.4, the maximum change over 25 cases between 80 × 512 and $`160\times1024`$ was $`1.11\times10^{-16}`$ locally. The [frozen calculation](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source/source-v1.2.5/scripts/independent-results_v1.2.5.json) records $`2.62\times10^{-14}`$. Both meet the reported threshold. Neither is an absolute quadrature error bound.

For the Gaussian centred on unity the derivative prediction is 1 − 3/(16s²). At r = 0.1, dividing the absolute discrepancy by the magnitude of this prediction gives **0.91966%** for s = 0.6 and **29.08380%** for s = 0.06. The same lens band therefore spans very different fractions of the feature width. At a zero of the prediction an absolute comparison is required.

For the integrable Gaussian $`\exp(-\ell^2/2)`$ at r = 0.4, normalise gain and loss by their common all-plane value. To avoid subtracting nearly equal disc integrals, compute their exterior tails. Write $`y=\ell_{\max}^2/2`$, z = L²/2, $`p_k=y^k/k!`$ and $`S_k=\sum_{i=0}^k p_i`$. The loss tail is $e^{-y}(1+y)$. Expanding $`\exp(\ell L\mu)`$ in the gain, taking angular moments and integrating the Gaussian monomials gives the gain tail at each lens radius,

```math
e^{-y-z}\sum_{k\ge0}\frac{z^k}{k!}
\left[S_k+(2k+1)p_{k+1}-2k p_k\right].
```

Average this expression with weight t³W(t). The signed disc residual relative to disc gain is the loss tail minus the gain tail, divided by one minus the gain tail. Expanding $e^{-z}$ as well permits exact rational band integrals. Since $`e^{-y}S_k\le1`$ and z ≤ 0.08, the absolute contribution at total degree *j* is bounded by $(2j+2)0.16^j/j!$ by the binomial sum. Degrees 24 and 32 agree to the digits shown.

| Cutoff in units of ℓ₀ | Tail calculation | Printed residual |
|---|---:|---:|
| 4 | $`-1.4207331\times10^{-3}`$ | $`-1.42\times10^{-3}`$ |
| 8 | $`-1.3765489\times10^{-12}`$ | $`-1.38\times10^{-12}`$ |

These are tests of prescribed spectra. The finite computations supply no new Programme II certificate.

**Reproduction at v2.0.35.** [Run 50859053881](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50859053881) at [8386946de23fab7efa305eea67d534cbbe527eca](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/8386946de23fab7efa305eea67d534cbbe527eca) restored 578 files. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. The restored source ZIP has SHA-256 `46a9a00d8489895e6d8cb6d25241682c96e76ecb03af4770839df5b55077863d`. The [comparison checker](scripts/test-coverage.py) also passed locally against both verified manuscripts. Local tests rejected deletion and duplication of each of the 1,108 rows, changes to all 1,015 evidence roles and 179 exchanges of witnesses across App. C comparisons. For each of the 189 open or conditional rows, the checker rejected unconditional transfer and omission of either the missing argument or the next test. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50859053881/artifacts/17463108047) has SHA-256 `7b8f8225fd5e6ac04dcb911cd92e48831ed726e6d5bce3e9bce2d6ad00d6fe68`.

## Harmonic conventions and trace counting across editions

**v2.0.34**

**v5 Apps. A and B.** The [ledger](evidence/programme-ii/coverage.csv) compares V4-138–144 with V5-158–162. Tab. III moves from the main source to a separate input. All 32 rows keep their identifiers and order. Eight change wording. The phase comparison moves from a v4 Sec. II footnote to v5 App. A. The eleven lines of the App. B argument are identical.

| Tab. III | Clarification in v1.2.5 | Physical consequence |
|---|---|---|
| C1.2, C1.6 | The metric is positive definite on the rest space and degenerate on spacetime. | It annihilates $u^a$. An orthonormal spatial contraction introduces no minus sign. |
| C2.1 | Project the derivative and every free tensor index. | For spatial *X*, differentiating u·X = 0 gives $`u\cdot\nabla_Y X=-X\cdot\nabla_Y u`$. A time component can appear before projection. |
| C2.5, C2.6 | The Hessian relations use the scalar reduction. The acceleration inference needs nonzero flat scalar modes or suitable boundary data. | A constant vector on a flat patch has zero gradient. The projected gradient alone cannot determine the acceleration. |
| C3.5 | The minus sign in $`X=-\sum_k X(k)Q`$ defines the scalar amplitude. | One mode contributes $`+kX(k)Q_a`$ to the gradient and $`-k^2X(k)Q_{ab}`$ to the PSTF Hessian. |
| C4.4 | Spatial lowering uses *K* = 0. | The same weight in C6.1 comes from a contraction on the direction sphere. |
| C5.9 | The trace of the symmetric tensor must itself be trace-free. | One subtraction suffices in Eq. (32) under this hypothesis. A second trace can survive from rank four onwards. |

**Curvature.** At the origin of a stereographic chart with $`h_{ij}=a^2\delta_{ij}/(1+Kr^2/4)^2`$ the connection vanishes but its derivative contributes. Contracting in the order of C2.4 gives $`R_{ij}=2K\delta_{ij}`$ and spatial scalar curvature 6K/a². The [shear-free Gauss reduction](CMBLean/CurvaturePotential.lean) in C2.7 is exact under the stated irrotational field relations. The approximate scalar identification in C2.5 requires further assumptions.

### From spatial derivatives to streaming weights

For a nonzero flat plane wave, raising gives −k. In the divergence the second derivative gives −k², the extra normalisation contributes (−k)⁻¹ and the axis contraction gives $`(\ell+1)/(2\ell+1)`$. The [angular theorem](CMBLean/AngularContractions.lean) establishes the contraction. The [plane-wave tests](scripts/test-coverage.py) check spatial signs through target rank 32. The all-rank spatial theorem and termwise differentiation of an infinite mode sum still require separate arguments.

Changing the stripped basis factor from $`(-k)^{-\ell}`$ to $`(ik)^{-\ell}`$ multiplies the basis by $`i^\ell`$ and the amplitude by $`(-i)^\ell`$. [Gebbie and Ellis](https://arxiv.org/pdf/astro-ph/9804316#page=12) give the real factor in preprint Eq. (49), cited as published Eq. (48). [Pitrou](https://arxiv.org/pdf/0809.3036v2#page=46) gives the rank phase with a real normalisation in preprint Eq. (7.4). App. A cites published Eq. (8.4).

For ℓ > 2, remove the common wave rate in each time variable and compare only free streaming. Put $`A_\ell=\beta_\ell\tau_\ell`$ in the real Legendre convention, with $`\beta_\ell=\ell!/(2\ell-1)!!`$. Write $`p=\ell/(2\ell-1)`$ and $`q=(\ell+1)/(2\ell+3)`$.

| Amplitudes | Streaming contribution at rank ℓ | Source comparison |
|---|---|---|
| $`A_\ell`$ | $`pA_{\ell-1}-qA_{\ell+1}`$ | [Hu and Sugiyama, Eq. (6)](https://arxiv.org/pdf/astro-ph/9411008#page=4) at *K* = 0 |
| $`B_\ell=(-i)^\ell A_\ell`$ | $`-i(pB_{\ell-1}+qB_{\ell+1})`$ | [Wilson and Silk, Eq. (7)](https://adsabs.harvard.edu/pdf/1981ApJ...243...14W#page=2) and [Wilson, Eq. (8)](https://adsabs.harvard.edu/pdf/1983ApJ...273....2W#page=3) at *K* = 0 |
| $`F_\ell=A_\ell/(2\ell+1)`$ | $`[\ell F_{\ell-1}-(\ell+1)F_{\ell+1}]/(2\ell+1)`$ | [Ma and Bertschinger, Eqs. (63)–(64)](https://arxiv.org/pdf/astro-ph/9506072#page=22) and [Seljak and Zaldarriaga, Eq. (3d)](https://arxiv.org/pdf/astro-ph/9603033#page=5) |

The [supplement](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/0a712d250b949e4ffedaf91273fc418d7f152445/SUPPLEMENTARY-MATERIAL-v1.6.0.tex) also distinguishes Ma and Bertschinger's photon equations from their collisionless neutrino equations. A rank-independent brightness or temperature factor cancels. Agreement of the streaming pairs gives no identification of the collision and gravitational sources.

### The first trace and the shear coefficient

In App. B the traced pair has weight three. Each of the 2(m−2) pairs sharing a traced slot has weight one. Disjoint pairs vanish for trace-free *t*. The sentence following Eq. (32) in both editions needs this distinction. There are 2m−3 surviving pair **positions** with total **weight** 2m−1. At *m* = 2 one position contributes three. Dividing the weight by $`\binom m2`$ and taking the reciprocal gives the [single-trace subtraction](CMBLean/SingleTrace.lean).

At ranks two and three the trace is a scalar or vector. At rank four take T = h⊙h with unit-weight symmetrisation. Its trace is 5h/3 and its double trace is five. One subtraction would leave −3T/7 with trace −5h/7. The [rank-four test](scripts/test-conventions.py) checks this failure directly.

After Eq. (33) the shear kills the direct metric trace and the brightness tensor kills internal traces. There are *n* allowed positions among *n* + 1 in the first term and *n* among $`\binom{n+1}{2}`$ in the second. Including the other branch gives

```math
\frac{n}{2n+1}+
\frac{n+1}{2n+3}
\left[\frac{n}{n+1}-\frac{n}{2n+1}\frac{n}{\binom{n+1}{2}}\right]
=\frac{2n}{2n+3}.
```

**Independent checks.** The [tests](scripts/test-coverage.py) construct complete Cartesian PSTF bases through rank six. At rank *n*, components with zero or one *z* slot supply 2n+1 free entries. Trace freedom determines the rest. Exact sphere averages for all 1,225 unordered pairs of the 49 basis elements, including the diagonal, give zero across ranks and $`\beta_n/(2n+1)`$ times the tensor pairing within a rank. The same bases test 49 metric insertions through rank eight. Further checks cover 32 shear counts, nine curvature examples and 72 streaming comparisons. The 21 comparisons add 98 links to 90 declarations. No Lean theorem or certification status changes.

**Reproduction at v2.0.34.** [Run 50852365609](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50852365609) at [0a5e9c9fa29609532a89d745f8cc6357598e726b](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/0a5e9c9fa29609532a89d745f8cc6357598e726b) restored 578 files. Independent reconstruction matched the source ZIP with SHA-256 `50e6e02728403cc0fc155bf97a4a736e64d2d2393a3eaafe63c67f55b5f95e3b`. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. Separate local tests rejected deletion and duplication of each of the 1,059 rows and changes to any of the 971 evidence roles. For all 185 open or conditional rows the checker rejected unconditional transfer, omission of the missing argument and omission of the next test. It also rejected 485 exchanges of evidence between comparisons in Apps. A and B with unchanged totals. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50852365609/artifacts/17460288336) has SHA-256 `d5eae6a9a4ca3335334be1fa6bb139a590d16a62dff10dee44fd46ad9e3d269a`.

## Conclusions across editions

**v2.0.33**

**v5 Sec. VIII and end matter.** The [comparison](evidence/programme-ii/coverage.csv) joins V4-134–137 to V5-151–157 and the earlier derivations. Neither closing section introduces a numbered display. The revised conclusion distinguishes three questions. Does a change of intermediate threading change a measured sky? Which distances enter its lensing? What can the resulting remapping tell us about power?

**One physical sky.** A photon distribution evaluated on the same ray has the same terminal value when the emission data and transported source agree. With the receiver, its basis and the required moments fixed, the [receiver tests](CMBLean/FixedEndpoint.lean) give the same multipoles. The acceleration and shear contributions to the local hierarchy can differ. For an event-dependent change of photon label the streaming derivative also acts on that label. The angular relabelling in [Sec. VI](#frame-covariance-across-editions) retains the enhanced term at $`O(\varepsilon^2\ell)`$. The exact endpoint result does not follow from extrapolating that expansion. The detailed App. I comparison remains ahead.

**Distance and power.** For $`0<r<s<s_{\ast}`$ the excess efficiency from assigning the last-scattering distance $`s_{\ast}`$ to a nearer source at *s* is $`r(1/s-1/s_{\ast})`$. For $`s<r<s_{\ast}`$ the assigned weight $`1-r/s_{\ast}`$ is entirely spurious. Neither error fixes the sign of the bias in a given multipole. Under independent sampling of a statistically homogeneous sky, conditioning on the sampling position preserves the first two moments. The [quartic gain and loss](#quartic-lensing-across-editions) can therefore redistribute power with zero integrated change under the stated integration hypotheses. Correlated sources require their own statistics.

### Angular transport and the observer boost

In [Pitrou, Eqs. (4.20), (4.24) and (4.26)](https://arxiv.org/pdf/0809.3036v2#page=29) the screen force per unit conformal time is $`-S^{ij}\partial_j(\Phi+\Psi)`$. With $`\Phi=\Phi_A`$ and $`\Psi=-\Phi_H`$, it includes both the acceleration and spatial connection. On the left of the transport equation the angular product carries a factor of two from the second-order Taylor convention. Dividing by two and keeping only the gradient of the combined potential gives the following weights on the two input ranks. The numbering follows the cited v2 preprint and its [Eq. (2.4)](https://arxiv.org/pdf/0809.3036v2#page=12).

| Operation at target rank ℓ ≥ 2 | Input ℓ − 1 | Input ℓ + 1 |
|---|---:|---:|
| Left-hand angular transport | ℓ − 1 | $`-(\ell+1)(\ell+2)/(2\ell+3)`$ |
| Change of angular label | −(ℓ − 1) | $`(\ell+1)(\ell+2)/(2\ell+3)`$ |
| Bolometric modulation | −4 | $`-4(\ell+1)/(2\ell+3)`$ |
| Full first-order intensity boost | −(ℓ + 3) | $`(\ell+1)(\ell-2)/(2\ell+3)`$ |

The last row adds the middle two and agrees with [Eq. (1.56)](https://arxiv.org/pdf/0809.3036v2#page=10). At ℓ = 2 the upper input cancels in the full intensity boost although it contributes to the angular term. Directional temperature has one Doppler power and brightness has four. This distinction prevents the use of a bolometric coefficient in the angular-only formula.

**Edition check.** The angular coefficients in Eqs. (1.56), (4.20), (4.24) and (4.26) agree in the cited [v2](https://arxiv.org/pdf/0809.3036v2#page=29) and [v4](https://arxiv.org/pdf/0809.3036v4#page=29) of Pitrou. The full Eq. (4.26) differs. In the term proportional to −8Ψ′ the intensity also carries a prime in v2 and has none in v4. This term acts at the same rank and does not enter the neighbouring-rank comparison.

In [Beneke and Fidler, Eqs. (82), (84) and (85)](https://arxiv.org/pdf/1003.1834#page=14), the angular factor $(aE/q)A-(q/aE)D$ becomes $`A-D=\Phi_A-\Phi_H`$ for photons. The spin-zero spherical harmonics project the same tangential derivative. [Sec. VI](https://arxiv.org/pdf/1003.1834#page=27) gives growth of order ℓ for lensing within a component and order one for time delay. This comparison excludes conversion between E and B. [Pettinari et al., Eq. (2.5) and Sec. 4.1](https://arxiv.org/pdf/1302.0832#page=8) include the differential couplings through recombination and omit the lensing and time-delay sources from their line-of-sight integral. The comparison concerns those calculations. It gives no general result about the capabilities of other solvers.

### Reproducing the closing numerical claims

The [cited supplement](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/0a712d250b949e4ffedaf91273fc418d7f152445/SUPPLEMENTARY-MATERIAL-v1.6.0.tex) is v1.6.0. The computational release is [v1.5.1](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/d1067b8b67a9e157ecda2cd54ea192d11a5f1b82). The inputs below agree with the [release manifest](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/d1067b8b67a9e157ecda2cd54ea192d11a5f1b82/FILE-MANIFEST-SHA256.txt). The spectra and mode residuals were read from the released arrays. The trajectories were not regenerated.

| Check | Calculation repeated | Result and scope |
|---|---|---|
| [C13b](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/d1067b8b67a9e157ecda2cd54ea192d11a5f1b82/tests/frame/c13_endpoint_and_late_support.py) | Apply the boost and inverse at β = 0.002 on 20,001 directions for the specified P₂, P₃, P₄ temperature. Project the unmatched skies with 64 Gauss–Legendre nodes. | Maximum return error $`4.44\times10^{-16}`$ in mean-temperature units. The dipole and quadrupole shifts are −0.00199952039 and $`3.17938\times10^{-6}`$. |
| [D44](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/d1067b8b67a9e157ecda2cd54ea192d11a5f1b82/diagnostics/d44-line-of-sight-invariant-slots.csv) | For each background take the maximum absolute difference between the Newtonian and CDM three-slot spectra divided pointwise by the absolute Newtonian value, over 88 sampled ranks. | Einstein–de Sitter gives $`2.309\times10^{-14}`$ at ℓ = 1125, ΛCDM $`4.949\times10^{-15}`$ at 10 and Planck $`5.470\times10^{-15}`$ at 840. The quoted value rounds the largest of these. The frames use one linear solution per background. |
| [D45](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/d1067b8b67a9e157ecda2cd54ea192d11a5f1b82/diagnostics/d45-the-slots-sum-back-per-mode.csv) | Compare coarse and fine maxima of the normalised residual in each of the three bands with boundaries 2, 100, 400 and 1500. The 118 modes cover ΛCDM and Planck in both frames. | Differentiating the stored coefficient gives factors 3.999–4.004 to three decimals with the original weights. Reconstructing it by integration gives 3.995–4.603, with the larger factors in the highest Newtonian band. The decrease supports the quadrature interpretation. |

For D45 write C₁ = B+F and G = F−C₂′. Integrating twice on a common interval gives

```math
\int W(C_0K+C_1K'+C_2K'') =
[W(GK+C_2K')]_{\rm in}^{\rm out}
+\int\left[(WC_0-W'G)K+(WB-W'C_2)K'-WG'K\right].
```

The boundary term matters even when the three interior contributions agree between frames. The [comparison tests](scripts/test-coverage.py) check this identity with nonzero boundary terms in 12 exact polynomial examples. They also differentiate axial PSTF polynomials before projection in 64 cases and test 84 exact inverse boosts. These finite checks do not require the companion repository.

The [frozen manuscript script](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/d567b09b00bc9d2f2dc2c863a7beb5bd02e60336/source/source-v1.2.5/scripts/independent_checks_v1.2.5.py) reproduced both recorded JSON results in full. The [standalone run](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/d567b09b00bc9d2f2dc2c863a7beb5bd02e60336/source/source-v1.2.5/scripts/independent-results_v1.2.5.json) passed 87 checks. Supplying the v1.2.5 article added the [TikZ comparison](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/d567b09b00bc9d2f2dc2c863a7beb5bd02e60336/source/source-v1.2.5/scripts/checked-with-tikz.json) for 88 passes. Both runs rejected all 11 deliberately altered cases. The convolution and variance calculations use prescribed spectra.

**What remains open.** The 17 comparisons add 41 links to 38 previously encountered exports. They add no certificate. The growth of angular weights gives no truncation error bound. D44 does not evolve two nonlinear hierarchies independently. The tensor weights alone do not determine an amplitude, and polarised observables require polarisation evolution.

**Reproduction at v2.0.33.** [Run 50842892568](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50842892568) at [fcab117b5834cf89e83449e98039ccf8392fb373](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/fcab117b5834cf89e83449e98039ccf8392fb373) restored 578 files. Independent reconstruction matched the source ZIP with SHA-256 `dbaa20939e91ad6604c4b63a0b3219a33fca9a537b586f008220a3375d4a7d02`. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. Separate local tests rejected deletion and duplication of each of the 958 rows and changes to any of the 873 evidence roles. For all 175 open or conditional rows the checker rejected unconditional transfer, omission of the missing argument and omission of the next test. It also rejected 306 exchanges of evidence between Sec. VIII comparisons with unchanged totals. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50842892568/artifacts/17455584187) has SHA-256 `e582706a11c94ad304369ffb25c92ea3da6a76e4d4864c1c1abc19f524dfa59b`.

## Quartic lensing across editions

**v2.0.32**

**v5 Sec. VII.** v4 Eqs. (87)–(91) become v5 Eqs. (75)–(79) with the same mathematics. The definition of *R* remains unlabelled. The changes concern the statistical premises, the source distance, the distinction between a cross-spectrum and a bispectrum, and the limits of the approximations. The [ledger](evidence/programme-ii/coverage.csv) compares V4-124–133 and V5-139–150. The [equation map](evidence/programme-ii/equations.csv) locates the displays in both sources.

**From bending to remapping.** For a thin primary at distance *s*, take an angular derivative of the integrand in Eq. (75). At *r* > 0 the chain rule supplies *r* and leaves the weight −(s−r)/s on the transverse gradient of $`\Phi_A-\Phi_H`$. This recovers the angular displacement in Sec. V. The single plane is a physical approximation. Sources at different distances require their own foreground integrals. Near the observer an angle-independent offset can diverge in the potential even when the gradient is finite. One can subtract the potential at a reference direction. Passing the angular derivative through the integral still requires a suitable integrable bound.

**Which terms survive?** Scale the primary and deflection together by *t*. At a fixed observed direction write the remapped field as tU + t²V + t³W through third order, with $`V=\alpha^a\nabla_a U`$ and $`W=\alpha^a\alpha^b\nabla_a\nabla_b U/2`$. The Taylor derivative holds the deflection fixed. For a complex Fourier amplitude the coefficients in its squared modulus are

```math
[t^3]=2\mathrm{Re}(U\overline V),\qquad
[t^4]=|V|^2+2\mathrm{Re}(U\overline W).
```

The revised opening states the centring assumption before drawing a conclusion about the leading power correction. A centred deflection independent of the source and its derivatives kills the cubic expectation when the products are integrable. The quartic calculation uses independence of the tuples at both positions. It retains the two Hessian terms, one on each leg. The polynomial identity by itself gives no error bound for Taylor expansion of the sky.

Centred joint Gaussianity is another reason for odd moments to vanish. For independent standard normals X,Y set A = m + rX + sY. Then $`\mathbb E[X^2A]=m`$ and $`\mathbb E[X^2A^2]-\mathbb E[X^2]\mathbb E[A^2]=2r^2`$. Thus even at *m* = 0 a correlation can enter fourth order. This example checks the moment logic. The revised discussion distinguishes the lensing potential–integrated Sachs–Wolfe cross-spectrum from a bispectrum generated by remapping. The independent model does not calculate that correlated sky.

**Fourier normalisation and cancellation.** For isotropic deflection each component has second moment *R*. The radial measure gives $`R=\int_0^\infty L^3 C^\psi_L\,dL/(4\pi)`$. In Eq. (78) the gradient pair produces a positive convolution. Each Hessian leg gives half of the subtraction $`-\ell^2 R C_\ell`$. Under the stated covariance differentiation, independence and integrability hypotheses the representing spectrum is unique almost everywhere.

A constant displacement changes only the phase of each flat-sky Fourier mode. For a varying displacement the leading angular average in the squeezed expansion is $`\ell^2L^2 C_\ell/2`$. It integrates to the opposite of the subtraction. Odd angular moments vanish. The second and fourth cosine moments 1/2 and 3/8 give the bracket

```math
C_\ell+\frac{17}{16}\ell C'_\ell+\frac{3}{16}\ell^2 C''_\ell
```

against $`L^5 C^\psi_L\,dL/(2\pi)`$. For a local power law of slope −n the multiplier is $(n-2)(3n-8)/16$. The roots 2 and 8/3 concern this bracket alone. The [released limit](evidence/sky-observation/exported-types.json) fixes positive rank and concentrates a family of lens spectra with uniform local derivative control and a bound on the weighted tail. It does not establish a uniform large-rank result across sharp features.

**Independent integral check.** Choose the integrable spectra $`C_\ell=\exp(-a\ell^2)`$ and $`C^\psi_L=\exp(-bL^2)`$ with a, b > 0. Write x = ℓ², w = a+b, h = ab/w and p = ab/w². Completing the square around $`\mathbf L=(a/w)\mathbf{\ell}`$ gives the gain

```math
G(x)=\frac{e^{-hx}}{4\pi w}
\left[\frac{2}{w^2}+
\left(\frac{(b-a)^2}{2w^3}-\frac{2p}{w}\right)x+p^2x^2\right].
```

The loss is $`x e^{-ax}/(8\pi b^2)`$. Each integrates to 1/(8a²b²) with measure π dx. The gain is positive at zero and the loss vanishes there. At x = 1/a the net correction is negative for all 12 tested pairs. Expanding at large *b* independently recovers the bracket in Eq. (79). This calculation uses prescribed spectra and makes no observational estimate.

**Variance and multiple images.** Independent measurable sampling of a field with common finite first and second moments preserves ensemble variance at each observed direction. The sampling result needs neither a centred displacement nor an inverse map. The integrated fourth-order statement uses spectral integrability separately. Individual multipoles and individual skies can change.

Both editions associate a singular Jacobian with multiple images. A qualification is needed. The maps $`(x,y)\mapsto(x^2,y)`$ and $`(x,y)\mapsto(x^3,y)`$ both have singular derivative at *x* = 0. The first folds and the second is injective. Singularity alone precludes a smooth local inverse and does not establish multiplicity. When a ray selects one source with conserved surface brightness, the observed temperature is evaluated there once. The sampling theorem assumes that selection. It does not construct the phase-space flow at a caustic.

**Range of validity.** The revision separates a small phase $`\ell|\alpha|`$, small deformation $`\|\nabla\alpha\|`$, and a smooth source spectrum over a lens band with L ≪ ℓ. A large rigid translation has zero deformation. Conversely $`\alpha(x)=A\sin(kx)`$ can have small amplitude and order-one derivative. Flat-sky counting also loses accuracy at low rank.

**Checks.** Of 32 comparisons, ten are inherited, nine remapped, three revised, three editorial or relocated and seven unresolved. The 115 additional links involve 84 distinct exports. The cumulative ledger contains 274 comparisons and 832 links to 314 distinct exports. The [checks](scripts/test-coverage.py) include 18 Gaussian moment cases, 12 integrated balances, 12 expansion checks, 36 phase and deformation cases and two maps with singular derivative. No Programme II certificate is assigned.

**Reproduction at v2.0.32.** [Run 50820364132](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50820364132) at [a2c68643b89e776e0ebb905a202c77ed465ca651](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/a2c68643b89e776e0ebb905a202c77ed465ca651) restored 578 files. Independent reconstruction matched the source ZIP with SHA-256 `aaf9148a3c4c1eae7794166c6d34066334d4aecfb2723cfded983cca05854ba3`. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. Separate local tests rejected deletion and duplication of each of the 908 rows and changes to any of the 832 evidence roles. For all 161 open or conditional rows the checker rejected unconditional transfer, omission of the missing argument and omission of the next test. It also rejected 502 selected exchanges of evidence between comparisons with unchanged totals. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50820364132/artifacts/17444999998) has SHA-256 `5ca3a0cfe69620528341a16d223eb03fb698d6cd6e6f141de44ba7cb38cb13c9`.

## Frame covariance across editions

**v2.0.31**

**v5 Sec. VI.** The [equation map](evidence/programme-ii/equations.csv) takes v4 Eqs. (71)–(85) to v5 Eqs. (60)–(74). The 15 labels and mathematical expressions agree. The changes that affect the interpretation are in the surrounding text, the caption of Fig. 3 and the unnumbered subtraction after Eq. (74). The [ledger](evidence/programme-ii/coverage.csv) compares V4-106–122 and V5-113–138. The weak-coupling argument at V4-123 was compared with App. J. The three earlier links at V4-108 and V4-111 remain in the opening comparison.

**Which velocity enters?** In the Newtonian threading acceleration acts on adjacent ranks. Geodesic CDM has $`A_C=0`$, written explicitly in the revised paragraph before Eq. (60). The earlier tilde there conflicted with its use for Newtonian acceleration in Eq. (10). For a scalar CDM velocity, the curl vanishes and screening the trace of its spatial gradient removes a vector parallel to the photon direction. The transverse shear action is therefore the screened spatial derivative along the ray. At a single event the velocity fixes the label, while its gradient enters the shear. Two velocities that agree at that event can have different gradients.

Eq. (61) uses the angular part of Tab. I moved to the source. Its weights for inputs $`\ell-2,\ell+2,\ell`$ are −(ℓ − 2), (ℓ + 3)c₂ and $`3\ell/(2\ell+3)`$. The last tends to 3/2 before the tensor contraction. After projection on a common axis the diagonal Legendre coefficient tends to 1/4. These numbers describe different stages of the reduction. In the revised introduction the first-order electric Weyl field is insensitive to a first-order tilt about FLRW because the background Weyl tensor vanishes. The Gauss equation still contains the expansion times shear. The derivation of the tidal field and the integrated redshift comparison remain open in the ledger.

**Photon labels and the quadrupole.** For corresponding directions the brightness factor is D⁴, from E³ dE, and the temperature factor is *D* before reference normalisation. In a common direction label Eq. (62) retains the negative Doppler dipole and drops bounded modulation. Eq. (63) gives agreement above the dipole at that order. Returning to native labels restores the screened velocity derivative and couples neighbouring ranks.

The revised text after Eq. (64) specifies Newtonian inputs. The distinction matters at ℓ = 2, where the lower term contains the dipole $`d_a`$. Inserting $`d_a-v_a`$ changes it by

```math
-v_{\langle a}(d_{b\rangle}-v_{b\rangle})+v_{\langle a}d_{b\rangle}
= v_{\langle a}v_{b\rangle}.
```

This bounded quadratic contribution explains why the earlier permission to use either dipole is too broad for the full second-order quadrupole. The other bounded boost and normalisation terms are still required. For a fixed observer boost the change in a full-sky power estimate contains adjacent products. Their expectation vanishes for statistically isotropic input, although a particular sky can have nonzero products.

**Which sky agrees?** The screen is parallel along the background FLRW ray in Eq. (65). Comparing the two screens under a tilt supplies $`Hv_\perp`$ once. The exact statement about the sky uses the same physical emitter and receiver, matched characteristics and common data. Passing to brightness requires finite moments, and temperature requires a common positive bolometric convention. The transformation of the full transport operator on arbitrary fields is a separate question in App. I.

**Fig. 3 and the aligned limit.** With $`f_\ell=\beta_\ell\tau_\ell`$, Eq. (70) gives two differences with offsets one and two. Denote their upper weight minus their positive lower magnitude by *N* and *C*, and the CDM diagonal in Eq. (74) by *P*. Then N → 1, C → 3/4 and P → 1/4. For ℓ ≥ 4 the released [residual identity](evidence/sky-observation/exported-types.json) gives

```math
N-C-P =
-\frac{4(2\ell^2+2\ell-3)}
{(2\ell-3)(2\ell-1)(2\ell+3)(2\ell+5)} .
```

Multiplication by ℓ² gives a limit of −1/2. Panel (b) plots N−C and *P*. Its inset takes P−(N−C), hence the positive sign. Both editions use the same order in the inset. The revised caption specifies it.

The graph starts at ℓ = 3. Direct projection of $`\mu(1-\mu^2)P'_1(\mu)`$ gives $`(2/5)(P_1-P_3)`$, so the dipole contributes −2/5 to the octupole. Including inputs three and five gives P = 4/15 and N − C = 104/495. Their plotted difference is 28/495. The combined Lean theorem starts at target four. The direct calculation at three is an independent check, with the low-rank formal assembly still open.

For offsets n = 1,2, Eq. (71) omits the term

```math
\frac{c_+-c_-}{2}\left(f_{\ell+n}-2f_\ell+f_{\ell-n}\right).
```

A profile $`f_j=1+(j-\ell)^2`$ has zero centred first difference on both pairs and different second differences. Agreement of local coefficients through constant order therefore does not give equality of the two actions on arbitrary sequences. Interpreting both as a rank derivative needs control across four ranks. The physical sky comparison uses transport.

**Checks.** Of 39 comparisons, 20 are inherited, four remapped, three revised, one new, three editorial or relocated and eight unresolved. The 102 additional links involve 78 distinct exports. The cumulative totals are 242 comparisons, 717 links and 265 distinct exports. The [independent checks](scripts/test-coverage.py) project both angular operators for 110 input and target combinations, test 135 dipole substitutions and compare the signed residual at every integer rank from 3 to 2,000. The source option checks the five offsets in Fig. 3(a) and all 77 sampled points in Fig. 3(b), including the inset. The earlier PDF was inspected against the revised figure. No Programme II certificate is assigned.

**Reproduction at v2.0.31.** [Run 50797452492](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50797452492) at [04d8fc8e04f9c90d724999e1d1b882a1b35ba6cd](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/04d8fc8e04f9c90d724999e1d1b882a1b35ba6cd) restored 578 files. Independent reconstruction matched the source ZIP with SHA-256 `bb1d2329e6d7bd825dd2c1af41871a5cd02ddd7a3af47a3b6d43e015289e9255`. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. Separate local tests rejected deletion and duplication of each of the 785 rows and changes to any of the 717 evidence roles. For all 141 open or conditional rows the checker rejected unconditional transfer, omission of the missing argument and omission of the next test. It also rejected 115 exchanges of evidence between comparisons with unchanged totals and 154 individual coordinate changes in temporary copies of Fig. 3. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50797452492/artifacts/17435963996) has SHA-256 `9e6e622ba7d886dcfb3926712dfc4d989983346e6619a951ab4227e64ff3e9c0`.

## Lensing and aberration across editions

**v2.0.30**

**v5 Sec. V.** The [equation map](evidence/programme-ii/equations.csv) takes v4 Eqs. (52)–(70) to v5 Eqs. (41)–(59) with all 19 labels intact. Eq. (43) makes the transverse projection explicit and Eq. (50) identifies the connection contribution to streaming. The [comparison](evidence/programme-ii/coverage.csv) follows V4-080–105 and V5-078–112, including the arguments moved to Sec. VI and App. I. The Tab. II entries and the two V4-105 links used in the opening retain their earlier records.

**The two bending terms.** Take χ increasing into the past with $`dt=-a\,d\chi`$. For a forward change of direction, Eq. (41) gives the negative integral of $`\nabla_\perp\Phi_A`$. In Eq. (42) the angular column alone gives −(ℓ − 1) and $`(\ell+1)(\ell+2)/(2\ell+3)`$ for the two neighbouring input ranks. Adding the redshift column would change both weights. On the spatial side the connection acts on each upper index. After trace removal the two weights in Eq. (49) sum to ℓ. They reproduce the derivative of the homogeneous polynomial. Its longitudinal part cancels the derivative of the raised component factor, assuming the spatial and time rate laws in Eq. (59) and the following text. Moving the surviving streaming term to the source gives the positive integral of $`\nabla_\perp\Phi_C`$.

**Which potential?** In the irrotational Gauss equation the shear rate eliminates the acceleration terms. At zero shear the relation between trace-free spatial Ricci curvature and $`E_{ab}+\pi_{ab}/2`$ is exact. The linear scalar relations then equate the trace-free Hessians of $`\Phi_C`$ and $`\Phi_H`$. Eq. (56) identifies the potentials on nonzero flat modes or with suitable boundary conditions. Derivation of the geometric and field inputs remains open in the comparison.

On a connected flat patch, write the Hessian of their difference as λ I. For a smooth field and i ≠ j, commuting derivatives gives $`\partial_j\lambda=\partial_i H_{ij}=0`$ with no sum on *i*. Thus the difference is a constant plus a linear function plus k|x|². The quadratic has spatial trace 6k and screen trace 4k. It can produce uniform convergence without shear. The released profile calculation checks this family. The general kernel argument above and the propagation of an optical bundle remain outside that calculation.

**Fig. 1.** If $`\Phi_H=-\Phi_A`$, acceleration and spatial curvature contribute equally. Along a straight ray past a static point mass, take u = z/b with *b* > 0. In units of GM/b each positive cumulative contribution is $`1+u/\sqrt{1+u^2}`$. The sum reaches two at closest approach and tends to four. The interval −b ≤ z ≤ b accounts for 1/√2 of the total. The signed full change along the impact axis is −4GM/b. The magnitude is 4GM/b for GM ≥ 0. The full-line Lean result leaves the finite primitive as a separate question.

**Emission and Fig. 2.** For the acceleration term in Eq. (57), set $`F=aK_\perp=\nabla_\perp\Phi_A`$ on the background ray and Δe′ = −F with $`\Delta e(0)=0`$. For the angular derivative *G* of the propagated pattern, Eq. (57) gives

```math
\int_0^s G F\,dr=-G(s)\Delta e(s)+\int_0^s G'\Delta e\,dr .
```

For a free primary the derivative of the fixed-position angular gradient along the ray gives the positive transverse source gradient. Exchanging the integrals in Eq. (58) supplies the displacement weight −(s−r), while the intrinsic angular term at emission has no such weight. Its size requires an emission bound. Applying the same calculation to the spatial contribution in Eq. (51) and adding gives the combined force $`\nabla_\perp(\Phi_A-\Phi_H)`$ in Eq. (45) on the admitted modes. After division by *s* > 0 the geometric efficiency is 1−r/s in front of the source and zero behind it. Integrating the last-scattering and true kernels over the **same** interval [0,s] gives $`s-s^2/(2\chi_{\ast})`$ and s/2. Their ratio $`2-s/\chi_{\ast}`$ equals 3/2 at half distance. A spectrum error additionally depends on the fields and their correlations.

**Observer and threading.** For fixed velocity, a single realisation can have nonzero first-order diagonal power change from neighbouring modes. Statistical isotropy makes their cross moments vanish in the full-sky ensemble mean. Equality under an intermediate change of threading instead requires common data on matched rays and fixed physical endpoints. The derivative of the moving screen supplies the $`Hv_\perp`$ term. The six emission and three reception coordinates leave four possible rank-enhanced derivatives under the stated bounds. For example, radial and transverse scales *n* and n² make the wavevector nearly transverse while the radial wavenumber grows without bound.

**Evidence.** Of 55 comparisons, 23 are inherited, 15 remapped, three revised, one editorial and 13 unresolved. The 193 additional links involve 100 distinct exports. The cumulative ledger has 203 comparisons and 615 links to 245 distinct exports. The [checks](scripts/test-coverage.py) include 60 endpoint integrals, 15 exact adjacent-mode projections with independent and correlated signs, a screen trace test and 20 foreground ratios. Inspection of the original PDF figures and checks of the revised TikZ sources agree on the profiles and distances. The optional source check tests 316 ordinates to the rounding of Fig. 1, all four source distances and both endpoints of the inset in Fig. 2. These tests assign no Programme II certificate.

**Reproduction at v2.0.30.** [Run 50787641963](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50787641963) at [091cb70aeebca6a7bc20c361c759b1eaf78aa8d8](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/091cb70aeebca6a7bc20c361c759b1eaf78aa8d8) restored 578 files. Independent reconstruction matched the source ZIP with SHA-256 `508b6deb2745c6b44f614a3c59b4c3cabcb335142b8110c88e40bf105329725a`. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. Separate local tests rejected deletion and duplication of each of the 670 rows and changes to any of the 615 evidence roles. For all 128 open or conditional rows the checker rejected unconditional transfer, omission of the missing argument and omission of the next test. It also rejected 322 individual changes to the plotted coordinates in temporary copies of the figures. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50787641963/artifacts/17432452704) has SHA-256 `75aaafecc31fe4626a160e7cebe94e3d117520b09ad1a641480d0fa96cd49aa6`.

## Weakly nonlinear transport across editions

**v2.0.29**

**v5 Sec. IV and App. J.** The [ledger](evidence/programme-ii/coverage.csv) compares V4-061–076 and V4-123 with V5-070–077 and V5-214–229. Eqs. (36)–(40) retain their numbers. The aligned calculation moves from v4 Eqs. (41)–(51) to v5 Eqs. (J1)–(J11). The weak-coupling estimate in v4 Eq. (86) becomes v5 Eq. (J12). The [equation map](evidence/programme-ii/equations.csv) records new labels for Eqs. (38), (40) and (J12). Tab. II was compared with Sec. III.

**What linearisation removes.** At ℓ > 3 every kinematic product in Tab. I has an anisotropic input. Linearisation about FLRW discards these products and both velocity products in the collision term. Expansion acting on a first-order multipole survives through its background value. The revision distinguishes the angular derivative that supplies a factor of rank from the bounded redshift and scattering terms. Acceleration and shear still redshift the monopole into a dipole and quadrupole. The angular derivative of that same monopole vanishes. Under the stated scalar assumptions, negligible rotation and geodesic CDM leave the leading shear pair in Eq. (39). A shear-free Newtonian threading leaves the acceleration pair. The perturbed spatial connection remains in the streaming derivative.

**Mean temperature.** To first order write $`\Pi=\Pi_0(1+4\tau)`$ with Π₀ proportional to T⁴. For zero linear collision monopole the sphere mean of Eq. (20) gives

```math
\frac{\dot T}{T}+\frac13 D^a\tau_a \simeq -\frac{\Theta}{3}.
```

Only the dipole contributes to the mean streaming term since $`\langle e^a e^b\rangle=h^{ab}/3`$. Subtraction therefore leaves **positive** dipole divergence in Eq. (37). The background part of $`4\dot T\,\tau/T`$ cancels expansion acting on the anisotropy. Streaming the monopole contributes $`-e^aD_a\ln T`$. These steps assume a positive mean and interchange of differentiation and angular averaging. The exact brightness theorem supplies a collision moment as input. A full quadratic temperature equation would also need the nonlinear fourth-root conversion.

**Scattering at finite rank.** The unpolarised rest-frame gain kernel is 3(1 + μ²)/4 with normalised solid angle. Its eigenvalues on the monopole, dipole and quadrupole are 1,0,1/10. Including loss gives quadrupole damping at 9/10 of the scattering rate. The baryon velocity sets the moving-frame dipole. The [1999 preprint, p. 12](https://arxiv.org/pdf/astro-ph/9808163#page=12) gives the scattering kernel and its integrated form in Eqs. (59)–(60) and the projected dipole and quadrupole in Eqs. (63)–(64). v5 Eq. (38) now gives both gains explicitly. Expanding $`n_E=\bar n_E(1+\delta_E)`$ once isolates the positive velocity-density source. The rest of the density modulation belongs to nonlinear scattering.

For the two explicit velocity products, division by 4Π₀ cancels the first-order brightness conversion on each input. v5 Eq. (40) then retains the two weights from Eq. (16) at ℓ > 3. The lower input has weight one. For the upper input,

```math
c_\ell=\frac{\ell+1}{2\ell+3},\qquad \frac12-c_\ell=\frac{1}{4\ell+6}.
```

At rank four this gives 5/11 in place of the older limiting value 1/2. Both coefficients are bounded. The vector projection checks the angular factor, while the full boosted Thomson law and its temperature remainder still require separate proofs.

**Aligned amplitudes.** Eqs. (J1)–(J6) use one common axis. Multiplying the upper angular coefficient by the corresponding one- or two-index contraction gives the exact outer coefficient for that axis. After division by ℓ the two upper weights approach 1/4 for acceleration and 1/16 for shear. The lower weights approach −1. The exact shear projection also has a preserving term. Replacing a three-dimensional convolution by a radial integral is a separate assumption. For two perpendicular unit wavevectors the magnitude of their difference is √2 whereas the difference of their magnitudes is zero. The aligned angular identities cannot recover this missing dependence or justify exchanging a rank limit with a source integral.

**Growth and propagation.** The two-fluid flux balance gives $`v_C=-4\rho_R v_R/(3\rho_C)`$ in the energy frame. With bounded radiation velocity the discrepancy is controlled by the radiation fraction. Vacuum energy contributes no enthalpy. Dropping the flux gradient in [Gebbie, Dunsby and Ellis, Eq. (29)](https://arxiv.org/pdf/astro-ph/9904408#page=9) requires the energy-frame condition. Applying the result in CDM needs the matter-era approximation and control of the neglected gradients.

For a fixed comoving label q = ak, assume the transported harmonic, no slip, $`\rho_m=\rho_{m0}a^{-3}`$ and $`\Phi_H=\Phi_{H0}D/a`$ with $`q^2\Phi_{H0}=\rho_{m0}\Delta_0/2`$. The Hessian amplitude $`X=-k^2\Phi_H`$ is then $`-\rho_m D\Delta_0/2`$. Differentiating it gives $`\dot X+3HX=-\rho_m\dot D\Delta_0/2`$. Thus Eqs. (J9)–(J11) give $`\sigma=-D'\Delta_0/a`$ and $`a\sigma\,d\eta=-\Delta_0\,dD`$ under these assumptions. Holding physical *k* fixed during the derivative loses the derivative of a⁻². Changing a radial integration variable would additionally transform its measure and limits.

In Einstein–de Sitter the fraction of this local weight at *z* < 1 is $`1/[2(1-a_{\ast})]`$ for $`0<a_{\ast}<1/2`$. The quoted half is the negligible-start limit. At $`a_{\ast}=1/1100`$ the fraction is 550/1099. The displacement of an emission point also depends on the distance from the lens to the source.

**Weak coupling.** [Hu and White, Eq. (4)](https://arxiv.org/pdf/astro-ph/9507060#page=2) gives the constant-source spherical Bessel integral. Sampling an evolving source at $`q(\eta_0-\eta_\ell)\simeq\ell`$ requires an additional approximation. In Eq. (J12) the two positive magnitudes divided by √ℓ tend to one. The corresponding two-step shear magnitudes tend to 1/2 after the same division. Their signs are opposite within each pair. At fixed *q* the separation of the two sample times is approximately 2/q for acceleration and 4/q for shear. Increasing the rank alone does not shrink either separation. The revision requires both the source and damping to vary negligibly across the samples. Halving one sample leaves a leading residual even with equal limiting magnitudes.

**Checks and scope.** The [comparison tests](scripts/test-coverage.py) cover 24 mean rates, 108 rest-frame scattering projections, 2,042 pairs of aligned weights over ranks 4–1,024 and 24 growth derivatives. The growth tests use prescribed powers of the scale factor to test the differentiation, independently of whether those powers solve a growth equation. The [direct Legendre integrations](scripts/test-aligned.py) remain in the build. The 34 additional comparisons comprise five inherited, nine remapped, six revised, three editorial or relocated and eleven unresolved relations. The 57 rows include 43 links from Sec. IV and two from V4-123, reaching 28 distinct declarations in seven groups. Twelve rows have no direct witness. The cumulative ledger contains 148 comparisons and 422 links to 200 distinct declarations in 20 groups. No new certificate is assigned.

**Reproduction at v2.0.29.** [Run 50733601022](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50733601022) at [a9fd0adfc9a5b54faf4d8ba8515a259197ef456e](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/a9fd0adfc9a5b54faf4d8ba8515a259197ef456e) restored 578 files. Independent reconstruction matched the source ZIP with SHA-256 `05fb618b2938cbb23b387d9e5b65409f84eff3c5e357354aad15a3f986515e99`. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. In a separate local test the checker rejected deletion and duplication of each of the 466 rows and changes to any of the 422 evidence roles. For every one of the 104 open or conditional rows it rejected unconditional transfer, omission of the missing argument and omission of the next test. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50733601022/artifacts/17409539235) has SHA-256 `0c9e17658f8bf4958efde68dfbb4e2ad6fa3f8a87847f724e7ceea1c267f04db`.

## Radiation hierarchy across editions

**v2.0.28**

**What survives in Sec. III.** The [comparison](evidence/programme-ii/coverage.csv) follows V4-027–060 and V5-032–066 and brings V4-077–079 forward to meet V5-067–069 at Tab. II. Eqs. (12)–(35) retain their numbers and mathematical content. Eq. (16) is rebroken, the nonlinear subscript in Eqs. (21) and (22) is typeset upright and Eq. (33) explicitly excludes the contracted index from symmetrisation. Eqs. (34) and (35) still have no labels. The revised Tab. I is a separate TeX input. Its six rows have the same coefficients.

**Brightness and temperature.** The first three angular normalisations are 4π, 4π/3 and 8π/15. The fourth root in Eq. (14) then gives 3/4 and 15/8 for the first-order flux and stress contributions relative to the density. The distinction between the means matters already for two equal areas at temperatures 1+s and 1−s, with 0 < s < 1. The mean temperature is one while the mean fourth power is 1 + 6s² + s⁴. Eq. (15) is a linear conversion. Application to an infinite sky still requires control of the projections and the remainder.

**From the geodesic to Tab. I.** The isotropic expansion in the direction equation is parallel to the ray and disappears under screen projection. In the energy equation it contributes the dilution term. With both energy boundaries zero the integrated derivative supplies the four in the left-hand redshift weight 4r. Differentiating a direction polynomial of input rank *n* gives the angular weight nr+t after transposition to the left. Both raised terms have *r* = 1 and *t* = 0, so acceleration from ℓ − 1 and shear from ℓ − 2 give +ℓ+3 and +ℓ+2. The rotation row has *r* = 0 and the chosen orientation gives −ℓ. After transposition to the source the five growing weights divided by rank tend to −1, +1/2, −1, +1/4, +1 in the order of the acceleration pair, shear pair and rotation. These limits alone imply no stability result for the coupled evolution.

**An independent quadrupole projection.** The complete table assumes ℓ > 3. The printed type of [the mixed shear row](evidence/sky-observation/exported-types.json) uses ℓ = m+2 and allows *m* = 0. Take symmetric trace-free matrices S,T,U for the shear, input and test. Put $`s=e^\top S e`$, $`t=e^\top T e`$, $`u=e^\top U e`$ and $P=(ST):U$. For the uniform angular mean, the test of a quadrupole is normalised by 15/2. Direct integration gives

```math
\frac{15}{2}\langle 4stu\rangle=\frac{16}{7}P,\qquad
\frac{15}{2}\langle -2[(Se)\cdot(Te)-st]u\rangle=-\frac{6}{7}P .
```

Thus the left-hand coefficient is 10/7. The [test](scripts/test-coverage.py) pairs Cartesian indices in the fourth and sixth sphere moments. It runs over all 125 triples of a five-element basis, including 24 nonzero pairings. Trilinearity extends the result to arbitrary triples. This tests one kinematic term independently of a high-rank extrapolation. It leaves the full quadrupole evolution and the Thomson kernel as separate questions.

**Comparison with the cited preprint.** In [Maartens, Gebbie and Ellis, astro-ph/9808163v2, Eq. (70)](https://arxiv.org/pdf/astro-ph/9808163#page=13), each acceleration and shear energy operator has the form $`-r E^{1-p}(E^p F)'`$. With energy weight E³ its integral is $`r(4-p)\Pi-r[E^4F]`$. The following values use the left-hand convention and zero boundary term. Here $`c_2=(\ell+1)(\ell+2)/[(2\ell+3)(2\ell+5)]`$.

| Input | *r* | *p* | Integrated weight |
|---|---|---|---|
| Acceleration from ℓ − 1 | 1 | 1−ℓ | ℓ + 3 |
| Acceleration from ℓ + 1 | $`(\ell+1)/(2\ell+3)`$ | ℓ + 2 | $`-(\ell+1)(\ell-2)/(2\ell+3)`$ |
| Shear from ℓ − 2 | 1 | 2−ℓ | ℓ + 2 |
| Shear from ℓ + 2 | c₂ | ℓ + 3 | −(ℓ − 1)c₂ |
| Shear from ℓ | $`2\ell/(2\ell+3)`$ | 3/2 | $`5\ell/(2\ell+3)`$ |

The 660 exact integrals use ranks 4–36, all five rows, three polynomial profiles with vanishing boundary terms and one with a nonzero endpoint. The positive sign of the raised shear term differs from the printed negative sign in [Eq. (71)](https://arxiv.org/pdf/astro-ph/9808163#page=14), [Eq. (88)](https://arxiv.org/pdf/astro-ph/9808163#page=15) and [Eq. (90)](https://arxiv.org/pdf/astro-ph/9808163#page=16). The monopole contributions in [Eq. (87)](https://arxiv.org/pdf/astro-ph/9808163#page=15) and Eq. (89) have positive acceleration and shear signs. The diagonal shear term in Eq. (89) is printed as 2/7.

**Citation discrepancy at V5-064.** The v1.2.5 footnote at lines 760–764 attributes an extra factor 2ℓ+5 to the contracted acceleration denominator in preprint Eq. (71). On p. 14 of the cited v2 PDF the denominator there is 2ℓ+3, in agreement with Eq. (70) after integration and with Tab. I. The additional factor occurs in the double shear contraction. This finding concerns the attribution in the footnote. No change to Eq. (16), either frozen manuscript or the independent readings follows from it.

**v5 Tab. II.** The revised table moves from v4 Sec. V to v5 Sec. III. It distinguishes two scalar contributions that are equal in the static weak-field no-slip limit. Tensor shear uses the same angular operator but the tensor connection and amplitude need separate input. The scalar Born gradient has zero curl for commuting screen derivatives. A second-order scalar deflection acting on first-order temperature contributes at third order. The table does not compute a tensor curl. Emission and receiver modulation require their own bounds, and near transversality alone cannot supply a uniform radial bound. The estimate of a change of order 0.1% in the temperature–polarisation cross spectrum around ℓ = 1000 comes from [Hu and Cooray](https://arxiv.org/abs/astro-ph/0008001). It is an external model estimate. Collision terms retain their own velocity ordering.

**Extent of the comparison.** The 55 additional comparisons comprise 30 inherited, six remapped, one revised, three editorial or relocated and 15 unresolved relations. Their 164 rows include all 131 Sec. III links and 22 Tab. II links, reaching 94 distinct declarations in 11 groups. Eleven rows have no direct witness. Cumulative totals are 114 comparisons, 377 links and 199 distinct declarations in 20 groups. The ledger preserves the earlier rows. The angular projections leave open the derivation of the complete spatial streaming and collision terms and the control of an infinite hierarchy.

**Reproduction at v2.0.28.** [Run 50731064198](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50731064198) at [648a401631f2d24c283a50e40fa3ce0b3c829fe1](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/648a401631f2d24c283a50e40fa3ce0b3c829fe1) restored 578 files. Independent reconstruction matched the source ZIP with SHA-256 `18596e0cd5021d366e5fbc3c63853efaab92c0b7ecca0366a0471755b3ae8484`. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. In a separate local test the checker rejected deletion and duplication of each of the 409 rows and changes to any of the 377 evidence roles. For every one of the 86 open or conditional rows it rejected unconditional transfer, omission of the missing argument and omission of the next test. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50731064198/artifacts/17408258149) has SHA-256 `6f58ac673a7d4547d158908354c157fc38584a5d058bc975f1efa948a15f87e9`.

## Conventions across editions

**v2.0.27**

**What changes in Sec. II.** The [comparison](evidence/programme-ii/coverage.csv) covers V4-012–026 and V5-012–031. The [equation numbers and labels](evidence/programme-ii/equations.csv) agree for Eqs. (1)–(11). After removing spacing and labels the only difference inside these displays is the final punctuation of Eq. (5). The qualifications in the prose and in Tab. III matter for the scope of the results.

**Spatial projection and ordering.** With $`u^a u_a=-1`$, the rest metric is positive definite on the rest space and has *u* in its kernel on spacetime. The revised definition of $`D_c X_a`$ projects both indices. For example, in a Minkowski plane choose an orthonormal pair $`u=(\cosh\chi,\sinh\chi)`$ and $`X=(\sinh\chi,\cosh\chi)`$. Where X(χ) = r, one has $`\nabla_X X=r u`$. A spatial derivative direction alone leaves the entire timelike component, whereas the projected derivative vanishes. This distinction also matters when the observer varies. The convention for first-order amplitudes separates the power of ϵ from the factor of ℓ in a direction derivative. It gives no uniform estimate for omitted terms as the rank changes.

**Two occurrences of the same weight.** In Eq. (7) the contraction of a unit direction with a rank ℓ + 1 PSTF product gives $`(\ell+1)/(2\ell+1)`$. In Eq. (4) the divergence of a spatial harmonic gives the same weight times +k. For a real plane wave Q = cos θ with $`D_a\theta=k n_a`$ and constant unit $`n_a`$ on a flat slice, Eq. (2) gives the coefficient $`\cos(\theta-\ell\pi/2)`$ multiplying the PSTF product of *n*. Differentiating this coefficient raises the rank with −k after projection. Differentiating the next coefficient returns +k times the original one, and contracting the inserted direction supplies the weight. At target rank zero the divergence is +kQ. The normalisation excludes the homogeneous mode.

The [exact rational checks](scripts/test-coverage.py) construct the trace-free polynomials independently at successive ranks by cancelling their auxiliary Laplacian. They test the divergence and gradient signs at target ranks 0–32 for two nonzero wavenumbers and two phases. T01 supplies the angular contraction. The cosine calculation in T13 checks the gradient and trace-free Hessian for that mode. Neither establishes the flat spatial recurrence for a general Helmholtz eigenfunction. This requires commuting the spatial derivatives and controlling traces. A mode sum needs separate convergence hypotheses. At fixed comoving label q = ak the factors of *a* cancel in $`k^{-1}D_a`$ in a transported FLRW frame. The projected time derivative still needs its commutator. The phase convention now appears in App. A.

**Threading.** The screen variation in Eq. (9) retains the contribution $`Hv_\perp`$ from the moving projector. The kinematic recombination assumes the acceleration, shear and vorticity variations of Eq. (8). An observer velocity at one event does not fix its spatial gradient. The exact pointwise boost, the screen variation and the common transport argument have different hypotheses. The [opening comparison](#opening-claims-across-editions) records the additional operator identity needed for arbitrary mass-shell functions. For geodesic CDM and vanishing Newtonian scalar shear, Eq. (10) follows on imposing the tilt laws. Recovering an acceleration gradient from its trace-free derivative also requires excluding the kernel. For example, adding a linear potential on a flat patch preserves the Hessian but changes the gradient. Tab. III C2.6 restricts the inference to nonzero flat scalar modes or appropriate boundary data.

**Shear and curvature.** The revised account following Eq. (11) makes a second route explicit. Electric Weyl curvature enters shear propagation. In a shear-free, irrotational threading the Gauss relation also gives $`^{(3)}R_{\langle ab\rangle}=E_{ab}+\pi_{ab}/2`$. Thus even with zero anisotropic stress a nonzero $`E_{ab}`$ can enter free streaming through the spatial connection while the explicit scalar shear term vanishes. The projected Gauss algebra assumes the field relations. Constructing the connection requires further geometric input. For a first-order tilt and first-order electric Weyl tensor about FLRW, the induced magnetic part is at most second order and can vanish for a symmetry direction. The [boost examples](scripts/test-threading.py) do not derive the general observer transformation. The intensity coefficients apply to supplied tensor shear, while the tensor amplitude and spatial connection require independent data as in App. E.

**Extent of the comparison.** The 32 Sec. II comparisons comprise 11 inherited, two remapped, four revised or strengthened, one new, four editorial or relocated and ten unresolved relations. The 134 additional rows include all 122 links to 98 distinct declarations in 14 groups and 12 rows without a direct witness. Together with the opening this gives 59 comparisons, 224 links and 145 distinct declarations in 20 groups. The earlier ledger rows are unchanged. The [scalar](scripts/test-scalar-modes.py), [curvature](scripts/test-curvature.py) and [tensor](scripts/test-appendix-e.py) checks remain independent of this classification. No new certificate follows from a numerical check or an inherited coefficient.

**Reproduction at v2.0.27.** [Run 50728656415](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50728656415) at [3442e4337ed6b662d4a96096fe1deb49753ffbcc](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/3442e4337ed6b662d4a96096fe1deb49753ffbcc) restored 578 files. Independent reconstruction matched the source ZIP with SHA-256 `5003c73a1b6a21352afbf2c20876ad150b7957325ffe74d3ad29603b4501a110`. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all 26 test scripts passed. In a separate local test the checker rejected deletion and duplication of each of the 245 rows and changes to any of the 224 evidence roles. For every one of the 62 open or conditional rows it rejected unconditional transfer, omission of the missing argument and omission of the next test. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50728656415/artifacts/17407996713) has SHA-256 `10148936520d4bb70555990d7bf82f61385875ba0bfa352ba29529a71af2902c`.

## Opening claims across editions

**Step 4 · v2.0.26.** The [comparison](evidence/programme-ii/coverage.csv) covers the abstracts and introductions, V4-001–011 and V5-001–011. The passages cited here explain what each opening statement requires. Their own section reviews remain ahead.

| v1.1.6 | v1.2.5 | Physical comparison |
|---|---|---|
| V4-001–002 | V5-001, 007 | The angular derivative annihilates the monopole. At fixed rank its product with first-order kinematics starts at second order. The six high-rank coefficients agree. Non-recovery from a linear solution is a separate claim about evolution. |
| V4-003, 011 | V5-003, 009 | The receiver measures the same distribution along matched rays. v4 Eq. (75), now v5 Eq. (64), gives the retained angular relabelling. App. I also transforms the differential operator. A velocity at one event cannot determine the shear there. |
| V4-004, 010 | V5-002, 011, 152 | The displacement in v4 Eq. (56), now v5 Eq. (45), uses the difference of the two scalar potentials. The angular efficiency is (s−r)/s at a positive source distance *s* for 0 ≤ r ≤ s. App. H distinguishes changing that weight from changing the order of integration. |
| V4-005 | V5-004, 006 | The revised abstract makes centring explicit. Independence from the source and its derivative permits factorisation. The squeezed cancellation has additional smoothness and lens-tail hypotheses. |
| V4-006, 010 | V5-005, 148, 153 | Independent sampling preserves common finite first and second moments even for a many-to-one map. The spectral integral requires its own integrability assumptions. Individual powers can change. |
| V4-007–009 | V5-008, 010, 112 | Gauge invariance is qualified at first order. Bounded local redshift weights do not determine the Rees–Sciama amplitude. A radial wavenumber can grow even as its ratio to the transverse wavenumber falls. |

**Where the proofs stop.** [T10](CMBLean/FixedEndpoint.lean) compares supplied solutions on the same selected characteristics. App. I, Eqs. (I1)–(I4), requires a pullback acting on arbitrary test functions. With $`D=E_C/E_N`$, normalising by photon energy introduces $D^{-1}$. This is why D⁴ in the brightness transformation gives D³ on the transformed transport equation. Checking solutions alone would hide this factor because the collisionless residual vanishes.

[T14](CMBLean/LineOfSight.lean) exchanges two integrals over the same foreground triangle. In Eq. (H5) the integrand changes. For example, take sources at distances 2 and 4 with unit transverse slopes and a unit lens kick at distance 1. The sum of the two efficiencies is 1/2 + 3/4 = 5/4. Using the farther source for both gives 3/2. A kick at distance 3 reaches only the farther source. These comparisons give no sign for a spectral bias.

**Reading the ledger.** The 27 comparisons occupy 111 rows. There are 97 original opening links and five further links from V4-105, 108 and 111. These 102 links reach 71 distinct declarations in 17 groups. The other nine rows record changes, inputs or missing arguments with no direct declaration. A dash marks an absent counterpart, unavailable evidence or an inapplicable field. Follow each local key to the [earlier](evidence/programme-ii/v1.1.6-claims.csv) or [revised](evidence/programme-ii/v1.2.5-claims.csv) text coordinates. The derivation columns give supporting keys. Use the qualified declaration to look up the [printed type](evidence/sky-observation/exported-types.json), [transitive axioms](evidence/sky-observation/axioms.json) and [dependencies](evidence/programme-ii/v1.1.6-dependencies.csv). The original role distinguishes a result, support or a limit of applicability. “Within scope” refers only to the listed implication under the recorded hypotheses. [Classification](VERSION_POLICY.md#91-intake-and-gap-analysis) assigns no new certificate.

The [comparison tests](scripts/test-coverage.py) check both directions and distinguish the Doppler powers, a velocity from its gradient, and source-dependent remapping from common remapping. The reference checks for [angular weights, sampling and cancellation](scripts/test-opening.py) and [the introduction](scripts/test-introduction.py) remain in the build. Provenance is a textual comparison of the two versions. Historical and numerical claims from the cited literature remain external inputs.

**Reproduction at v2.0.26.** [Run 50655934162](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50655934162) at [5b73f5e9ed20d2ca935391d9f0bcfdae5860e60b](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/5b73f5e9ed20d2ca935391d9f0bcfdae5860e60b) restored 578 files. An independent reconstruction matched the source ZIP with SHA-256 `ce652c2edea4aac8a7366bce64cfd8bef2ed937378436c1ef008d25005fc7897`. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and 26 test scripts passed. Local checks rejected deletion and duplication of each of the 111 rows, changing any of the 102 evidence roles and assigning any of the 21 open or conditional rows unconditional coverage. They also rejected removal of either the missing argument or its next test from each of these rows. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50655934162/artifacts/17379115476) has SHA-256 `f83e56492879173102816d23776f4f25fc7c7e1323b62ce18ea2c165f0c18c82`.

## Independent reading of v1.2.5

**Paper 1 · arXiv v5 · manuscript v1.2.5.** The following review uses this edition’s numbering.

**Step 3 · v2.0.25.** The [reading](evidence/programme-ii/v1.2.5-claims.csv) starts from the [frozen manuscript](SOURCE-RECOVERY.md#public-manuscript-intakes). The statements and their individual evidence requirements were written from this edition before using the equation and label indexes to check coverage. V5 numbers identify observations in source order. They assign no proof status. A repeated conclusion can require different evidence in the abstract, derivation and limiting example.

| Observations | Physics | Evidence needed |
|---|---|---|
| V5-001–031 | Angular transport, ordering and choice of congruence | Separate the first-order tilt from the magnetic Weyl term it can induce at second order. |
| V5-032–077 | Radiation moments and scattering | Derive the signed angular weights, the energy boundary term and the range of the collision approximation. |
| V5-078–112 | Scalar bending | Recover the distance factor from the displaced source. Show how component normalisation removes longitudinal transport and state the kernel excluded when identifying the curvature potential. |
| V5-113–138 | Frame covariance | Distinguish the Doppler dipole at corresponding directions from neighbouring-rank mixing in each frame’s own angular coordinates. |
| V5-139–157 | Power and scope of the conclusions | Separate the cubic moment test, the two quartic terms, the smooth-spectrum expansion and variance under independent sampling. Check the reported numerical comparisons separately. |
| V5-158–192 | Apps. A–G | Check the conventions, spectral tests, screen shift, tensor obstruction, signed point-mass integral and radial bounds in the nine-component map. |
| V5-193–200 | App. H · distributed emission | Distinguish excess foreground weight from deflectors behind the source. Neither geometric weight ratio determines a power-spectrum bias. |
| V5-201–213 | App. I · transport between frames | Derive the affine pullback, the inverse Doppler factor after energy normalisation and the compensation by free streaming. Match the physical endpoints before comparing skies. |
| V5-214–229 | App. J · local amplitudes | Check the common-axis contractions and growth measure before propagation. The radial estimate alone does not specify a general three-dimensional convolution. |

**Two qualifications for comparison.** In App. G a nearly transverse mode can still have a growing radial wavenumber. The bounded radial estimate needs its own justification. In App. J, for Einstein–de Sitter growth D = a and $`0<a_{\ast}<1/2`$, the fraction of the local shear weight accumulated below *z* = 1 is $`(1-1/2)/(1-a_{\ast})`$. It tends to one half as $`a_{\ast}`$ tends to zero. This concerns the local source before the distance weighting of the displacement.

**Coverage.** The [inventory test](scripts/test-reading.py) checks 116 numbered rows and 164 labels, including three figures and four tables. Each coordinate belongs to the first observation spanning it. Lines refer to the main TeX file, with included sources named separately. Eqs. (34), (35), (77), (J3), (J4) and (J9) have no labels. The two middle rows of the common display (J2)–(J5) are located by their individual lines. The numerical claims in App. C and the reproducibility statement specify tests to reproduce. Attribution, acknowledgements, disclosure, declarations and typesetting supply context and make no additional physical claims. The bibliography identifies external results whose verification requires the cited sources.

**Numerical checks of the reading.** In Fig. 1, all 316 sampled points agree with the signed primitive of App. F plotted in magnitude. Fig. 2 has the four expected source endpoints and the inset follows 2−x. The 77 points in Fig. 3 agree with the two finite coefficients and their difference in the order plotted. The largest vertical discrepancy in Figs. 1 and 3 is below 0.00006 bp at the stored precision.

In App. C, taking the reference multipole as one, the check evaluated the unexpanded convolution with Gauss–Legendre radial quadrature and equally spaced angles. For indices zero through four and *r* equal to 0.025, 0.05, 0.1, 0.2 and 0.4, doubling the grid from 80 × 512 to 160 × 1024 changed the normalised residuals by less than $`6\times10^{-15}`$. The five values at 0.025 reproduce the printed values. At r = 0.4 the index-four residual is 0.558941. The quoted Gaussian feature errors of 0.92% and 29.1% use the magnitude of the Taylor prediction as denominator. With 160 outer radial nodes, 80 lens nodes and 256 angles, the integrated residual relative to the gain is $`-1.42\times10^{-3}`$ and $`-1.38\times10^{-12}`$ at cutoffs four and eight. These checks use the prescribed test spectra. They assign no Lean status.

**Reproduction at v2.0.25.** [Run 50653824762](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50653824762) at [22365ab49393bf919e9035265cee3a5bcf5c0673](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/22365ab49393bf919e9035265cee3a5bcf5c0673) restored 576 files from the source ZIP with SHA-256 `32d255d16555c48ed55a02f4953b03497d46e55c3e0ae77ff773b1116b392c10`. The independent reconstruction matched that digest. The compiled references and 25 test scripts passed. All 563 printed types and transitive axiom sets agree with Programme I. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50653824762/artifacts/17377518211) has SHA-256 `6c12f028247e0ad705cd389b77fd203360327e3d4b60e50e47c6f909f06bb7a1`. Local omission tests rejected each of 229 missing rows, 229 blank evidence requirements, 116 missing equation numbers, 164 missing labels and seven missing display links.

## Reconciliation of exports and claim links

**Paper 1 · arXiv v4 · manuscript v1.1.6.** The following review uses this edition’s numbering.

**v2.0.24 · Step 2 complete for v1.1.6.** The [164 observations](evidence/programme-ii/v1.1.6-claims.csv) retain their [assessments](evidence/programme-ii/v1.1.6-evidence.csv). There are 92 results proved within scope, 48 partial results and 24 inputs. The [1,127 links](evidence/programme-ii/v1.1.6-links.csv) remain unchanged. The question here is how the 563 released declarations and 26 claim-to-group relations support those assessments.

### Which exports enter the comparison?

The [export register](evidence/programme-ii/v1.1.6-exports.csv) retains each declaration's original claim, module and manuscript anchor. Read each path from left to right, from the result to the exports it references. A one-name path identifies a starting point. The register selects one shortest path, breaking ties by declaration name. The [dependency table](evidence/programme-ii/v1.1.6-dependencies.csv) retains other paths and distinguishes statement references from proof references.

| Class | Count | Interpretation |
|---|---:|---|
| Named | 357 | Appears in at least one observation link. The roles include inputs, boundaries and two pilot calculations. A named export need not be a final result. |
| Dependency | 139 | Reached from a named declaration through proof references, without a separate observation link. |
| Separate | 42 | Outside those 496 declarations and not referenced by another member of the remaining set. |
| Auxiliary | 25 | Reached from one of the 42 separate results while remaining outside the observation paths. |

Following both statement and proof references from the 357 names reaches the same 496 exports as following proof references alone. Each step uses the first exported declaration reached after traversing any intervening helpers. A reference records use in the compiled expression. It does not establish logical necessity. The remaining 67 are all recorded under C1. Each has an individual scope note. Their paths are separate so that neither a parallel proof nor a low-rank check is counted as additional manuscript coverage.

For example, [quadratic recovery](CMBLean/Polarization.lean) needs symmetry. A nonzero skew matrix can have zero quadratic polynomial. The [harmonic quadratic result](CMBLean/QuadraticEquivalence.lean) gives a unique STF representative under the degree and harmonicity hypotheses. The [rank-one longitudinal split](CMBLean/ShearLongitudinal.lean) supplies the dipole case with its 2/5 term. The [isometry results](CMBLean/SpatialIsometry.lean) transport the spatial projector, without supplying the observer change of T08. These are distinct contributions even where their original manuscript anchor is shared.

### How do the groups serve more than one claim?

The [group register](evidence/programme-ii/v1.1.6-groups.csv) agrees with both [claim coverage](claim-coverage.csv) and the [certificate groups](certificate-groups.csv). It gives one representative witness per relation. The full hypotheses remain in [the contracts](CONTRACTS.md). All eight claims and all 21 groups occur. Twenty-two relations have a result linked under the declaration's own claim. Four require the following distinctions.

| Relation | Evidence | Scope |
|---|---|---|
| C2–T16 | [Aligned residual](CMBLean/AlignedResidual.lean), V4-106, recorded under C1 | Under alignment the scaled coefficient residual tends to −1/2. The two stencils act on different neighbours. A coefficient comparison cannot establish equality on arbitrary sequences. T10 supplies the separate fixed-receiver result. |
| C4–T15 | [Point-mass magnitude](CMBLean/PointMass.lean), V4-157, recorded under C3 | With positive impact parameter, opposite gradients and nonnegative GM, the whole-line magnitude is 4GM/b. This checks the force normalisation. The finite-source weight (s−r)/s comes from [T14](CMBLean/LineOfSight.lean), V4-089. |
| C8–T03 | [General shear operator](CMBLean/SkyShear.lean), V4-026, uses `t03_angular_reductions` recorded under C1 | The compiled proof uses the general PSTF reduction for specified shear. A scalar mode axis is unnecessary. Tensor evolution and amplitude remain outside scope. |
| C8–T10 | [Arrival variation](CMBLean/SkyShear.lean), V4-135, uses [fixed endpoint arrival](CMBLean/FixedEndpoint.lean), V4-003, recorded under C2 | Pointwise equality on the same family of selected rays transfers the derivative when it exists for one solution. The common sources and endpoints are essential. |

The last two relations appear in the compiled proof references of `sky_shear_operator` and `sky_frame_variation`, respectively. The first two are contractual comparisons. Neither requires inserting a new reference into a Lean proof or assigning a declaration to a second original claim.

The [reconciliation check](scripts/test-reconciliation.py) verifies the paths, recorded roles, statement and axiom inventories, group witnesses and both compiled uses. [Step 3](#independent-reading-of-v125) began with a blank claim list and the frozen v1.2.5 source. No v1.1.6 result has yet been assigned to that edition.

**Verified v2.0.24 reconciliation.** [Run 50650960971](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50650960971) at [3a999cd1f278e7cb6c30ed3af68b5a55465a950d](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/3a999cd1f278e7cb6c30ed3af68b5a55465a950d) restored 574 files. The independently assembled ZIP for this commit matched SHA-256 `e0de2f4bb6bbd430e85628f4031feb69d40222de1696f000198af610eac5ee14`. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all twenty-four test scripts passed. Independently traversing the 1,836 compiled constants without stopping at exported declarations recovered the same 496 exports from the 357 names. Adding the 42 separate results reached all 563. Local checks rejected each of 563 single export deletions and 26 single relation deletions, plus 24 changes to paths or attribution, four false direct assignments and two missing compiled uses. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50650960971/artifacts/17377015483) has SHA-256 `547c8192789d259b47c70aab80de5388db8b4eea5b73d389e9c2b6c004c5e3bc`.

**README presentation.** At the close of this reading the [six review rows](README.md#current-situation) replaced the historical paragraphs between the opening Programme II paragraph and Programme I. The row counts were checked against the 164 observations, each appearing once. Checkpoint v2.0.2 covered V4-013, V4-019–020, V4-027–076 and V4-115–123, so it appears in three rows. The source and audit links are retained. This table summarises v1.1.6 only.

### V4 review index

The [v1.1.6 source reading](#programme-i-manuscript-reading) numbers the observations in manuscript order. The [README](README.md#current-situation) gives selected physical results for each range. Its claim numbers refer to those results. The table below counts all observations in each range and links to the [full review](#programme-ii-source-review).

| Observations | Review of manuscript v1.1.6 | Lean checkpoints | Proved within scope | Partial | Inputs |
|---|---|---|---:|---:|---:|
| V4-001–026 | [Opening claims](#abstract-and-opening-claims), [metric](#introduction-and-metric-conventions), [scalar harmonics](#order-counting-and-scalar-harmonics) and [threading](#threading-and-weyl-projections) | v2.0.2, v2.0.20–23 | 11 | 5 | 10 |
| V4-027–076 | [Radiation hierarchy and angular couplings](#hierarchy-evidence-for-v116) | v2.0.2 | 24 | 19 | 7 |
| V4-077–105 | [Observed sky](#tab-ii-and-changes-of-frame), [source distance](#newtonian-pair-and-source-distance), [connection](#spatial-connection-and-bending), [curvature](#curvature-potential-and-equal-bending), [endpoints](#bulk-and-endpoint-terms) and [distributed emission](#nine-components-and-distributed-emission) | v2.0.3–8 | 17 | 10 | 2 |
| V4-106–123 | [CDM shear](#fig-3-and-the-cdm-shear-triple), [angular labels](#angular-labels-and-physical-endpoints) and [aligned modes](#aligned-calculation-and-its-limits) | v2.0.2, v2.0.9–10 | 14 | 4 | 0 |
| V4-124–137 | [Remapping](#remapping-and-fourth-order-power), [ensemble variance](#squeezed-residual-and-ensemble-variance) and [interpretation](#interpretation-and-reproducibility) | v2.0.11–13 | 8 | 4 | 2 |
| V4-138–164 | Apps. [A–B](#conventions-and-the-single-trace), [C](#fourier-substitution-and-angular-average), [D](#threading-shift-along-a-ray), [E](#tensor-shear-and-spatial-curvature), [F](#total-bending-and-the-point-mass-limit) and [G](#table-iv-and-the-nine-components) | v2.0.14–19 | 18 | 6 | 3 |
| **164** | **[All observations](evidence/programme-ii/v1.1.6-evidence.csv)** | **[v2.0.24](#reconciliation-of-exports-and-claim-links)** | **92** | **48** | **24** |

## Threading and Weyl projections

**v2.0.23 · V4-021–026.** Secs. II E–F, lines 398–523 of [v1.1.6](evidence/programme-ii/v1.1.6-claims.csv), complete the observation list. Three comparisons require different data. A tilt at one event changes the observed photon labels. Its gradient affects the local rate. To compare observed skies one must also specify the ray, source and physical endpoints.

**V4-021 · Kinematics · input.** Write $`L_{ij}=D_j v_i`$ in an oriented orthonormal triad. Eq. (8) supplies $`\delta A=\dot v+Hv`$, $`\delta\sigma=\mathrm{PSTF}\,L`$ and $`\delta\omega=-\mathrm{curl}\,v/2`$. See [Maartens, Gebbie and Ellis](https://arxiv.org/pdf/astro-ph/9808163#page=6) after Eq. (18) and App. A. The [kinematic calculation](CMBLean/MovingScreen.lean) takes the acceleration, symmetric trace-free part and oriented curl pairing as hypotheses. The [rotation sign](CMBLean/Rotation.lean) matters. For $L(x,y,z)=(-y,x,0)$ the shear vanishes, yet for e = (1, 0, 0) the rotation term gives (0,1,0).

**V4-022 · Direction rate and endpoint data · proved within scope.** Before screening, the shear and rotation increments sum to $`Le-(\mathrm{tr}\,L)e/3`$. The radial term drops out under $`P=I-e\otimes e`$. At the common FLRW member the [two T08 calculations](CMBLean/MovingScreen.lean) give

```math
P\,\delta K=P(\dot v+Le+Hv).
```

Varying the screen contributes +H Pv to the rate after division by −E. This term is already present in the acceleration increment and enters once. Separately, [T10](CMBLean/FixedEndpoint.lean) reconstructs the same momentum and integrates the common scalar source on the selected characteristic. With matching emission data and the same physical receiver, the arrival distribution and the corresponding multipole tests agree under their hypotheses. Eq. (9) alone cannot establish the full phase-space operator identity. The [earlier comparison](#tab-ii-and-changes-of-frame) retains that qualification. In a collinear control the intermediate Doppler ratios telescope, while changing the receiver or integrated source changes the result.

**V4-023 · Newtonian and CDM choices · partial.** Take the tilt from the Newtonian congruence to CDM. With $`\sigma_N=0`$ in the scalar sector and $`A_C=0`$ for geodesic CDM, Eq. (8) gives $`\sigma_C=D_{\langle a}v^C_{b\rangle}`$ and $`A_N=-(\dot v_C+Hv_C)`$ at first order. For a unit mode axis *s* the [aligned projection](CMBLean/AlignedCDM.lean) gives $`P[(s\otimes s-I/3)e]=(s\cdot e)Ps`$. A velocity amplitude 1/m with wavenumber *m* can have unit gradient amplitude. The projection supplies neither the growth law for the velocity nor a general dynamical estimate.

**V4-024 · Electric and magnetic parts · input.** Eq. (11) defines both projections using a specified observer. Rotating the spatial basis at fixed observer and changing the observer are distinct operations. The [local direction law](CMBLean/PhotonDirectionRate.lean) contains acceleration, shear and rotation. In the [irrotational Gauss reduction](CMBLean/CurvaturePotential.lean), eliminating the shear rate using the supplied propagation equation gives the trace-free spatial Ricci tensor E+π/2 at zero shear. This identifies where electric curvature enters that calculation. The general Weyl decomposition and Bianchi evolution are outside these exports.

**V4-025 · Magnetic order · input.** For a direct check of the order statement, take purely electric diagonal data with eigenvalues $`E_1+E_2+E_3=0`$. Use the oriented bivectors (10, 20, 30, 23, 31, 12) with diagonal Weyl components $`(E_1,E_2,E_3,-E_1,-E_2,-E_3)`$. Boost the tetrad along its first spatial axis with $`u'=\gamma(u+v e_1)`$. Contracting Eq. (11) in that tetrad gives

```math
H'_{23}=H'_{32}=\gamma^2 v(E_3-E_2).
```

With $`E_i=O(\epsilon)`$ and $`v=O(\epsilon)`$ the induced term is at most quadratic in this counting. It vanishes for a boost along the symmetry axis when E₂ = E₃. The [exact boost laws in App. A, Eqs. (A12)–(A13)](https://arxiv.org/pdf/astro-ph/9808163#page=21) provide the physical context. The independent test checks both traces, symmetry and the invariants $E:E-H:H$ and $E:H$. This is a pointwise example. No released theorem proves the Weyl boost law and no averaging or backreaction claim is required.

**V4-026 · Tensor shear · proved within scope.** The [angular derivative](CMBLean/SkyShear.lean) accepts arbitrary PSTF shear. The [upper product](CMBLean/ShearLongitudinal.lean) and [mixed and double contractions](CMBLean/ShearContraction.lean) are independent of the orthonormal basis. At input rank n ≥ 2 the same derivative supplies the factor *n* for a transverse tensor shear. The [three hierarchy rows](CMBLean/ShearHierarchy.lean) include redshift when forming the full left-hand coefficients. The [App. E comparison](#tensor-shear-and-spatial-curvature) gives the separate weights. The result establishes the operator for a specified shear. It supplies no tensor evolution, bending amplitude or polarisation, and the scalar shear-free assumption does not carry over.

The [exact tests](scripts/test-threading.py) cover 165 rate shifts, 48 endpoint paths, 75 scalar cases, 27 Weyl projections and 240 tensor derivatives. All 164 [observations](evidence/programme-ii/v1.1.6-evidence.csv) now have assessments. Of these, 92 are proved within scope, 48 are partial and 24 are inputs.

**Before the [Step 2 reconciliation](#reconciliation-of-exports-and-claim-links).** The 1,127 [links](evidence/programme-ii/v1.1.6-links.csv) name 357 exports directly. The [dependency table](evidence/programme-ii/v1.1.6-dependencies.csv) reaches a further 139, leaving 67 to account for. All 21 groups appear. The links use the individual declaration's [recorded claim](theorem-map.csv), so only 22 of the 26 [claim-to-group relations](claim-coverage.csv) appear directly. C2–T16, C4–T15, C8–T03 and C8–T10 need separate reconciliation against the [group contracts](CONTRACTS.md). These counts measure traceability. They do not change Programme I certification.

**Verified v2.0.23 build.** [Run 50648741977](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50648741977) at [97df10386ef1f8cb4015135814b5ea3cd33ae590](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/97df10386ef1f8cb4015135814b5ea3cd33ae590) restored all 571 files from `CMBLean-v2.0.23.zip` (SHA-256 `005c97854ef9900626d998c005ffdcdb653cb5e49d7605cd9d710df62b6ab3e4`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all twenty-three test scripts passed. Separate local checks on disposable copies rejected removal of each of V4-021–026 with its links and detected all 18 deliberate test errors. An independent four-index contraction used four diagonal electric seeds scaled by *t*, eight boost directions and ten values of *t* with signed speed $2t/(1+t^2)$. In 320 tetrads both quadratic invariants agreed. After clearing the common denominator $(1-t^2)^4$, the 288 magnetic component polynomials of degree at most nine had zero constant and linear coefficients. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50648741977/artifacts/17375044385) has SHA-256 `e999c474c2f568be8b79a9e2e53ddf7197daa6e16681f155232d1c013113e400`.

## Order counting and scalar harmonics

**v2.0.22 · V4-014–018.** Secs. II B–C, lines 255–368 of [v1.1.6](evidence/programme-ii/v1.1.6-claims.csv), fix the magnitudes and signs used in the hierarchy. The [Tab. III comparison](#conventions-and-the-single-trace) checks a plane mode. Here the spatial calculation allows any sufficiently smooth solution of the flat Helmholtz equation at a fixed nonzero wavenumber.

**V4-014 · Two orders · input.** The almost-FLRW magnitude counts normalised departures from the background. Angular differentiation of a homogeneous polynomial supplies its [degree](CMBLean/RaisingRankFactor.lean). The two counts are independent. For $`\epsilon=1/m`$, the magnitude $`\epsilon^2\ell`$ takes values $`\epsilon^2`$, ϵ and one at ranks 1,m,m². A choice of observable scales is therefore needed to decide which terms to retain. Neither the [finite angular expansion](CMBLean/FiniteAngularSky.lean) nor a limit of a hierarchy coefficient supplies a uniform joint expansion. Further smallness assumptions, such as short relaxation time, require separate estimates.

**V4-015 · Real basis · input.** On one flat spatial slice let $D^2 Q=-k^2 Q$ with *Q* real and *k* > 0 spatially constant. Put $`S_{A_n}=D_{\langle A_n\rangle}Q`$. Eq. (2) chooses $`Q_{A_n}=(-k)^{-n}S_{A_n}`$. The [harmonic polynomial criterion](CMBLean/HarmonicFixedPoints.lean) says that the trace-free tensor has zero Laplacian in an auxiliary vector. The spatial Laplacian of *Q* has a different argument and a nonzero eigenvalue. The homogeneous mode needs separate treatment because the normalisation divides by *k* at positive rank.

**V4-016 · Spatial rank changes · partial.** Commuting the flat derivatives and projecting all free slots removes the trace terms from the previous projection. Thus $`D_{\langle a} S_{A_n\rangle}=S_{aA_n}`$ and raising the normalised mode gives $`-k Q_{aA_n}`$.

For lowering, first take n ≥ 1. In the rank *n* + 1 projection the first trace subtraction has coefficient $`n(n+1)/[2(2n+1)]`$ multiplying a symmetrised metric insertion into $`D_{A_{n-1}}D^2Q`$. Take the divergence and project the remaining *n* slots. Of the n(n+1)/2 possible metric pairs, just the *n* containing the contracted slot survive. Every higher trace term leaves a metric between free slots and drops out. The divergence of a symmetric trace-free tensor already has zero trace on the free slots. Hence

```math
D^a S_{aA_n}
=\left(1-\frac{n}{2n+1}\right)D_{\langle A_n\rangle}D^2Q
=-k^2\frac{n+1}{2n+1}S_{A_n}.
```

The extra factor $(-k)^{-1}$ changes the sign. This gives Eq. (4), $`D^a Q_{aA_n}=+k(n+1)Q_{A_n}/(2n+1)`$. At *n* = 0 the same result follows directly from $D^2Q=-k^2Q$. The [angular contraction](CMBLean/AngularContractions.lean) has the same weight but differentiates no spatial field. The released proofs provide the tensor algebra and a [cosine Hessian](CMBLean/CurvaturePotential.lean). A Lean proof for general spatial Helmholtz data remains open. Commuting derivatives on curved slices would require a separate calculation.

**V4-017 · Scalar coefficients · partial.** For X = −A Q with spatially constant *A*, the single derivative gives $`+kA Q_a`$ and the projected Hessian gives $`-k^2A Q_{ab}`$. The leading minus in *X* is stipulated. For the cosine example, T13 computes the projected Hessian in matrix components. The [rank-two compatibility result](CMBLean/PSTFCompatibility.lean) and [orthonormal change of basis](CMBLean/OrthonormalBridge.lean) identify this projection with the general tensor operation. At fixed comoving q = ak, differentiating gives $`\dot k=-Hk`$. In the adopted FLRW basis the factor $a^{-n}(-k)^{-n}=(-q)^{-n}$ is constant. These scale and amplitude conventions are additional to the spatial Hessian theorem. An infinite sum also requires justification for termwise differentiation.

**V4-018 · Phase comparison · input.** Replacing $(-k)^{-n}$ by $(ik)^{-n}$ multiplies the basis by $i^n$. To leave each term unchanged the amplitude must become $`b_n=(-i)^n a_n`$. For adjacent ranks the conversion is

```math
(-i)^n(p a_{n-1}-q' a_{n+1})=-i(p b_{n-1}+q' b_{n+1}).
```

This explains the printed sign change without changing either weight. The [aligned recurrence](CMBLean/AlignedRecurrence.lean) fixes angular factors only. As a check on edition numbering, [Gebbie and Ellis, preprint](https://arxiv.org/pdf/astro-ph/9804316#page=12), Eqs. (49), (59) and (60), give the stripped factor, the derivative of the flat wave and the reported phase respectively. Dividing the factor in (59) by $`(-k_{\rm phys})^n`$ gives $i^n$ for that wave. Division by $`(ik_{\rm phys})^n`$ gives the $(-1)^n$ in (60). [Pitrou, preprint](https://arxiv.org/pdf/0809.3036#page=46), Eq. (7.4), displays the rank phase together with a real normalisation. These are preprint locators. The manuscript uses the published numbering. No comparison of magnitudes alone establishes the conventions of all the cited recurrences.

The [independent checks](scripts/test-scalar-modes.py) prescribe derivatives with zero or one index in the third direction and construct the rest by differentiating the Helmholtz equation. Full polynomial trace removal tests both spatial operations at ranks zero through eight for six data sets. The checks cover 16 order examples, 54 gradient and divergence pairs, 12 scalar sign pairs, 162 scale checks, 144 phase conversions and rejection of the zero mode.

The [evidence](evidence/programme-ii/v1.1.6-evidence.csv) now covers 158 of 164 observations, with 90 proved within scope, 47 partial and 21 inputs. The 1,058 [links](evidence/programme-ii/v1.1.6-links.csv) name 347 exports directly. The [dependency table](evidence/programme-ii/v1.1.6-dependencies.csv) reaches 485 of 563 including the roots. Six observations remain, V4-021–026.

**Verified v2.0.22 build.** [Run 50622354729](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50622354729) at [7fde6b8bdee96fcbfa73230e7f98d19cad695fcc](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/7fde6b8bdee96fcbfa73230e7f98d19cad695fcc) restored all 570 files from `CMBLean-v2.0.22.zip` (SHA-256 `d3269a7d4dbd7b4792d906fbe1c9255832f85d86a63d86dafc043768ce0510c1`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all twenty-two test scripts passed. Separate local checks on disposable copies rejected removal of each of V4-014–018 with its links and detected all 18 deliberate test errors. A further local test set each of the 121 freely specified derivatives through order ten to one in turn, with the other free data zero. At *k* = 1 and k = 7/4 all 2,178 pairs of rank changes agreed for ranks zero to eight. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50622354729/artifacts/17364529867) has SHA-256 `2165bb637b7f05f206516f4b386f18da7e1a1f2c82e63bf0ac4c8171e60801a0`.

## Introduction and metric conventions

**v2.0.21 · V4-007–012.** Lines 107–240 of the [v1.1.6 reading](evidence/programme-ii/v1.1.6-claims.csv) raise three distinct questions. Which variables are being compared, which local coefficients can affect the observed sky, and which sign is fixed by the spatial metric?

**V4-007 · Choice of variables · input.** The background value matters. For a covariantly specified field that vanishes on FLRW the first-order change of identification acts on zero. This is the Stewart–Walker argument invoked here. It does not by itself settle the second-order problem. For example, pull back $t x^2+t^2 x$ by $`x\mapsto x+ta`$. The linear coefficient stays x² but the quadratic coefficient becomes x+2ax. A change of threading is a separate comparison. The [fixed endpoint results](CMBLean/FixedEndpoint.lean) compare descriptions of a common ray and physical receiver. There is no released gauge theorem for this passage.

**V4-008 · Scale estimate · input.** The [hierarchy limits](CMBLean/HierarchyTable.lean) concern coefficients before integration. For a simple control, take *n* equal cells with alternating unit signs. Multiplying their mean by *n* gives zero or one. With coherent positive signs the same operation gives *n*. The Poisson estimate, the quoted onset near ℓ = 5000 and the historical attributions are external to the proof. This example assigns no amplitude to the Rees–Sciama term.

**V4-009 · Enhanced terms · partial.** For fixed shifts and a differentiable [nine-coordinate map](CMBLean/SkyObservation.lean), T20 bounds the remainder after subtracting the transverse position and receiver terms. The bound uses uniform radial, energy and longitudinal responses and the low intrinsic emission hypothesis. Dividing by observed rank then sends this remainder to zero. The [scalar Born identification](CMBLean/LineOfSight.lean) supplies the lensing interpretation of the position shift. The two screen responses can cancel. If the radial derivative grows as *n*, a unit radial shift alone can leave a remainder *n*. The classification explains why no extra rank factor follows for a bounded residual. It does not prove the cited Rees–Sciama estimate.

**V4-010 · Counting the remapping · proved within scope.** At fixed primary emission and along the same scalar Born ray, the directional derivative acts on the same source with the same displacement. Count this first variation once. Under the covariance, differentiability and independence assumptions the [pair correction](CMBLean/SkyScalarPower.lean) gives the usual fourth-order spectrum. Its [integral vanishes](CMBLean/SkyIntegratedPower.lean) under the stated integrability hypotheses. Individual modes can change, as in [V4-133](#interpretation-and-reproducibility). For an algebraic check, average the squared field $`[t(x+td)^2]^2`$ over opposite signs of *d*. The quartic coefficient is 6x²d². Adding that coefficient twice gives twice its value, whereas doubling the displacement gives four times its value.

**V4-011 · Choice of threading · proved within scope.** In the [upper and lower shear rows](CMBLean/ShearHierarchy.lean) both pairings contain the shear tensor. Setting it to zero removes both rank shifts. For axial shear the product $`(3z^2-1)s P_n(z)`$ has outer Legendre coefficients $`3s(n+1)(n+2)/[(2n+1)(2n+3)]`$ and $`3sn(n-1)/[(2n+1)(2n-1)]`$ for n ≥ 2. This checks the algebra of the shear factor. A receiver at rest at one event fixes a velocity there. Vanishing shear also constrains the spatial gradient of the congruence. The latter is a hypothesis of the specialisation. Priority and the comparison with other treatments lie outside the result.

**V4-012 · Spatial sign · input.** With the adopted signature and rest pairing, $h(x,x)=g(x,x)+g(u,x)^2$ is non-negative. In four dimensions the mixed trace of *h* is 4 + g(u, u) = 3 and subtracting $`e\otimes e`$ removes one further unit. The [moving screen](CMBLean/MovingScreen.lean) proves the kernel and the rest-component formula under the supplied hypotheses. The trace calculation is a direct contraction here. A spatial contraction contributes no extra minus sign. The phase of a differentiated harmonic still needs its own convention.

The [exact checks](scripts/test-introduction.py) cover 20 pullbacks, 32 rank tests, 24 remappings, 48 shear projections and 35 boosted screens. Reversing the screen subtraction gives trace four and fails idempotence. The [evidence](evidence/programme-ii/v1.1.6-evidence.csv) now covers 153 of 164 observations, with 90 proved within scope, 45 partial and 18 inputs. The 1,022 [links](evidence/programme-ii/v1.1.6-links.csv) name 336 exports directly. The [dependency table](evidence/programme-ii/v1.1.6-dependencies.csv) reaches 453 of 563 including the roots. V4-014–018 and V4-021–026 remain.

**Verified v2.0.21 build.** [Run 50620456212](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50620456212) at [ee33d172222642a0e09fd2b92795889d35fb84e8](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/ee33d172222642a0e09fd2b92795889d35fb84e8) restored all 569 files from `CMBLean-v2.0.21.zip` (SHA-256 `a0f62dc583c44d1554fa2cd10f9524957a6aa5dab34e9dbeb7be8f8c6bdcb62d`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all twenty-one test scripts passed. Separate local checks on disposable copies rejected removal of each of V4-007–012 with its links and detected all 16 deliberate test errors. A second calculation using Rodrigues’ formula and polynomial elimination confirmed 576 outer shear coefficients for input ranks 2–25, including the angular derivative and both signs of the full source. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50620456212/artifacts/17364516750) has SHA-256 `09295008bec2932187e62b061031e2f24f266f8fc0c34995e8a7ee7f3ffbfb68`.

## Abstract and opening claims

**v2.0.20 · V4-001–006.** The [opening observations](evidence/programme-ii/v1.1.6-claims.csv), lines 85–105 of v1.1.6, are compared with the detailed results in the hierarchy, transport and power calculations. The [review](evidence/programme-ii/v1.1.6-evidence.csv) records five proofs within scope and one partial result. The qualifications concern the physical hypotheses and the order at which each statement holds.

**V4-001 · Linearisation.** Write the brightness as $`\bar\Pi+\epsilon\Pi_1`$ with isotropic $`\bar\Pi`$ and the screen rate as $`\epsilon K_1`$. At fixed rank the angular source in the [brightness equation](CMBLean/BrightnessLiouville.lean) starts at $`\epsilon^2 K_1\cdot\partial_e\Pi_1`$. A redshift perturbation Z₁ acting on the monopole already contributes $`-4\epsilon Z_1\bar\Pi`$. Thus linearisation removes the former product while retaining the latter source. Two families $`F_0+\epsilon F_1+\epsilon^2 G`$ with different *G* have the same linearisation. This elementary observation explains why the next coefficient needs further information. The [map expansion](CMBLean/SkyObservation.lean) supplies a mixed coefficient given a field and a displacement. The linked proofs do not establish a general non-recovery theorem for solutions of the full coupled hierarchy.

**V4-002 · Common angular operator.** The [direction rate](CMBLean/PhotonDirectionRate.lean) combines acceleration, shear and rotation before screen projection. The [six gravitational projections](CMBLean/HierarchyTable.lean) separate redshift from angular differentiation at output rank ℓ ≥ 4. All redshift weights lie between zero and four. In Table I order the limits of the signed left-hand coefficients divided by ℓ are

```math
\left(1,-\frac12,1,-\frac14,0,-1\right).
```

The fifth entry is the rank-preserving shear channel. The slopes concern the coefficients of the corresponding pairings. Their amplitudes depend on the input sky. [Passing to an infinite sky](CMBLean/InfiniteAngularSky.lean) requires the stated convergence and differentiability hypotheses.

**V4-003 · Observed sky.** The [fixed-endpoint comparison](CMBLean/FixedEndpoint.lean) follows the same selected characteristic with the same emission and source data. Reading the same photon at the fixed physical receiver gives the same distribution, hence equal receiver brightness and temperature tests at every rank under the moment and temperature hypotheses. The [moving screen](CMBLean/MovingScreen.lean) and [direction relabelling](CMBLean/MultipoleRelabelling.lean) describe the local change of intermediate frame. Changing the physical receiver can change the measured direction and energy.

**V4-004 · Scalar bending.** The [first-order section term](CMBLean/ConformalNormalisation.lean) combines with the accelerated threading term. With the [scalar Hessian domain](CMBLean/CurvaturePotential.lean) fixed so that $`\Phi_C=\Phi_H`$, the [Born calculation](CMBLean/LineOfSight.lean) gives the angular displacement at *s* > 0,

```math
\frac{\delta x_\perp}{s}=-\int_0^s\frac{s-r}{s}
\nabla_\perp(\Phi_A-\Phi_H)\,dr .
```

The distance factor follows from the change of emission position along a varied direction. Equal contributions follow pointwise for opposite projected gradients. The [point-mass test](CMBLean/PointMass.lean) concerns the unweighted direction change. The distance weight remains in the remapping.

**V4-005 · Power.** Scale the primary and deflection together. The retained field $`\lambda u+\lambda^2v+\lambda^3w`$ has [fourth-order power coefficient](CMBLean/RemapPower.lean) $`|v|^2+2\mathrm{Re}(u\overline{w})`$. The original power is quadratic. The local cubic expectation vanishes under centring, independence of the deflection from the joint source and gradient, and integrability. The [two-point correction](CMBLean/SkyScalarPower.lean) also uses the joint independence of both deflection values from the source data at both positions, with the specified covariance and derivative hypotheses.

There are two separate steps in the cancellation. The [retained angular mean](CMBLean/SkyRetained.lean) contributes $`\ell^2 L^2 C_\ell/2`$, whose radial integral cancels the subtraction $`\ell^2 R C_\ell`$. For a local test spectrum C(r) = r⁴, the exact angular mean of the convolution kernel times the shifted spectrum, after subtracting that leading term, is

```math
\frac{15}{2}\ell^4 L^4+\frac{17}{2}\ell^2 L^6+L^8 .
```

The nonzero residual is compatible with the cancellation. The [plane limit](CMBLean/SkyPlaneLimit.lean) controls the error of retaining the first term at fixed ℓ > 0. It assumes a bounded continuous spectrum with the local derivative bounds, integrable third and fifth lens moments and concentration of the lens family. Specifically, with $`J_n(d)=\int_d^\infty |L^5P_n(L)|\,dL`$, require $`J_n(0)>0`$, $`d_n\to0`$ and $`J_n(d_n)=o(d_n^2J_n(0))`$. This yields an error $`o(J_n(0))`$. Smoothness alone gives no general large-ℓ limit.

**V4-006 · Variance.** [Independent measurable sampling](CMBLean/SkyEnsemble.lean) preserves the one-point ensemble variance when the field has common finite first and second moments across positions. No inverse map or Taylor expansion is required. [Equal spectral integrals](CMBLean/SkyIntegratedPower.lean) follow when integrable spectra represent those variances at zero separation. The integrated fourth-order correction also vanishes under the separate spectral moment hypotheses.

For the four equally likely cyclic shifts of (−3, −1, 1, 3), every site has mean zero and variance five. All 256 fixed maps from four sites to four sites preserve those moments. Of these, 248 change the ensemble Fourier powers. A constant map sends all power to the zero mode and removes spatial variation on each realisation. Selecting the maximum of each field instead returns three with probability one and violates independence.

**Independent checks.** The [opening tests](scripts/test-opening.py) cover 96 angular variations, 48 receiver comparisons, 75 scalar rays, 36 quartic coefficients, 36 angular kernel checks and the 256 maps. The [65 links](evidence/programme-ii/v1.1.6-links.csv) refer to 61 declarations.

The comparison covers 147 of 164 observations. Of these, 88 are proved within scope, 44 are partial and 15 are inputs. The 984 links name 336 exports directly. The [dependency table](evidence/programme-ii/v1.1.6-dependencies.csv) reaches 453 of 563 exports including the roots. The remaining observations are V4-007–012, V4-014–018 and V4-021–026.

**Verified v2.0.20 build.** [Run 50618704946](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50618704946) at [33c677090b8e09f785594aceac35aecc7a73c296](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/33c677090b8e09f785594aceac35aecc7a73c296) restored all 568 files from `CMBLean-v2.0.20.zip` (SHA-256 `afc87946706d4a93d6ecf36704b02968be43cadb7842e761088c06ea3e08996c`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all twenty test scripts passed. Separate local checks on disposable copies rejected removal of each of V4-001–006 with its links and detected all 18 deliberate test errors. A direct complex Fourier calculation confirmed 248 changed spectra. In 300 additional angular averages the maximum relative discrepancy from the exact polynomial was below $`7\times10^{-16}`$. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50618704946/artifacts/17363685721) has SHA-256 `f1705a975953118a54232cb4346ad23c5eabdef0fb9cd19f94282ea47e336414`.

## Table IV and the nine components

**v2.0.19 · V4-158–164.** [App. G of v1.1.6](evidence/programme-ii/v1.1.6-claims.csv), lines 2948–3054, completes the appendix review. The [comparison](evidence/programme-ii/v1.1.6-evidence.csv) records five proofs within scope, one physical input and one partial result. The rank estimate is conditional on the bounds below.

**V4-158 · Domain of the count.** Fix the emitted field, the [selected ray and physical receiver](CMBLean/FixedEndpoint.lean). In the chosen chart write $`x=\gamma(0)`$ and $`v=\gamma'(0)`$. For a differentiable first-order field $`F_\ell`$, [T20](CMBLean/SkyObservation.lean) extracts the coefficient of t² in $`tF_\ell(\gamma(t))`$ as $`DF_\ell(x)[v]`$. Intrinsic second-order emission and the separate collision source are removed before classifying that coefficient. The nine coordinates describe the arguments of this map. They need not be statistically independent.

| Table IV entry | Lean indices | Components | Condition or role |
|---|---|---:|---|
| Transverse emission position | 0, 1 | 2 | May differentiate a fine spatial pattern at each source |
| Radial emission position | 2 | 1 | Uniform radial derivative bound *R* |
| Intrinsic emission direction | 3, 4 | 2 | Local derivative bounded by 3M per axis |
| Fractional energy | 5 | 1 | Uniform energy response bound *E* |
| Transverse receiver velocity | 6, 7 | 2 | May differentiate a fine angular pattern at reception |
| Longitudinal receiver velocity | 8 | 1 | Uniform modulation bound *L* |

Let $`S_\ell`$ be the sum over indices 0,1,6,7. For fixed shifts and sufficiently large observed rank, the [classification theorem](CMBLean/SkyObservation.lean) gives

```math
\left|DF_\ell(x)[v]-S_\ell\right|
\leq |v_2|R+3M(|v_3|+|v_4|)+|v_5|E+|v_8|L.
```

Thus the remainder divided by ℓ tends to zero. The two transverse pairs can cancel. This result supplies neither a lower bound on their sum nor a prediction of its amplitude.

**V4-159 · Primary and secondary emission.** [T14](CMBLean/LineOfSight.lean) gives each source at *s* > 0 the efficiency (s−r)/s for a foreground lens at *r*. Changing the source reuses indices 0 and 1. For example, a lens at *r* = 3 contributes nothing to a source at *s* = 2 and has efficiency 4/7 for a source at *s* = 7. The exchange of the two integrals requires integrability of the weighted density on $`0<r\le s\le S`$. It retains the source distance inside the kernel.

**V4-160 · Radial position.** A uniform radial bound is a physical input. In fixed spatial units the profiles $`\sin(m^2 x_\perp + m\chi)`$ have radial to transverse wave number ratio 1/m, but their radial slope at the origin is *m*. Identifying the transverse scale with ℓ = m² gives sublinear growth and violates the stronger order-one bound. The numerical time-delay estimate quoted in Table IV lies outside this proof.

**V4-161 · Intrinsic emission direction.** On either local baryon-frame great circle the assumed field has frequencies zero through two. Its odd part is $`b\sin t+d\sin(2t)`$, so the derivative at zero is b+2d. The bound 3M is attained at b = d = M. The observed rank and this local frequency cut play distinct roles. Without uniform control of the odd amplitudes, even $`\ell\sin t`$ has slope ℓ.

**V4-162 · Energy and reception.** The [fixed-label variation](CMBLean/MultipoleRelabelling.lean) separates the directional derivative from the common photon variation. A transverse receiver tilt acts on the observed angular pattern. The energy and longitudinal derivatives enter the bounded remainder under the hypotheses above. A growing longitudinal shift would invalidate the fixed-shift estimate even for a bounded derivative. The amplitude of the moving-lens contribution requires additional physics.

**V4-163 · Background.** At fixed time the background is assumed to factor through the energy coordinate. Its derivative in direction *w* is $`B'(x_5)w_5`$. The zero entries for spatial and angular variations leave this energy response intact. For example, B(E) = E² at $E=3+ta+t^2b$ has quadratic coefficient a²+6b. The derivative along the second-order shift accounts for 6b alone. The square term is an independent Taylor check. A change of emission time requires an explicit time dependence.

**V4-164 · Source of the direction rate.** The [direction law](CMBLean/PhotonDirectionRate.lean) combines acceleration, shear and rotation before projection. [General PSTF shear](CMBLean/SkyShear.lean) enters the same angular operator. A second-order change of the ray acts on the first-order field only beyond the mixed coefficient. In a two-plane example with symmetric lens matrices A,B, the composed map is $I-t(A+B)+t^2BA$. Noncommuting matrices give an antisymmetric part (BA − AB)/2 in the quadratic coefficient. Acting on a linear field of amplitude *t*, this contribution is cubic. The example does not establish a general scalar post-Born curl theorem or calculate a tensor curl at Born order. These qualifications keep V4-164 partial.

**Independent checks.** The [App. G tests](scripts/test-appendix-g.py) extract the mixed coefficient in 144 coupled quadratic examples and check 60 distance configurations, 200 intrinsic slopes, 25 cases with a missing bound, 81 background pairs and 12 ordered lens examples. The [38 links](evidence/programme-ii/v1.1.6-links.csv) refer to 26 declarations.

The comparison covers 141 of 164 observations. Of these, 83 are proved within scope, 43 are partial and 15 are inputs. The 919 links name 336 exports directly. The [dependency table](evidence/programme-ii/v1.1.6-dependencies.csv) reaches 453 of 563 exports including the roots. The remaining observations are V4-001–012, V4-014–018 and V4-021–026.

**Verified v2.0.19 build.** [Run 50616963997](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50616963997) at [03e863a6444926f6ab9dc7ce162494cdeb1894f8](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/03e863a6444926f6ab9dc7ce162494cdeb1894f8) restored all 567 files from `CMBLean-v2.0.19.zip` (SHA-256 `5b478275a2232097f70f7124460fa65c05490d06e05f43506fb5cfda6454429b`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all nineteen test scripts passed. Separate local checks on disposable copies rejected removal of each of V4-158–164 with its links, rejected promotion of the radial input to a proved result and detected all 16 deliberate test errors. Centred differences on 500 additional emission profiles agreed with the great-circle slope to within $`1.6\times10^{-10}`$ in absolute value. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50616963997/artifacts/17363260071) has SHA-256 `a4ed0bef975eba94ac33c6d3bc269da7f06b9e2670ac5c737266590d40c47920`.

## Total bending and the point-mass limit

**v2.0.18 · V4-157.** [App. F of v1.1.6](evidence/programme-ii/v1.1.6-claims.csv), lines 2932–2947, compares the two direction integrals in Eqs. (52) and (62). The [comparison](evidence/programme-ii/v1.1.6-evidence.csv) records a proof within the scalar Born assumptions. Equal contributions to the bending still require the source distance when computing the remapping.

**Signed direction change.** Fix the same ray and screen orientation for both terms. On the [scalar domain](CMBLean/CurvaturePotential.lean) where the trace-free Hessian identifies $`\Phi_C=\Phi_H`$, write $`F_A=\nabla_\perp\Phi_A`$ and $`F_H=\nabla_\perp\Phi_H`$. For $`F_H=-F_A`$ the [screen force](CMBLean/LineOfSight.lean) gives

```math
d_K=-\int F_A\,d\chi,\qquad
d_{\rm sections}=+\int F_H\,d\chi=d_K,\qquad d=2d_K .
```

The equality holds on any common segment under this gradient relation. The [point-mass normalisation](CMBLean/PointMass.lean) uses the full straight ray, *b* > 0 and *c* = 1. Take the positive transverse direction to point away from the mass. With *z* measured from closest approach,

```math
\int_{-\infty}^{\infty}\frac{GMb\,dz}{(b^2+z^2)^{3/2}}
=\frac{GM}{b}\left[\frac{z}{\sqrt{b^2+z^2}}\right]_{-\infty}^{\infty}
=\frac{2GM}{b}.
```

T15 proves absolute integrability. Each signed contribution is −2GM/b. The sum is inward for GM > 0 and its magnitude is 4GM/b for GM ≥ 0. This calculation assumes the supplied point-mass force and the opposite curvature gradient. It excludes a ray through the mass.

**Finite endpoints.** Let *s* > 0 be the distance to the emitter, $`F=F_A-F_H`$ continuous on the segment and $`d(x)=-\int_0^x F(r)\,dr`$. T14 gives

```math
\delta x_\perp=\int_0^s d(x)\,dx=-\int_0^s(s-r)F(r)\,dr,\qquad
\frac{\delta x_\perp}{s}=-\int_0^s\frac{s-r}{s}F(r)\,dr .
```

For the primary term, the spatial derivative *X* and intrinsic direction derivative *B* of the emitted field enter as $`X(\delta x_\perp)-B(d(s))`$. The second term is the emission aberration. The angular shift in the first term depends on where along the ray the bending occurred.

As an independent check, put the lens at distance *L* from reception and distance *R* from emission. Set s = L+R and $`r_u=\sqrt{b^2+u^2}`$. Integrating the accumulated direction instead of the weighted force gives

```math
d(s)=-\frac{2GM}{b}\left(\frac{L}{r_L}+\frac{R}{r_R}\right),\qquad
\delta x_\perp=-\frac{2GM}{b}\left(r_R-r_L+\frac{sL}{r_L}\right).
```

| L/b | R/b | Coefficient of GM/b in d(s) | Coefficient of GM/b in $`\delta x_\perp/s`$ |
|---:|---:|---:|---:|
| 3/4 | 4/3 | −14/5 | −8/5 |
| 4/3 | 3/4 | −14/5 | −6/5 |

Exchanging the two distances keeps the direction change fixed. The two angular shifts sum to that change. Equal distances give $`\delta x_\perp/s=d(s)/2`$ by reflection symmetry. This factor of two has a different origin from the equality of the acceleration and section contributions.

**Angular structure.** The [first-order section derivative](CMBLean/ConformalNormalisation.lean) combines with the acceleration derivative on the same screen. For a unit axis *k*, $`\mu=k\cdot e`$ and a unit direction *e*, $`k\cdot(k-\mu e)=1-\mu^2`$. Both terms therefore use $`(1-\mu^2)\partial_\mu`$ with the signed difference of the gradient amplitudes. The [aligned coefficients](CMBLean/AlignedBeta.lean) for $`f_j=\beta_j\tau_j`$ give the same pair of offsets,

```math
\frac{(\ell+1)(\ell+2)}{2\ell+3}f_{\ell+1}
-\frac{\ell(\ell-1)}{2\ell-1}f_{\ell-1}.
```

For equal neighbouring amplitudes the terms linear in rank cancel. The [residual coefficient](CMBLean/AlignedResidual.lean) is $`2(2\ell^2+2\ell-1)/[(2\ell-1)(2\ell+3)]`$ for ℓ ≥ 4 and tends to one. The common operator preserves this cancellation without implying that the finite expression vanishes.

**Independent checks.** The [App. F tests](scripts/test-appendix-f.py) use $z=2bt/(1-t^2)$ to check the transformed full-ray integrand and the two limits of its primitive. They cover 36 signed cases including equal and zero curvature gradients, 192 finite rays with the emitter term and 273 direct Legendre projections. The [20 links](evidence/programme-ii/v1.1.6-links.csv) reuse existing declarations.

The comparison covers 134 of 164 observations. Of these, 78 are proved within scope, 42 are partial and 14 are inputs. The 881 links name 336 exports directly. The [dependency table](evidence/programme-ii/v1.1.6-dependencies.csv) reaches 453 of 563 exports including the roots.

**Verified v2.0.18 build.** [Run 50590579779](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50590579779) at [7a0ca27847f64190854e40cde21fecae4dd72a33](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/7a0ca27847f64190854e40cde21fecae4dd72a33) restored all 566 files from `CMBLean-v2.0.18.zip` (SHA-256 `739a6b3b657c7b7ae60f66ec07845d55c1d1c56f05c32907249d71f78a32781d`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all eighteen test scripts passed. Separate local checks on disposable copies rejected removal of V4-157 with its links and detected all 16 deliberate errors in the integrand, direction signs, distance weighting and angular coefficients. For 300 additional weak-field rays, direct numerical integration agreed with the finite endpoint formulae to within a relative error of $`2.1\times10^{-12}`$. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50590579779/artifacts/17352230343) has SHA-256 `f18b139b37b3e86a12634d5d4721b9f49216263c38d83bbd68681b555edf9c7d`.

## Tensor shear and spatial curvature

**v2.0.17 · V4-154–156.** [App. E of v1.1.6](evidence/programme-ii/v1.1.6-claims.csv), lines 2846–2931, distinguishes the general angular operator from the scalar construction of the intrinsic connection. The [comparison](evidence/programme-ii/v1.1.6-evidence.csv) records two proofs within scope and one partial result.

**V4-154 · Tensor shear in the hierarchy.** The [screen derivative](CMBLean/SkyShear.lean) acts on a PSTF mode of rank n ≥ 2 with an arbitrary PSTF shear. The reduction uses σ e and $`\sigma_{ab}e^ae^b`$. Neither contraction requires a scalar potential. The [hierarchy projections](CMBLean/ShearHierarchy.lean) therefore have the same weights for tensor shear. For output rank $`\ell\geq 4`$, put $`q=\ell/(2\ell+3)`$ and $`c_2=(\ell+1)(\ell+2)/[(2\ell+3)(2\ell+5)]`$. The left side of Eq. (16) has the following coefficients of the corresponding tensor pairings.

| Input rank | Redshift | Angular derivative | Sum |
|---|---:|---:|---:|
| ℓ − 2 | 4 | ℓ − 2 | ℓ + 2 |
| ℓ | 8q | −3q | 5q |
| ℓ + 2 | 4c₂ | $`-(\ell+3)c_2`$ | $`-(\ell-1)c_2`$ |

The common range keeps all three input ranks at least two. The mixed row extends to ℓ = 2 and the double contraction to ℓ = 0. The separate [low-rank reductions](CMBLean/ShearLongitudinal.lean) apply to lower inputs. Setting the Newtonian shear to zero in the scalar calculation cannot eliminate the tensor contribution. The [change of threading](CMBLean/MovingScreen.lean) retains its original hypotheses.

**V4-155 · Divergence of the scalar Hessian.** On a flat spatial section, commuting derivatives of a smooth scalar gives

```math
D^aD_{\langle a}D_{b\rangle}S
=D^aD_aD_bS-\frac13D_bD^2S
=\frac23D_bD^2S .
```

For a Fourier mode with spatial wavevector *k*, the Hessian symbol is $`B_{ab}=-k_a k_b+h_{ab}|k|^2/3`$. Its divergence has symbol $`i k^a B_{ab}=-(2i/3)|k|^2k_b`$. Transversality forces the scalar amplitude to vanish for k ≠ 0. At *k* = 0 a constant amplitude already has zero Hessian. This argument is restricted to flat modes.

The [T13 declarations](CMBLean/CurvaturePotential.lean) give the real wave Hessian and injectivity at non-zero wave number. Injectivity alone does not identify the intersection of its image with the transverse subspace. T20 excludes unequal directional rates under conformal compatibility. The divergence calculation above remains outside the [linked Lean results](evidence/programme-ii/v1.1.6-links.csv).

**V4-156 · Eq. (E1).** Given the irrotational Gauss and shear propagation equations, T13 eliminates the shear rate and acceleration terms in Eq. (66). Scale *E*, π and σ by ϵ, hold $`\Theta=3H`$ fixed and supply a linear sector map *P*. The [projected expansion](CMBLean/CurvaturePotential.lean) retains the quadratic term,

```math
P R(\epsilon)=
\epsilon\left(P E+\frac12 P\pi-H P\sigma\right)
+\epsilon^2 P\left[(\sigma\sigma^{\mathsf T})_{\rm PSTF}\right].
```

Here *R* is the intrinsic PSTF Ricci tensor and $`\mathsf T`$ in the product denotes matrix transpose. Taking *P* to select the tensor sector gives Eq. (E1) at linear order. The proof assumes the projection. Constructing the tensor connection, evolving the tensor amplitude and treating polarisation remain separate tasks. The scalar point-mass division into equal contributions has no justification from this projection.

**Independent checks.** The [rational tests](scripts/test-appendix-e.py) integrate both terms in each row directly against real spherical harmonics. Two oblique wavevectors and two tensor seeds give 140 non-zero pairings for ℓ = 4 through 10. For 124 non-zero wavevectors the scalar symbol has non-zero divergence and zero transverse trace-free projection. In each case a transverse tensor has zero divergence and survives the same projection. A constant mode supplies the zero-wavevector control. In 72 Gauss comparisons, opposite amplitudes isolate the odd and even parts. Mixed shear supplies non-zero quadratic projections where a purely transverse trace-free matrix squared has an isotropic transverse block.

The comparison covers 133 of 164 observations. Of these, 77 are proved within scope, 42 are partial and 14 are inputs. The 861 links name 336 exports directly. The [dependency table](evidence/programme-ii/v1.1.6-dependencies.csv) reaches 453 of 563 exports including the roots.

**Verified v2.0.17 build.** [Run 50588812278](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50588812278) at [cac8719ac8d10353b99bc2e6b087e26acf22b3ed](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/cac8719ac8d10353b99bc2e6b087e26acf22b3ed) restored all 565 files from `CMBLean-v2.0.17.zip` (SHA-256 `032d5aa21095b44efba2616b921eba528799c9e68f02bd19bb0aade4b242632b`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all seventeen test scripts passed. Separate local checks on disposable copies rejected removal of each of V4-154–156 with its links and detected all 18 deliberate errors in the angular weights, projections, divergence and Gauss coefficients. In 300 additional rational cases the transverse trace-free projector agreed with an expansion in two orthogonal polarisation tensors. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50588812278/artifacts/17351620510) has SHA-256 `1f51849f8e315786276d5460e6a7425425db12305a59dcb4e1bf48767c4fea13`.

## Threading shift along a ray

**v2.0.16 · V4-149–153.** [App. D of v1.1.6](evidence/programme-ii/v1.1.6-claims.csv), lines 2766–2845, recovers Eq. (76) from the photon split. The [comparison](evidence/programme-ii/v1.1.6-evidence.csv) records four proofs within scope and one partial result. The sign of the Hubble term follows from varying the observer used to project the direction rate.

**V4-149 and V4-150 · Eqs. (D1) and (D2).** For a fixed null momentum p = E(u+e), the [exact boost](CMBLean/PhotonBoost.lean) gives $`\tilde E=\gamma E(1-v\cdot e)`$. The derivative of γ at rest vanishes. Differentiating $`\tilde e=p/\tilde E-\tilde u`$ therefore gives

```math
\delta E=-E(v\cdot e),\qquad
\delta e=-v+(v\cdot e)(u+e).
```

The time component gives $`g(u,\delta e)=-v\cdot e`$, as required by the variation of g(u,e) = 0. Also $`g(e,\delta e)=0`$. Projecting into the original rest space then gives −Pv, where $`P=h-e\otimes e`$ is the original screen. The [energy rescaling](CMBLean/BrightnessBoost.lean) in T07 uses the same Doppler factor. The rate comparison requires no bolometric integration.

**V4-151 · Eq. (D3).** T00 proves the [rest components of the direction law](CMBLean/PhotonDirectionRate.lean) for a metric-compatible connection along an affine null geodesic with the specified threading gradient. For a family of observers *U*, write $`B(X)=\nabla_X U`$, $`q=d(1/E)/d\lambda`$ and $`R=\nabla_p e=q p-B(p)`$. The [T08 calculation](CMBLean/MovingScreen.lean) takes $`h_U R=-E K`$ near the background as a hypothesis for each family. The prime below denotes an affine derivative. The variation δ differentiates the family parameter.

Since $`h_U R=R+g(U,R)U`$ and Pu = 0, the first variation on the original screen is

```math
P\delta(h_U R)=P\delta R+g(u,R_0)P\delta U.
```

The variation of the scalar pairing multiplies Pu. The term $`\delta q\,Pp`$ vanishes because *P* annihilates both *u* and *e*. The variation of the energy on the right multiplies K₀ = 0.

**V4-152 · Eq. (D4).** Differentiating g(u,e) = 0 and using $`g(u,\nabla_p u)=0`$ gives

```math
g(u,\nabla_p e)=-g(e,\nabla_p u)
=-\frac{g(p,\nabla_p u)}{E}
=\frac{E'}{E}
=-E\left(\frac{\Theta}{3}+A\cdot e+\sigma_{ab}e^ae^b\right).
```

The penultimate equality uses $`\nabla_p p=0`$. T00 proves the [affine energy rate](CMBLean/PhotonEnergyRate.lean). T08 evaluates the background pairing directly from q₀ = H and $`B_0(p)=EH e`$, whence R₀ = EH u and $`g(u,R_0)=-EH`$. This establishes the coefficient required in Eq. (D5). The [linked declarations](evidence/programme-ii/v1.1.6-links.csv) leave the general identification of the direction contraction with E′/E to the calculation above. Its first variation would multiply an already first-order tilt.

**V4-153 · Eq. (D5).** Compare two families with the same momentum at each parameter value and the same full background gradient. Denote the differences of their first variations of *U* and *B* by *v* and *L*. Both $`H\delta p`$ and $`B_0(\delta p)`$ cancel between the families. Thus for *E* > 0

```math
-E P\Delta K=-E P\bigl(L(u)+L(e)\bigr)-EH Pv,\qquad
P\Delta K=P\left(\frac{dv}{dt}+Hv\right).
```

Here Δ K denotes the difference of the first variations and $dv/dt=L(u)+L(e)$ along the background ray. The independent kinematic reduction uses the acceleration shift L(u)+Hv, the symmetric trace-free spatial gradient and the curl. The curl cancels the transposed gradient contribution and the trace is radial. Both routes give the same first-order screen rate.

**Independent checks.** The [rational tests](scripts/test-appendix-d.py) reconstruct one photon in 60 finite boosts and compare 360 pairs of first variations in a parallel frame. They include changes of the common momentum, longitudinal and transverse tilts, gradients with curl, pure expansion and both signs of *H*. For constant transverse tilt the projected change of *R* alone vanishes. Changing the projector supplies the entire rate shift. Holding it fixed misses the term in all 72 cases with $`H Pv\ne 0`$.

The comparison now covers 130 of 164 observations. Of these, 75 are proved within scope, 41 are partial and 14 are inputs. The 835 links name 335 exports directly. The [dependency table](evidence/programme-ii/v1.1.6-dependencies.csv) reaches 452 of the 563 exports including those roots.

**Verified v2.0.16 build.** [Run 50104804163](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50104804163) at [5bedfa66c06481eb5f797411bd30795014ea5f8c](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/5bedfa66c06481eb5f797411bd30795014ea5f8c) restored all 564 files from `CMBLean-v2.0.16.zip` (SHA-256 `ba37cb7f98fe9086774a3f5ac39b3222d5e611a37098544fd54bd011bc654df9`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all sixteen test scripts passed. Separate local checks on disposable copies rejected removal of each of V4-149–153 with its links and detected all 14 deliberate errors in the boost, redshift, projector and kinematic calculations. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50104804163/artifacts/17141602715) has SHA-256 `f6a415570902ab0493c0e02f41d92169dd19572631745ba4599989a32f5b73fe`.

## Fourier substitution and angular average

**v2.0.15 · V4-145–148.** [App. C of v1.1.6](evidence/programme-ii/v1.1.6-claims.csv), lines 2706–2765, derives the coefficients of Eq. (91). The [comparison](evidence/programme-ii/v1.1.6-evidence.csv) records three proofs within scope and one partial result. The distinction in Eq. (C3) concerns the bound for the radius itself and the bound for a spectrum evaluated at that radius.

**V4-145 · Eq. (C1).** At fixed $`\boldsymbol\ell`$ the substitution $`\boldsymbol L=\boldsymbol\ell-\boldsymbol\ell'`$ is a translation composed with negation. Its absolute Jacobian is one. The [change of variable](CMBLean/SkySpectrum.lean) gives the kernel $`[(\boldsymbol\ell-\boldsymbol L)\cdot\boldsymbol L]^2`$ with $`C^\psi_L C_{|\boldsymbol\ell-\boldsymbol L|}`$ and leaves $`-\ell^2 R C_\ell`$ unchanged. The measure remains $`d^2L/(2\pi)^2`$. For radial spectra, [polar integration](CMBLean/SkyPolar.lean) gives $`L\,dL/(2\pi)`$ times a normalised circle mean. The separate three-dimensional volume convention at the start of App. C supplies no additional factor here.

The substitution is exact for the explicit integral. Under the T18 covariance hypotheses the [identification of another representing density](CMBLean/SkyUniqueness.lean) holds almost everywhere. The plane null set cannot simply be discarded on an arbitrarily chosen circle. As a check on the substitution, two distinct quadrature rules integrate the same polynomial on a displaced lens rectangle and its reflected source rectangle. An affine source weight makes a shift of the support detectable.

**V4-146 · Eq. (C2).** Write μ for the cosine of the angle between the two nonzero vectors. The [kernel](CMBLean/CircleMoments.lean) is exactly

```math
(\ell L\mu-L^2)^2=\ell^2L^2\mu^2-2\ell L^3\mu+L^4 .
```

At either zero vector the Cartesian expression remains defined. The mixed term has a negative sign before multiplication by the first variation of the spectrum. Dropping it as odd before this multiplication would lose a full unit of the slope coefficient.

**V4-147 · Eq. (C3).** An elementary bound makes the angular uniformity explicit. Put $`r=|\boldsymbol\ell-\boldsymbol L|`$, $`a=\ell-L\mu`$ and $`q=L^2(1-\mu^2)`$. For ℓ > 0 and $`0\le L\le\ell/2`$, both *r* and *a* lie in $`[\ell-L,\ell+L]`$. Since $r^2-a^2=q$, rationalisation gives

```math
\left|r-\ell+L\mu-\frac{q}{2\ell}\right|
=\frac{q\,|2\ell-r-a|}{2\ell(r+a)}
\le \frac{L^3}{\ell^2}.
```

Here $`r+a\ge\ell`$ and $`|2\ell-r-a|\le 2L`$. The error vanishes in either collinear direction. Scaling out ℓ makes the bound independent of the choice of units.

The [exported local theorems](CMBLean/SkyLocal.lean) differentiate C(r) at *L* = 0. They give $`-\mu C'_\ell`$ and $`(1-\mu^2)C'_\ell/\ell+\mu^2 C''_\ell`$ for the first and second derivatives. With a common bound *M* on the third derivative of the composition, the error after its quadratic Taylor polynomial is bounded by ML³/2 on $`[0,d]`$ for $`0<d<\ell`$. The direct bound for *r* above is independent evidence. The exported theorem assumes the smoothness and derivative bound on the composition.

**V4-148 · Eq. (C4).** The [polynomial calculation](CMBLean/Quartic.lean) separates coefficient extraction from the [circle moments](CMBLean/CircleMoments.lean). The odd moments vanish. The second and fourth moments are 1/2 and 3/8. At order L⁴ the four contributions are

| Factor | Angular weight | Mean |
|---|---|---:|
| $`C_\ell`$ | 1 | 1 |
| $`\ell C'_\ell`$ from the mixed kernel term | 2μ² | 1 |
| $`\ell C'_\ell`$ from the radius curvature | $`\mu^2(1-\mu^2)/2`$ | 1/16 |
| $`\ell^2 C''_\ell`$ | μ⁴/2 | 3/16 |

The quadratic term $`\ell^2 L^2 C_\ell/2`$ integrates to $`\ell^2 R C_\ell`$. With integrable third and fifth radial moments the [retained cancellation](CMBLean/SkyRetained.lean) therefore leaves precisely the bracket $`C_\ell+17\ell C'_\ell/16+3\ell^2 C''_\ell/16`$ weighted by $`L^5 C^\psi_L/(2\pi)`$.

**Order check.** The [mean of the quadratic Taylor product](CMBLean/SkyAngularError.lean) also contains $`L^6(C'_\ell/\ell+C''_\ell)/4`$. This coefficient belongs to that product. For a local profile $`C(r)=(r^2-\ell^2)^2`$ the exact mean of the kernel times the profile is

```math
\tfrac32\ell^4L^4+\tfrac{13}{2}\ell^2L^6+L^8.
```

The Taylor product gives the same fourth-order term but only $`2\ell^2 L^6`$ at sixth order. Thus Eq. (C4) is correct through its stated order. For the full convolution the [fixed-radius limit](CMBLean/SkyPlaneLimit.lean) additionally needs the smoothness, boundedness and tail hypotheses of [V4-129](AUDIT.md#squeezed-residual-and-ensemble-variance). The limit controls the error relative to the absolute fifth moment even if the bracket vanishes.

**Checks.** The [rational tests](scripts/test-appendix-c.py) cover 25 plane substitutions, 625 Cartesian kernels, 900 radius bounds and 96 angular averages. Eight equally spaced directions integrate the angular polynomials of degree at most four exactly. Opposite angles cancel odd terms. The [44 additional links](evidence/programme-ii/v1.1.6-links.csv) bring the total to 807. Of 125 observations, 71 have proofs within scope, 40 have partial evidence and fourteen are inputs. The 335 named declarations reach 452 exports through the [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv).

**Verified v2.0.15 build.** [Run 50100296671](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50100296671) at [b43d91ae84bba068e847225f34f8fa35b3ffaf2c](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/b43d91ae84bba068e847225f34f8fa35b3ffaf2c) restored all 563 files from `CMBLean-v2.0.15.zip` (SHA-256 `2350a95bdf87c929e199f98e00da8bcee3698561b03393be8f213d3a657dbb2b`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all fifteen test scripts passed. In a disposable copy the checker rejected removal of V4-148 and its links. The finite tests detected all 13 deliberate errors in the plane substitution, kernel, radius estimate and angular average. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50100296671/artifacts/17138613766) has SHA-256 `de7ee690cc3e1e1a3f34ebc5136ffea2669054a2ae1a61771f20c1750434b637`.

## Conventions and the single trace

**v2.0.14 · V4-138–144.** [App. A and App. B](evidence/programme-ii/v1.1.6-claims.csv) of v1.1.6 occupy lines 2606–2705. App. C starts at line 2706. The C0–C6 labels below refer to rows of Tab. III. The [comparison](evidence/programme-ii/v1.1.6-evidence.csv) records three results proved within scope, two partial results and two inputs.

**V4-138 · C0 and C1.** The distinction between exact equality, almost-FLRW order and a further smallness assumption is part of the manuscript convention. With g(u, u) = −1, null *p* and E = −g(p, u) > 0, the [direction split](CMBLean/PhotonEnergyRate.lean) gives e = p/E−u, g(e,u) = 0 and g(e,e) = 1. The projected metric annihilates *u* and restricts to the positive spatial metric on the rest space. The [tensor pairing](CMBLean/IntrinsicPSTF.lean) uses the corresponding Euclidean inner product in orthonormal components. There is no extra sign from contracting two spatial slots.

**V4-139 · C2.** T00 takes the decomposition of the velocity gradient as a hypothesis. The [spatial projection](CMBLean/PhotonDirectionRate.lean) needs the rest-space identification of the rotation term. The definitions of the Weyl components and the Riemann sign remain supplied conventions. T13 starts from the irrotational Gauss and shear equations. Eliminating the shear rate and acceleration gradient cancels the acceleration square. At zero shear the [PSTF Ricci identity](CMBLean/CurvaturePotential.lean) is exact under these hypotheses,

```math
{}^{(3)}R_{\langle ab\rangle}=E_{ab}+\tfrac12\pi_{ab}.
```

The scalar Hessian relations in C2.5 have a different order. In C2.6 equality of projected gradients leaves a kernel. Even a constant vector on a flat patch has vanishing PSTF gradient. Recovering $`A_a=D_a\Phi_A`$ requires a choice of domain or boundary data. The [Born calculation](CMBLean/LineOfSight.lean) uses the acceleration relation as an input.

**V4-140–141 · C3 and C4.** For a nonzero flat scalar mode take *k* > 0 physical and $`Q_{A_\ell}=(-k)^{-\ell}D_{\langle A_\ell\rangle}Q`$. Then X = −A Q with spatially constant amplitude *A* gives $`D_aX=+kA Q_a`$ and $`D_{\langle a}D_{b\rangle}X=-k^2 A Q_{ab}`$. The minus sign of the scalar expansion fixes the convention for reporting *A*.

For a real plane mode with unit axis *s*, write $`Q_{A_\ell}=(-k)^{-\ell}Q^{(\ell)} O_{A_\ell}(s)`$, taking derivatives along *s*. The projected gradient supplies −k on raising. In the divergence the second spatial derivative supplies −k² and the extra normalisation contributes $(-k)^{-1}$. Contracting the remaining axis gives

```math
D^aQ_{aA_\ell}=+k\,\frac{\ell+1}{2\ell+1}Q_{A_\ell}.
```

The [angular contraction](CMBLean/AngularContractions.lean) proves the rational factor. The flat cosine Hessian provides a spatial check at second derivative order. The 563 exports contain no general all-rank spatial harmonic divergence theorem establishing C4.3–C4.5. Extending the mode calculation to an infinite superposition would also require justification for termwise differentiation.

**V4-142 · C5.** In three dimensions, for a unit direction, the [squared norm](CMBLean/AngularNorm.lean), [sphere integral](CMBLean/AngularNormalization.lean) and [projector trace](CMBLean/ProjectorTrace.lean) give

```math
\beta_\ell=\frac{\ell!}{(2\ell-1)!!},\qquad
\Delta_\ell=\frac{4\pi\beta_\ell}{2\ell+1},\qquad
\mathrm{tr}\,P_\ell=2\ell+1.
```

At rank two, the axial polynomial is $`\mu^2-1/3`$. Its mean square is 4/45, equal to $`\Delta_2\beta_2/(4\pi)`$. The additional $`\beta_2`$ comes from pairing the test tensor with itself. For any PSTF coefficient the [diagonal pairing](CMBLean/FiniteAngularSky.lean) allows the projection on the direction product to be dropped. These statements concern fixed ranks. Convergence of a sky expansion requires separate hypotheses.

**V4-143 · C6.** At target rank ℓ the one- and two-axis contractions have factors $`(\ell+1)/(2\ell+1)`$ and $`(\ell+1)(\ell+2)/[(2\ell+1)(2\ell+3)]`$. At ℓ = 2 these are 3/5 and 12/35. The [raising identity](CMBLean/AngularRaising.lean) has unit coefficient on the highest tensor. The metric term has coefficient $`\ell/(2\ell+1)`$ with the projection on the trailing slots. The scalar case has no lower term. The equal fractions in C4.4 and C6.1 enter different operations.

**V4-144 · App. B and C5.9.** Eq. (32) explicitly assumes that the trace *t* of the symmetric rank-*m* tensor *T* is itself trace-free. Read C5.9 with that condition. In the symmetrised insertion of the metric into *t*, the pair traced against itself contributes three. Each of the 2(m−2) pairs sharing one traced slot contributes one. Each disjoint pair leaves a trace of *t* and vanishes. Thus 2m−1 is a weighted count. There are 1+2(m−2) contributing pair positions before weighting.

```math
\mathrm{tr}\,\bigl(h\odot t\bigr)
=\frac{3+2(m-2)}{\binom m2}t,\qquad
P_m T=T-\frac{m(m-1)}{2(2m-1)}\,h\odot t ,
```

where ⊙ denotes the symmetrised product with unit weight. The [Lean proof](CMBLean/SingleTrace.lean) obtains the same factor by applying the polynomial Laplacian to the squared radius times a harmonic polynomial of degree *m* − 2. Its multiplier 4(m−2)+6 is divided by m(m−1) to convert the Laplacian into a trace.

At ranks two and three the trace condition is automatic. At rank four take $`T=h\odot h`$. Its trace is 5h/3 and its double trace is five. A single subtraction gives $`T-(6/7)h\odot(5h/3)=-3T/7`$, whose trace is −5h/7. This rules out an unrestricted reading of C5.9 and leaves Eq. (32) intact.

**Checks.** The [exact rational tests](scripts/test-conventions.py) use 18 photon splits, 27 Gauss components, 60 real mode checks and 121 angular integrals. Direct symmetrisation over metric pairs checks 286 independent component positions of symmetric tensors for insertion ranks two through twelve, plus the rank-four counterexample. The [98 additional links](evidence/programme-ii/v1.1.6-links.csv) bring the total to 763. Of 121 observations, 68 have proofs within scope, 39 have partial evidence and fourteen are inputs. The 335 named declarations reach 452 exports through the [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv).

**Verified v2.0.14 build.** [Run 50036051814](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50036051814) at [74023dcd7711a9d6cf582b6f8f5db27155b6fcdf](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/74023dcd7711a9d6cf582b6f8f5db27155b6fcdf) restored all 562 files from `CMBLean-v2.0.14.zip` (SHA-256 `46b8ab8f0b6c437ffb6ba4062b79c90bcf9337d78e602432b27585ab48ac8a0d`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all fourteen test scripts passed. In a disposable copy the checker rejected removal of V4-144 and its links. The finite tests detected all 17 deliberate errors in the signature, Gauss reduction, harmonic signs, angular normalisation and trace calculation. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50036051814/artifacts/17106982709) has SHA-256 `7d4148eb10158e117c58493348494df5271aeebef9eca78e67325ba6c046ca6e`.

## Interpretation and reproducibility

**v2.0.13 · V4-133–137.** The end of Sec. VII, Sec. VIII and the end matter of [v1.1.6](evidence/programme-ii/v1.1.6-claims.csv), lines 2445–2600, revisit results derived earlier. The [evidence ledger](evidence/programme-ii/v1.1.6-evidence.csv) records two conclusions proved within scope, one partial result and two contextual inputs. Literature and release records carry no Lean theorem links.

**V4-133 · Count the displacement once.** In the scalar Born calculation the [primary emission integral](CMBLean/LineOfSight.lean) separates the change of source position from the intrinsic directional response. Under the scalar field identities and injectivity hypothesis of T13, the former uses the combined gradient of $`\Phi_A-\Phi_H`$. Dividing by the source distance gives the displacement used in the angular remapping. Applying the same displacement again would count it twice. This identification is at the retained order, with the source and endpoint terms kept distinct.

The [fourth-order spectrum](CMBLean/SkyScalarPower.lean) requires the joint independence and covariance hypotheses of T18. The [integral](CMBLean/SkyIntegratedPower.lean) vanishes even when individual modes change. As a finite check, take unit primary powers at (±1,0) and unit potential powers at the four nearest axial neighbours of the origin. With unit Fourier sum weights, *R* = 2. In order from horizontal mode −2 to 2, Eq. (90) gives

```math
(1,-2,2,-2,1).
```

The sum is zero. The original modes lose power, while three others gain it. This example uses the full convolution. It has no separation of lens and source scales. The [squeezed limit](CMBLean/SkyPlaneLimit.lean) requires the additional conditions recorded for V4-129.

**V4-134 · External comparisons.** Three statements can be checked directly in the cited papers. [Beneke and Fidler, Sec. VI](https://arxiv.org/pdf/1003.1834#page=27) distinguish the linear growth of the same-component lensing coupling from the different scaling of polarisation conversion. [Pettinari et al., Eq. (2.5) and Sec. 4.1](https://arxiv.org/pdf/1302.0832#page=8) retain the quadratic terms in the differential system through recombination and omit lensing and time delay from the line-of-sight integral in that calculation. [Pitrou, Secs. 1.7 and 4.3 in the preprint](https://arxiv.org/pdf/0809.3036) treats local frame transformations and writes the second-order Liouville calculation in Newtonian gauge. The preprint numbering differs from the journal references quoted in v1.1.6. These checks concern the stated calculations. They leave historical priority, the scope of other formulations and the capabilities of later code versions open.

**V4-135 · Physical endpoints.** The [rate shift](CMBLean/MovingScreen.lean) and [multipole relabelling](CMBLean/MultipoleRelabelling.lean) describe changes in the local representation at their stated orders. The [receiver theorem](CMBLean/FixedEndpoint.lean) fixes the physical emitter and receiver, the selected characteristic, the emitted distribution and the transported source. The terminal scalar agrees for either intermediate threading. Integrating in the same receiver basis gives equal brightness multipoles and, with a common positive bolometric constant and nonnegative temperatures, equal temperature multipoles at every rank. The [hierarchy calculation](CMBLean/ReceiverHierarchy.lean) uses its own regularity, energy endpoint and angular hypotheses. Exact receiver agreement does not require equality of the local acceleration and shear stencils.

In the finite test, two non-collinear boosts are undone in reverse order before the same physical receiver boost is applied. Reversing the order of the inverse operations changes the resulting momentum. This is a check of the local frame transformation. A comparison of numerical transport solutions would require independent evolutions.

**V4-136 · Open tests.** The [shear operator](CMBLean/SkyShear.lean) acts on general PSTF intensity data. The [large-rank classification](CMBLean/SkyObservation.lean) uses uniform bounds on the other responses. Neither result supplies tensor evolution, polarisation or a numerical convergence rate. For example, cutting a Legendre expansion at N = n−1 removes $`P_n`$. Its angular derivative would have supplied

```math
(1-x^2)P'_n(x)=\frac{n(n+1)}{2n+1}\left(P_{n-1}(x)-P_{n+1}(x)\right).
```

The factor grows with rank. Its contribution also depends on the discarded amplitude and subsequent evolution. Estimating a closure error requires both. A two-threading solver comparison remains open.

**V4-137 · Companion provenance.** The v1.1.6 bibliography cites bundle v1.0.0 and [DOI 10.25375/uct.34069509](https://doi.org/10.25375/uct.34069509). The [tagged GitHub manifest](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/12796a19f7a920608a0538f90bf7fdb7ef72e727/FILE-MANIFEST-SHA256.txt) at commit 12796a19f7a920608a0538f90bf7fdb7ef72e727 has 122 entries. The digests of ten selected files agree with it, including the [conventions](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/12796a19f7a920608a0538f90bf7fdb7ef72e727/provenance/conventions.md), [frame tests](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/12796a19f7a920608a0538f90bf7fdb7ef72e727/tests/test_frames.py), [AI provenance](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/12796a19f7a920608a0538f90bf7fdb7ef72e727/provenance/AI-PROVENANCE-v1.md) and [supplement source](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/12796a19f7a920608a0538f90bf7fdb7ef72e727/SUPPLEMENTARY-MATERIAL-v1.0.0.tex).

The tagged figure scripts produce an [Appendix F comparison](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/12796a19f7a920608a0538f90bf7fdb7ef72e727/scripts/figure_f1_appendix_f.py), an [angular spectrum](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/12796a19f7a920608a0538f90bf7fdb7ef72e727/scripts/figure_f3_angular_spectrum.py) and a [correlation function](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/12796a19f7a920608a0538f90bf7fdb7ef72e727/scripts/figure_f4_correlation.py). The [frozen v1.1.6 archive](evidence/programme-ii/sources.json) contains the three figure PDFs named two_halves, efficiency and threadings_residual. These are different sets. The tag alone does not substantiate regeneration of every manuscript figure or symbolic verification of every contraction and coupling. The DOI deposit could not be independently matched to the tag. Keep the cited version separate from the later source-recovery commit.

**Checks.** The [finite tests](scripts/test-interpretation.py) give five changed modes, 72 comparisons of frame transformations and 17 polynomial projections. The optional companion check compares the pinned manifest and ten selected files without executing external code. The [56 additional links](evidence/programme-ii/v1.1.6-links.csv) bring the total to 665. Of 114 observations, 65 have proofs within scope, 37 have partial evidence and twelve are inputs. The 284 named declarations still reach 441 exports through the [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv).

**Verified v2.0.13 build.** [Run 50033037962](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50033037962) at [cbb40261b8d1764253a99025deb61a0235418a05](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/cbb40261b8d1764253a99025deb61a0235418a05) restored all 561 files from `CMBLean-v2.0.13.zip` (SHA-256 `4f6c3c810dc7ace72de57ff299b270c36136c49f3af7d21b28a6d4389758d5e0`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all thirteen test scripts passed. In a disposable copy the checker rejected removal of V4-136 and its links. The finite tests detected all twelve deliberate errors in the spectral, frame and truncation calculations. The separate local companion check rejected individual alterations to the manifest and each of the ten selected files. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50033037962/artifacts/17106670463) has SHA-256 `1132ed6675fc8f02a4c9797480f0de240ca60c3e94110c1a65e592be569dfb99`.

## Squeezed residual and ensemble variance

**v2.0.12 · V4-129–132.** In [Sec. VII](evidence/programme-ii/v1.1.6-claims.csv) of v1.1.6, lines 2394–2444, Eq. (91) describes a local spectral approximation. The one-point variance statement applies to the exact sampled field. The [comparison](evidence/programme-ii/v1.1.6-evidence.csv) records three results proved within scope and partial evidence for the discussion of multiple images.

**V4-129 · Eq. (91).** The [circle mean](CMBLean/CircleMoments.lean) of the retained product has quadratic term $`\ell^2 L^2 C_\ell/2`$ and zero cubic term. The radial measure supplies another power of *L*. After [cancellation](CMBLean/SkyRetained.lean) against $`\ell^2R C_\ell`$ the retained expression is

```math
\frac{1}{2\pi}\int_0^\infty L^5 P(L)\,dL
\left(C_\ell+\frac{17}{16}\ell C'_\ell+\frac{3}{16}\ell^2 C''_\ell\right),
\qquad P(L)=C^\psi_L .
```

This identity for retained terms is exact. The [plane limit](CMBLean/SkyPlaneLimit.lean) compares it with Eq. (90) for fixed ℓ > 0. Write $`J_j(d)=\int_d^\infty |L^5 P_j(L)|\,dL`$. For measurable spectra with integrable third and fifth radial moments and $`J_j(0)>0`$, take $`0<d_j<\ell`$ tending to zero with $`J_j(d_j)=o(d_j^2J_j(0))`$. The error is $`o(J_j(0))`$, including when the bracket vanishes. The temperature spectrum has a continuous extension, is bounded on nonnegative radii, differentiable at positive radii and twice differentiable at ℓ. The [shifted spectra](CMBLean/SkyLocal.lean) are three times continuously differentiable up to each cut with one third-derivative bound over directions and cuts. The [polar reduction](CMBLean/SkyPolar.lean) applies pointwise to the explicit convolution. Another representing density agrees almost everywhere on the plane, which alone gives no equality on a specified circle.

For a check at ℓ = 1, let C(r) = r² up to radius three with a smooth bounded continuation. For $`0\le L\le2`$ the exact angular mean is $L^2/2+7L^4/2+L^6$. With a unit lens spectrum on $`[0,d]`$, the error multiplied by $`2\pi/J(0)`$ is 3d²/4. Adding a band of height d⁶ on $`[1,2]`$ leaves the normalised error above two even as *d* tends to zero. The outer band carries 63/64 of the fifth moment. Reducing its height to $d^{10}$ restores the tail condition. A general large-ℓ limit or a uniform estimate across sharp features would require further hypotheses.

**V4-130 · Power laws.** For $`C_\ell=A\ell^{-n}`$ the [retained coefficient](CMBLean/CircleMoments.lean) divided by a nonzero $`C_\ell`$ is

```math
1-\frac{17n}{16}+\frac{3n(n+1)}{16}
=\frac{(n-2)(3n-8)}{16}.
```

Both 2 and 8/3 annul this coefficient. An independent check sets t = L/ℓ and $`z=\exp(i\phi)`$ and extracts the constant Laurent term of the angular kernel times $(1-tz)^{-n/2}(1-t/z)^{-n/2}$. With $`\ell=C_\ell=1`$ and n = 8/3, the coefficient of t⁶ is −2/243. The second zero thus illustrates the order restriction. Substitution at positive radius makes no assertion about integrability of a global power law.

**V4-131 · Ensemble and integrated power.** On the product probability space the [sampling theorem](CMBLean/SkyEnsemble.lean) preserves common mean m₁, second moment m₂ and variance $`m_2-m_1^2`$ for an independent measurable position. The field is jointly measurable with integrable square at every position. If integrable spectra represent the two variances at zero separation, their integrals coincide. Separately, the [fourth-order integral](CMBLean/SkyIntegratedPower.lean) vanishes by the radial lens covariance and integrable component second moments in Eq. (90). Neither proof uses Eq. (91).

Take all permutations of (−1,0,3) with equal probabilities. Every site has mean 2/3, second moment 10/3 and variance 26/9. Sending every ray to a single fixed site preserves these ensemble moments but puts all realised power in the zero mode. Selecting the brightest site instead gives the constant value three and zero ensemble variance. This last selection depends on the field.

**V4-132 · Multiple images.** Several directions may sample the same source value. The sampling theorem requires only a forward map, with one value per observed direction. [Fixed-endpoint transport](CMBLean/FixedEndpoint.lean) compares solutions along an already selected characteristic, including a common branch at a caustic. Ray selection and the transport data remain inputs. A singular Jacobian alone does not imply several preimages. The maps $`(x,y)\mapsto(x^2,y)`$ and $`(x,y)\mapsto(x^3,y)`$ are both singular at *x* = 0, but only the first gives a pair of images for a positive first source coordinate. A translation has unit Jacobian for every displacement, yet the quadratic Taylor approximation to T(x) = x³ at zero misses the entire cubic increment. These examples distinguish invertibility, sampling and truncation error.

**Checks.** The [rational tests](scripts/test-squeezed.py) cover 37 power-law slopes, 36 radial cases, all 27 three-site maps (21 non-injective) and eight geometry controls. The [60 additional links](evidence/programme-ii/v1.1.6-links.csv) bring the total to 609. Of 109 observations, 63 have proofs within scope, 36 have partial evidence and ten are inputs. The 284 named declarations reach 441 exports through the [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv).

**Verified v2.0.12 build.** [Run 50029834107](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50029834107) at [d0520ea609ea3a4fcc510899c3ce16c9be40da89](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/d0520ea609ea3a4fcc510899c3ce16c9be40da89) restored all 560 files from `CMBLean-v2.0.12.zip` (SHA-256 `e6e4df893c5161d7a01e82292fce08a3308f4baaa67e916c3b3d3d4914219d83`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references and all twelve test scripts passed. In a disposable copy the checker rejected removal of V4-132 and its links. The finite tests detected all 14 deliberate errors in the angular coefficients, radial measure, spectral tail and sampling calculation. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/50029834107/artifacts/17104292905) has SHA-256 `5cac365389e090a944a51b6bf73a353061bc0d91f188df3d54162b0105419cea`.

## Remapping and fourth-order power

**v2.0.11 · V4-124–128.** In [Sec. VII](evidence/programme-ii/v1.1.6-claims.csv) of v1.1.6, lines 2323–2393, the cubic field first enters the fourth-order power. The [comparison](evidence/programme-ii/v1.1.6-evidence.csv) separates the angular derivative, the retained field expansion and the ensemble average. The first two observations have partial evidence. The last three have proofs under the stated hypotheses.

**V4-124 · Eq. (87).** Write $`s=\chi_{\ast}>0`$, r = χ and $`U=\Phi_A-\Phi_H`$, suppressing the time argument. At *r* > 0 the [directional derivative](CMBLean/LineOfSight.lean) in direction *v* is

```math
D_\theta\left[-\frac{s-r}{sr}U(r\theta)\right]v
=-\frac{s-r}{s}DU(r\theta)v.
```

The angular derivative supplies precisely the factor of *r* required by the displacement weight. In one transverse dimension, $U(x)=x^p$ for a positive integer *p* gives $`\psi=-s^p\theta^p/[p(p+1)]`$. Its derivative agrees with the integrated transverse force divided by the source distance, including the negative sign. A constant offset has zero angular derivative but gives a logarithmic divergence at the observer. Subtracting the value on a reference direction at each distance removes that offset. To pass to the integrated identity one still needs convergence and a bound permitting differentiation under the integral. For example, a uniform bound on the transverse gradient along the intervening angular segments suffices on a finite screen interval.

**V4-125 · Eq. (88).** The [power polynomial](CMBLean/RemapPower.lean) uses the three retained field amplitudes u,v,w of orders one, two and three. In the squared modulus of $`\lambda u+\lambda^2 v+\lambda^3 w`$ the cubic and quartic coefficients are

```math
2\,\mathrm{Re}(u\overline v), \qquad |v|^2+2\,\mathrm{Re}(u\overline w).
```

The factor two in the second expression cancels the Taylor factor one half on the Hessian. A translation of a unit Fourier mode through phase $`\lambda q`$ gives v = iq and w = −q²/2. Keeping only the square of the quadratic field would assign a power increase of q² to a pure phase change. T17 proves the coefficient identities for the supplied expansion. The remainder estimate for the displaced field remains separate.

**V4-126 · Cubic mean.** For each component, independence of the centred deflection from the joint temperature and gradient factors the mean of $`\alpha_i T\,\partial_iT`$. T17 requires joint measurability and integrability of $`\alpha_i`$ and $`T\,\partial_iT`$. For independent fair signs X,Y, the variables X,Y,XY are centred and pairwise uncorrelated, yet their product is identically one. The alternative odd-moment argument requires a jointly centred Gaussian vector and lies outside this proof. The [two-position factorisation](CMBLean/SkyPairPower.lean) at fourth order requires independence from the source Hessians as well.

**V4-127 · Eq. (89).** With Fourier measure $`d^2L/(2\pi)^2`$, the gradient pair contributes L² to the trace and the polar measure supplies *L*. The [radial calculation](CMBLean/SkyRadial.lean) gives equal diagonal entries and vanishing off-diagonal entries. Hence the [deflection second moment](CMBLean/SkyScalarPower.lean) gives

```math
R=\frac12\,\mathbb E|\boldsymbol\alpha|^2
=\frac{1}{4\pi}\int_0^\infty L^3 C^\psi_L\,dL.
```

For a unit spectrum on an annulus $`a\le L\le b`$, either Cartesian component gives $`\pi R=(b^4-a^4)/16`$.

**V4-128 · Eq. (90).** The gradient product gives the squared kernel in the [convolution](CMBLean/SkySpectrum.lean). Each temperature–Hessian pairing contributes $`-\ell^2 R C_\ell/2`$. The sign follows from [differentiating the scalar covariance](CMBLean/SkyDerivatives.lean) twice on the same argument. Both terms scale as $`\lambda^4`$ when the two fields scale together, since each spectrum and *R* scale as $`\lambda^2`$.

The proof assumes homogeneous scalar second moments, integrable spectral moments through order two, a radial lens spectrum and local integrable bounds for the differentiated products. The joint deflections at both positions must be independent of the source values, gradients and Hessians there. Synthesis at every separation identifies the [integrable density almost everywhere](CMBLean/SkyUniqueness.lean). The cubic cancellation alone cannot supply this factorisation. Correlated fields require a separate fourth-moment calculation.

**Checks.** The [independent tests](scripts/test-remapping.py) cover 72 potential derivatives, cubic moment controls and 21 annuli. On a torus, direct multiplication of the three retained field terms for 2,304 phase tuples gives 372 mode comparisons, keeping the square and cross contributions separate. Multiplying both fields by −2 or 3 multiplies each contribution by 16 or 81. The annulus test checks the continuum normalisation separately. The [40 additional links](evidence/programme-ii/v1.1.6-links.csv) bring the total to 549. Of 105 observations, 60 have proofs within scope, 35 have partial evidence and ten are inputs. The 239 named declarations reach 396 exports through the [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv).

**Verified v2.0.11 build.** [Run 49996949231](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49996949231) at [2bc2f883f6e22329ef40ee75dad8b749aab8df2f](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/2bc2f883f6e22329ef40ee75dad8b749aab8df2f) restored all 559 files from `CMBLean-v2.0.11.zip` (SHA-256 `167c45f7f2cd21a46421e6241243a8f4832938fbc9a6872e64f3dade6a9374d3`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references, the earlier tests and the remapping checks passed. In a disposable copy the checker rejected removal of V4-128 and its links. The finite tests detected all 13 deliberate errors in the potential, moments, radial measure and power calculation. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49996949231/artifacts/17090640408) has SHA-256 `8c45a9a0d55cb4decff65277fc90fb9038114c95412a9647f4c34359f377831e`.

## Angular labels and physical endpoints

**v2.0.10**

**V4-109–110 · Eqs. (73)–(74).** At one event write the tilt as tw, let $`d=w\cdot e`$ and let ρ be the derivative at zero of the ratio of the original reference temperature to the tilted reference temperature. The [T09 variation](CMBLean/MultipoleRelabelling.lean) follows the same photon through the change of direction label. Its common-label derivative is

```math
\left.\frac{d}{dt}\widehat\tau_t(e)\right|_{t=0}
=-d-d\tau+\rho(1+\tau).
```

Composition absorbs the change of argument. The modulation and reference terms remain in the full derivative. Eq. (73) retains the negative Doppler dipole at the stated order. For the resulting additive law, projection of $`-v\cdot e`$ shifts the rank-one coefficient by −v and leaves every continuous-sky PSTF test of rank at least two unchanged. This is the scope of Eq. (74).

**V4-111 · Eq. (75).** The direction label has derivative $`-P_e w`$. Holding the argument fixed therefore adds $`+(P_e w)\cdot\partial_e\tau`$ to the common-label derivative. For a finite PSTF sky the two input ranks ℓ − 1 and ℓ + 1 carry the respective angular multipliers

```math
-(\ell-1),\qquad \frac{(\ell+1)(\ell+2)}{2\ell+3},\qquad \ell\ge2.
```

At the dipole the quadrupole contraction has multiplier 6/5 and the additive shift is −v. An infinite series requires convergence control. The choice of input dipole matters if unenhanced quadratic terms are kept. In an axial test with direction cosine μ, applying $`v(1-\mu^2)\partial_\mu`$ to −vμ gives $`-v^2(1-\mu^2)`$. Its ordinary Legendre quadrupole is +2v²/3. This isolates the effect of changing the input in the angular term. It is only one part of the full second-order transformation.

**V4-112 · Exact brightness.** The [photon boost](CMBLean/PhotonBoost.lean) gives a positive $`D=\gamma(1-v\cdot e)`$ independent of the photon energy at a fixed direction. In the [bolometric moment](CMBLean/BrightnessBoost.lean), changing variables to E′ = DE supplies three powers of *D* from the integrand and one from the measure. For the same scalar distribution with integrable moment, $`\Pi_C(e_C)=D^4\Pi_N(e)`$. With nonnegative temperatures and a common positive bolometric constant this gives $`T_C(e_C)=DT_N(e)`$. For contrasts the factor is *D* times the ratio of reference temperatures. The additive Eq. (73) is a truncation of this law.

**V4-113 · Physical endpoints.** The [T10 comparison](CMBLean/FixedEndpoint.lean) assumes a common selected characteristic, including any branch choice, and two solutions with common emission data and scalar source. Each intermediate observer reconstructs the same momentum. Integration along the ray gives equal scalar arrival values. The two predictions then agree in brightness, temperature and all well-defined multipoles in the fixed physical receiver frame. The endpoint velocities need not vanish. The [local hierarchy reduction](CMBLean/ReceiverHierarchy.lean) also uses finite support and its transport hypotheses.

Coverage is partial for the accompanying power claim. The [emission bound](CMBLean/SkyObservation.lean) requires the local baryon-frame restriction and uniform amplitude bounds. Aberration at reception can mix neighbouring high ranks. For a fixed reference and an axial sky with contrast proportional to $`P_2\pm P_3`$, the angular contribution to the quadrupole slope per unit amplitude is ±12/7. Modulation contributes ∓3/7, giving ±9/7. The corresponding fractional quadrupole power slopes are ±18/7. They cancel for equiprobable signs. A general ensemble cancellation requires control of the relevant cross moments. Fixed-endpoint covariance alone does not imply that every realised sky has zero power slope under a change of physical receiver.

**V4-114 · Eq. (76).** On the original FLRW screen, *P* annihilates both *u* and *e*. Differentiating the projected tilt and projecting back gives P dv/dt. The [moving projector](CMBLean/MovingScreen.lean) also varies the observer used to read the direction rate. The background pairing supplies −EH Pv in the affine equation. Division by −E gives +H Pv in the screen rate. For *E* = 5, H = 2/3 and unit transverse tilt, these contributions are −10/3 and +2/3 respectively. The projector term enters once in the rate shift. It carries no independent factor of the multipole rank.

**Checks.** The [boost and relabelling tests](scripts/test-relabelling.py) use rational axial boosts, an independent energy integral, 130 Legendre projections and centred differences for the label and projector derivatives. They cover 40 boost cases and 36 moving screens. The [48 additional links](evidence/programme-ii/v1.1.6-links.csv) bring the total to 509. Of 100 observations, 57 have proofs within scope, 33 have partial evidence and ten are inputs. The 212 named declarations reach 363 exports through the [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv).

**Verified v2.0.10 build.** [Run 49993620878](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49993620878) at [62880c3857706b466f5d974376ca4831453452e3](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/62880c3857706b466f5d974376ca4831453452e3) restored all 558 files from `CMBLean-v2.0.10.zip` (SHA-256 `b1674b50104c5ff777d260893d5d032c944c34f559676285d02d5413fa420a34`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references, the earlier tests and the boost and relabelling checks passed. In a disposable copy the checker rejected removal of V4-114 and its links. The finite tests detected ten deliberate errors in the boost, angular coefficients and projector terms. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49993620878/artifacts/17089137307) has SHA-256 `ab18e9a2853e2a0d1bccd9ff6ff4098cece1bc075188c1ff2a8ff8796a93c269`.

## Fig. 3 and the CDM shear triple

**v2.0.9**

**V4-106 · Fig. 3.** The Newtonian angular term couples the target rank to its neighbours at offsets ±1. The CDM shear term couples offsets ±2 and preserves rank. For a common unit axis and the normalised amplitudes of Eq. (81), let $`R_N`$ and $`R_C`$ denote the upper weight minus the positive lower weight in each shifted pair. The central CDM term $`P_\ell=\ell(\ell+1)/[(2\ell-1)(2\ell+3)]`$ is separate. The solid curve in Fig. 3(b) is $`R_N-R_C`$ and the dashed curve is $`P_\ell`$. Both tend to 1/4.

For ℓ ≥ 4 [T16](CMBLean/AlignedResidual.lean) gives the signed discrepancy

```math
D_\ell=R_N-R_C-P_\ell
=\frac{-4(2\ell^2+2\ell-3)}{(2\ell-3)(2\ell-1)(2\ell+3)(2\ell+5)},
\qquad \ell^2D_\ell\longrightarrow-\frac12 .
```

The logarithmic inset shows the positive separation $`P_\ell-(R_N-R_C)=|D_\ell|`$. At rank four the solid curve is 1152/5005, the dashed curve is 20/77 and the inset gives 148/5005. Counting the preserving term twice would spoil this comparison. The residual compares coefficients on a constant normalised sequence. A general sequence also samples different offsets, as the [stencil decomposition](CMBLean/AlignedStencil.lean) shows.

The first plotted point is at rank three. The [combined CDM projection](CMBLean/AlignedCDM.lean) starts at four because its lower input has rank at least two. Direct Legendre integration at target rank three gives the dipole input weight −2/5 and signed residual −28/495. This separate check leaves the theorem domain unchanged. In the frozen figure PDF, calibrating the axes against their labelled ticks gives agreement within 0.002 PDF points vertically at 19 dashed, 21 solid and six inset vertices inside the plot limits, excluding repeated final points.

**V4-107 · Eq. (71).** Let $`L^a{}_b=D_bv_C^a`$. The scalar velocity gradient is symmetric. With zero reference shear the first-order shear is the trace-free part of *L*. For unit *e* and screen projection $`P_e`$,

```math
\sigma_C e=Le-\tfrac13\mathrm{tr}(L)e,\qquad
P_e(\sigma_C e)=P_e(Le).
```

The trace term is longitudinal. The geodesic CDM assumption removes acceleration and negligible vorticity removes the rotation term at this order. A pure rotation in the first two coordinates sends the first unit vector into the second while its shear vanishes. This provides a control for the symmetry hypothesis. Coverage is partial. [T08](CMBLean/MovingScreen.lean) proves the general projected rate shift given the kinematic variations. The scalar CDM identification in Eq. (71) uses those physical inputs and the screen projection.

**V4-108 · Eq. (72).** The [shear mode tests](CMBLean/ShearHierarchy.lean) assign weights *a* to multiplication by $`\sigma_{ab}e^ae^b`$ and *d* to angular differentiation. Eq. (72) uses (a, d) = (0, 1). The complete brightness hierarchy on the left uses (4,−1). With $`c_2=(\ell+1)(\ell+2)/[(2\ell+3)(2\ell+5)]`$ and common target rank ℓ ≥ 4, the signed multipliers are

| Input rank | Angular term on right | Redshift on left | Total on left |
|---|---:|---:|---:|
| ℓ − 2 | $`-(\ell-2)`$ | 4 | ℓ + 2 |
| ℓ | $`3\ell/(2\ell+3)`$ | $`8\ell/(2\ell+3)`$ | $`5\ell/(2\ell+3)`$ |
| ℓ + 2 | $`(\ell+3)c_2`$ | 4c₂ | $`-(\ell-1)c_2`$ |

The central angular multiplier tends to 3/2. For aligned modes the mixed tensor contraction contributes $`(\ell+1)/[3(2\ell-1)]`$, giving $`P_\ell`$ with limit 1/4. At rank four the angular multiplier is 12/11, the full left coefficient is 20/11 and the aligned angular coefficient is 20/77. Equality of the physical skies uses the [fixed-endpoint result](CMBLean/FixedEndpoint.lean) on a common selected ray.

**Checks.** The [exact tests](scripts/test-cdm.py) cover 108 scalar gradient cases, a rotation control, 30 sphere projections and all 1,998 signed residuals from rank 3 through 2,000. The [30 additional links](evidence/programme-ii/v1.1.6-links.csv) bring the total to 461. Of 94 observations, 52 have proofs within scope, 32 have partial evidence and ten are inputs. The 207 named declarations reach 363 exports through the [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv).

**Verified v2.0.9 build.** [Run 49989240972](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49989240972) at [b4956f54e20dc3f3b70e78241fbeba6672af4862](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/b4956f54e20dc3f3b70e78241fbeba6672af4862) restored all 557 files from `CMBLean-v2.0.9.zip` (SHA-256 `4c767195138e1e7eb8d53181eec4db5cd69b6578bcf179695b753f4b4c140c1c`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references, the earlier tests and the CDM shear checks passed. In a disposable copy the checker rejected removal of V4-108 and its links. The finite tests detected ten deliberate errors in the projection, coefficients and signs. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49989240972/artifacts/17086774312) has SHA-256 `e3a233ddf12635817a77e4869d17dd2deee6a4eaf0ff50b767e1c96aa25d8882`.

## Nine components and distributed emission

**v2.0.8**

**V4-104 · Sec. V H and Tab. IV.** For a differentiable first-order field $`F_\ell`$ and a path with initial velocity *v*, the mixed term in the map is $`DF_\ell(x)[v]`$. [T20](CMBLean/SkyObservation.lean) separates the intrinsic second-order emission and collision coefficients before taking this derivative. In the assumed homogeneous and isotropic background model a shift probes only the energy argument. The six emission coordinates and three receiver coordinates have the following roles.

| Lean indices | Variation | Dependence on observed rank |
|---|---|---|
| 0, 1 | Transverse emission position | Can probe a fine spatial pattern |
| 2 | Radial emission position | Derivative bounded by *R* by hypothesis |
| 3, 4 | Intrinsic emission direction | Derivative bounded by 3M in each local baryon-frame chart |
| 5 | Fractional photon energy | Derivative bounded by *E* by hypothesis |
| 6, 7 | Transverse receiver velocity | Can probe a fine angular pattern through aberration |
| 8 | Longitudinal receiver velocity | Derivative bounded by *L* by hypothesis |

Write $`S_\ell`$ for the sum over indices 0, 1, 6 and 7. With fixed signed shifts, T20 gives

```math
\left|DF_\ell(x)[v]-S_\ell\right|
\le R|v_2|+3M(|v_3|+|v_4|)+E|v_5|+L|v_8|.
```

For intrinsic emission, the local frequencies are zero, one and two. The derivative at the chart origin is b+2d for the two sine amplitudes. The bound uses $`|b|,|d|\le M`$ uniformly in observed rank. Even a dipole of the form $`\ell\sin t`$ has slope ℓ at zero if that amplitude bound is removed. A radial field $`\sin(\ell\chi)`$ gives the same failure without radial control. Under the stated bounds the residual divided by ℓ tends to zero. The four screen contributions may cancel. The theorem classifies where linear growth can occur without predicting its amplitude.

**V4-105 · Source distances.** Each linear secondary reuses the two transverse position coordinates with its own source distance *s*. For $`0<r\le s\le S`$, [T14](CMBLean/LineOfSight.lean) gives the efficiency $W(r;s)=(s-r)/s$ and permits the order of integration to be exchanged when the weighted density is integrable on this triangle. The exchange preserves the source label. It does not replace *s* by the recombination distance *S*.

To separate the weight from the range of integration, take a unit response and the normalised source density $w(s)=2s/S^2$ on $`(0,S]`$. The following integrals use the positive geometric weight before the common deflection sign.

| Prescription | Weight integrated over lens distance | Average over sources |
|---|---|---|
| Each source at its own distance | $`\int_0^s W(r;s)\,dr=s/2`$ | S/3 |
| Recombination weight on the same foreground | $`\int_0^s W(r;S)\,dr=s-s^2/(2S)`$ | 5S/12 |
| Recombination weight and full path | $`\int_0^S W(r;S)\,dr=S/2`$ | S/2 |

The second choice increases the average by 25% in this example. The third also admits lenses behind nearer sources and increases the average by 50% relative to the first. Signed responses need not follow that ordering. For one lens at *r* = 1 and two sources at 2 and 4 with responses 1 and −3/4, the separate weights give −1/16 and the common weight gives 3/16. These are weighted amplitudes. Inferring a change in angular power would require source and lens statistics, including their correlations.

Coverage of V4-105 is partial. The Lean exports establish the individual efficiency and the integral exchange. The comparison of the three prescriptions above is independent arithmetic. The separate treatment of emission and collisions leaves their physical amplitudes open. This review does not establish the combined covariance of the integrated redshift terms.

**Checks.** The [rational controls](scripts/test-distributed.py) cover 216 mixed coefficients, 20 cases in which a uniform bound is removed, 75 triangular integrals evaluated in both orders and four two-plane comparisons. The [12 additional links](evidence/programme-ii/v1.1.6-links.csv) bring the total to 431. Of 91 observations, 50 have proofs within scope, 31 have partial evidence and ten are inputs. These observations reuse existing declarations. The 205 named declarations reach 361 exports through the [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv).

**Verified v2.0.8 build.** [Run 49985452384](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49985452384) at [fa571c3cb6abdaa749e40bf0067a9a096932f2bf](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/fa571c3cb6abdaa749e40bf0067a9a096932f2bf) restored all 556 files from `CMBLean-v2.0.8.zip` (SHA-256 `8a90ebd11bb073599a2b1fc9390f5473a920cc749f6e47fc305fa7bd4296d252`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references, the earlier tests and the distributed emission checks passed. In a disposable copy the checker rejected removal of V4-105 and its links. The finite tests detected ten deliberate errors in the map coefficients, source weights and powers in the integrals. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49985452384/artifacts/17083624812) has SHA-256 `ad45d6808bfe9cc961e33effa704f86afd9236ea3b2b7b2c56beec648c252695`.

## Bulk and endpoint terms

**v2.0.7**

**V4-100 · Eq. (68).** Let $`s=\chi_{\ast}>0`$, with the receiver at *r* = 0. In [T14](CMBLean/LineOfSight.lean) the accumulated deflection is $`\Delta e(r)=-\int_0^r F(t)\,dt`$, where $`F=aK_\perp`$. The angular derivative G(r) is a covector on the common screen. For continuous *F* and continuously differentiable *G*, differentiating their pairing $`G(r)[\Delta e(r)]`$ gives

```math
\int_0^s G(r)[F(r)]\,dr
=-G(s)[\Delta e(s)]+\int_0^s G'(r)[\Delta e(r)]\,dr .
```

The receiver term vanishes because $`\Delta e(0)=0`$. For the primary emitter write $G(r)=B-(s-r)X$, where *B* acts on the direction at fixed position and *X* is the transverse spatial derivative at emission. Then G(s) = B and G′ = X. For one component with *F* = 2, *s* = 3 and B = X = 1, the endpoint is +6 and the bulk is −9. Their sum agrees with the direct integral of 2(r−2). The sign of the endpoint in the identity is negative even though the endpoint value in this example is positive.

The bound on the endpoint requires further information. With the local baryon-frame restriction to frequencies zero through two and odd amplitudes bounded by *M*, [T20](CMBLean/SkyObservation.lean) bounds the directional derivative by 3M. Uniform control as the observed rank varies requires a common bound.

**V4-101 · Eq. (69).** Each force contribution at *r* enters the accumulated deflection over the remaining interval $`[r,s]`$. For a force continuous on the segment, T14 proves

```math
\int_0^s\Delta e(x)\,dx=-\int_0^s(s-r)F(r)\,dr .
```

Lean obtains the identity by differentiating $`(s-r)\Delta e(r)`$ and using the endpoint values. The triangular integral gives the same weight. Taking $`F=\nabla_\perp\Phi_A`$ gives Eq. (69). Division by the distance of this source introduces the angular efficiency (s−r)/s. For F(r) = 2r − s one finds $`\Delta e(r)=r(s-r)`$. The ray has zero final rotation and displacement s³/6. This identity alone supplies neither a spectral cancellation nor a common efficiency for several source planes.

**V4-102 · Eq. (70).** At either endpoint let $`c=\exp(\Phi_C)`$. The upper basis and lower coefficients have reciprocal factors $`c^{-\ell}`$ and $`c^\ell`$. Raising all coefficient indices contributes $`c^{-2\ell}`$. The derivative of the raised coefficient cancels the temporal and longitudinal connection actions under the [T12 hypotheses](CMBLean/ConformalNormalisation.lean) described in the [connection review](AUDIT.md#spatial-connection-and-bending). The finite weight of the screen derivative is $c^{-1}$. When the gradient and potential vary together, $`\epsilon\exp(-\epsilon\Phi_C)`$ has derivative one at zero. The first-order screen action therefore survives. The two local endpoint scales can differ.

**V4-103 · Physical receiver.** For a future null momentum and a prescribed receiver with $`E_R=-g(p_R,u_R)>0`$, the unit spatial direction is $`e_R=p_R/E_R-u_R`$. [T10](CMBLean/FixedEndpoint.lean) proves that each intermediate observer reconstructs the same momentum. Given two solutions on the same selected characteristic with common emission data and scalar source, the terminal photon label and scalar arrival value agree. The receiver brightness, temperature and well-defined multipole integrals then agree in the common frame. Existence of the solutions and a common branch at a caustic are inputs.

The redshift integral cited in the manuscript concerns energy. In signature (−, +, +, +), the two momenta $`(5,3,\pm4,0)`$ both have energy 5 at rest and energy 4 for $u=(5/4,3/4,0,0)$. Each observer distinguishes their directions. Changing the physical receiver invokes the [boost](CMBLean/PhotonBoost.lean). The [moving-screen rate](CMBLean/MovingScreen.lean) is a local first variation and does not establish an all-orders statement about multipole mixing.

**Checks.** The [rational tests](scripts/test-endpoints.py) cover 84 endpoint and bulk pairings, 54 rank and scale combinations, 36 fixed receiver comparisons and the equal-energy controls. The [41 additional links](evidence/programme-ii/v1.1.6-links.csv) bring the total to 419. Of 89 observations, 49 have proofs within scope, 30 have partial evidence and ten are inputs. The 205 named declarations reach 361 exports through the [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv).

**Verified v2.0.7 build.** [Run 49982574020](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49982574020) at [9a797f20a5dc07559d793e5f1c2a0dcb65d79fb9](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/9a797f20a5dc07559d793e5f1c2a0dcb65d79fb9) restored all 555 files from `CMBLean-v2.0.7.zip` (SHA-256 `5f4016651e612a7c352f59b7d422ec71d67ec2c4dfeb623a543274a9b36b13f1`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references, the earlier tests and the bulk and endpoint checks passed. In a disposable copy the checker rejected removal of V4-103 and its links. The finite tests detected ten deliberate errors in the signs, weights, conformal factors and photon labels. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49982574020/artifacts/17083428368) has SHA-256 `510806765500e26981a41783f97b99bb35d760fe7e94e52c512886f2d1547a65`.

## Curvature potential and equal bending

**v2.0.6**

**V4-095–096 · Eqs. (63)–(64).** Write *H* for the scalar PSTF Hessian and *R* for the PSTF intrinsic Ricci tensor. The first-order conformal relation $`R=-H\Phi_C`$ is an input to [T13](CMBLean/CurvaturePotential.lean). As a check, differentiating the three terms of Eq. (58) in a flat background gives $`-\partial_i\partial_j\Phi_C-\delta_{ij}\Delta\Phi_C`$ after the Ricci contraction. The isotropic term drops out on projection.

The two scalar relations in Eq. (64) supply $`H\Phi_A=E-\pi/2`$ and $`H\Phi_H=-E-\pi/2`$ at the order retained. T13 uses the second relation. The acceleration-gradient identification used along a ray requires its own justification. Adding the two relations gives $`H(\Phi_A+\Phi_H)=-\pi`$.

**V4-097 · Eqs. (65)–(66).** Given the irrotational Gauss and shear propagation equations, substitute for the shear rate in Eq. (65). The acceleration gradient and the PSTF acceleration square cancel separately. The two expansion terms give $`(-1+2/3)\Theta\sigma`$. The shear square enters with a plus sign.

```math
R=E+\tfrac12\pi-\tfrac13\Theta\sigma+\mathrm{PSTF}(\sigma\sigma^{\mathsf T}).
```

This reduction is exact under the two input equations. For example, at zero expansion the shear $`\mathrm{diag}(1,-1,0)`$ still contributes $`\mathrm{diag}(1,1,-2)/3`$. At zero shear both corrections vanish and $`R=E+\pi/2`$ for arbitrary anisotropic stress.

**V4-098 · Eq. (67).** Combining the shear-free result with the scalar inputs gives $`H(\Phi_C-\Phi_H)=0`$. To conclude $`\Phi_C=\Phi_H`$, the two potentials must lie in a common domain on which *H* is injective. For either real quadrature of a flat Fourier mode, the symbol is $`-(q_iq_j-\delta_{ij}|q|^2/3)`$. Its squared norm is $`2|q|^4/3`$, positive for q ≠ 0. T13 proves injectivity for these modes.

On a flat patch $`a+v\cdot x+k|x|^2`$ has ordinary Hessian 2kI and trace 6k, although its PSTF Hessian vanishes. Equation (67) alone cannot fix this freedom. In particular the trace-free relation leaves isotropic convergence undetermined. The flat-profile results exhibit kernel elements without imposing boundary conditions.

**V4-099 · Signed contributions.** In the orientation of Eqs. (52) and (62), identifying $`\Phi_C`$ with $`\Phi_H`$ gives the angular deflection

```math
\Delta e_\perp=-\int_0^{\chi_*}\nabla_\perp(\Phi_A-\Phi_H)\,d\chi.
```

The two contributions agree when the screen gradients are opposite along the ray. At vanishing anisotropic stress, Eq. (64) implies $`H(\Phi_A+\Phi_H)=0`$. For a nonzero flat mode this gives $`\Phi_H=-\Phi_A`$. On a general patch the kernel still needs attention. For example, an affine addition can change a transverse gradient while leaving the Hessian unchanged.

The general statement has partial coverage. [T14](CMBLean/LineOfSight.lean) gives the Born screen force and the ray convention. Its source displacement integrates the change of direction once more and carries a remaining-distance weight. [T15](CMBLean/PointMass.lean) takes the opposite curvature gradient as a hypothesis on the straight ray. For *b* > 0 the single force integral is 2GM/b, the signed total is −4GM/b and the magnitude is 4GM/b when GM ≥ 0. The curvature contribution originates in the perturbed free-streaming term reviewed [under spatial connection and bending](AUDIT.md#spatial-connection-and-bending).

**Checks.** The [rational tests](scripts/test-curvature.py) cover 72 Gauss reductions, 12 kernel profiles, 124 nonzero wavevectors with two stress cases each, the zero mode and nine point-mass cases. For amplitudes $`(\Phi_A,\Phi_H)=(3,-3)`$ and (3,1), both recover $`\Phi_C=\Phi_H`$. Only the first doubles the acceleration contribution. The [27 additional links](evidence/programme-ii/v1.1.6-links.csv) bring the total to 378. Of 85 observations, 45 have proofs within scope, 30 have partial evidence and ten are inputs. The 201 named declarations reach 360 exports through the [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv).

**Verified v2.0.6 build.** [Run 49917457352](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49917457352) at [0eb49ce7961fcf7cd0c22aa8da7428b70693eb6b](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/0eb49ce7961fcf7cd0c22aa8da7428b70693eb6b) restored all 554 files from `CMBLean-v2.0.6.zip` (SHA-256 `d9ec7c8e875bdf5fea3711b95e41c3ed4ce94674f3587edd84cb755d4ff87e21`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references, the earlier tests and the curvature checks passed. In disposable copies the checker rejected removal of V4-099 and its links and rejected reclassifying either supplied scalar relation as proved. The finite tests detected eight deliberate calculation errors. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49917457352/artifacts/17053379282) has SHA-256 `b8d7f3b0e894587b9e23e2a048a1f7035f470553b4bd6a3494ef49002e2feeaa`.

## Spatial connection and bending

**v2.0.5**

**V4-091–092 · Eqs. (57)–(59).** In [T11](CMBLean/ConformalConnection.lean) the two spatial derivatives use a common component derivative in a local triad. Subtraction therefore leaves one positive connection difference on each upper index. The metric transpose acts on the corresponding test slot. For $`g=D\Phi_C`$, torsion symmetry and first-order conformal metric compatibility give

```math
C(e,y)=e(g\cdot y)+(g\cdot e)y-g(e\cdot y).
```

For unit *e* this gives $`C(e)^{\ast}e=g`$. Symmetry makes the contracted slot contributions equal. The estimate of order $`\ell\epsilon^2`$ also uses first-order geometry and first-order anisotropy. The connection term enters through free streaming.

**V4-093 · Eqs. (60)–(61).** The middle term in C(e,y) cancels the part of the last term proportional to the original angular polynomial. The trace correction from the last term remains. For $`\ell\ge 2`$ the two remaining contractions carry weights $`\ell^2/(2\ell-1)`$ and $`\ell(\ell-1)/(2\ell-1)`$. Applying Euler's identity to the derivative of degree ℓ − 1 gives fractions $`\ell/(2\ell-1)`$ and $`(\ell-1)/(2\ell-1)`$ of the same ambient derivative. At rank two these fractions are 2/3 and 1/3. The dipole has only the first contribution. The scalar derivative vanishes.

The sum has unit coefficient. Writing $`P_\ell`$ for the homogeneous rank mode and $`g_\perp=g-e(e\cdot g)`$, its decomposition is

```math
g\cdot\partial_e P_\ell
=g_\perp\cdot\partial_e P_\ell+\ell(g\cdot e)P_\ell.
```

**Cross-check with Eq. (70).** The second term survives the cancellation in Eq. (60). In [T12](CMBLean/ConformalNormalisation.lean) the upper angular basis scales by $`\exp(-\ell\Phi_C)`$ and the lower coefficient by $`\exp(+\ell\Phi_C)`$. Raising all indices introduces $`\exp(-2\ell\Phi_C)`$. Differentiating the resulting raised coefficient and returning to the reference triad contributes $`-\ell(\tau+e\cdot g)P_\ell`$, where τ is the temporal rate of the potential. The symmetric metric-compatible temporal action supplies $`+\ell\tau P_\ell`$. The longitudinal spatial term supplies the balance. The derivative of the reference mode and the screen derivative remain. The screen result at first order scales the potential and gradient together with the reference mode held fixed.

**V4-094 · Eq. (62).** Moving the curvature term from free streaming to the source gives $`-g_{C\perp}`$ in the force. With the orientation of Eq. (52), [T14](CMBLean/LineOfSight.lean) defines the angular deflection by the negative integral of the force from zero. The curvature contribution is therefore

```math
\Delta e_{\perp,\mathrm{sections}}=+\int_0^{\chi_*}g_{C\perp}\,d\chi.
```

Coverage is partial. The first variation of the Born source gives the difference of the two screen gradients. The ray theorems give the zero initial value and the negative rate for continuous force. Applying them together requires identifying that force along the same oriented Born ray. This argument leaves $`\Phi_C`$ independent of $`\Phi_H`$ and imposes no equality of the two contributions.

**Checks.** The [finite tests](scripts/test-connection.py) differentiate the solid harmonic recurrence with respect to a complex null vector. The real and imaginary parts provide trace-free test modes. The three slot variations are evaluated separately before summation. A centred difference checks the raised coefficient with a varying reference amplitude. The 243 cases cover ranks zero through eight. Nine ray tests integrate an affine gradient, including a purely longitudinal control. The [32 additional links](evidence/programme-ii/v1.1.6-links.csv) bring the total to 351. Of 80 observations, 43 have proofs within scope, 29 have partial evidence and eight are inputs. The 192 named declarations reach 351 exports through the [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv).

**Verified v2.0.5 build.** [Run 49912279926](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49912279926) at [ed5edfd97bd1c9d0a8b3791f64f63a2a1e69e695](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/ed5edfd97bd1c9d0a8b3791f64f63a2a1e69e695) restored all 553 files from `CMBLean-v2.0.5.zip` (SHA-256 `311feedb53140ec4c0b8a0480e2194133f9fc9b4f8bf673f2b5ce2cb2e09c620`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled references, the earlier tests and the connection, normalisation and ray checks passed. Removing V4-094 and its links from a disposable copy caused the ledger check to fail as intended. The finite tests detected eight deliberate errors in the signs, metric scaling and trace correction. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49912279926/artifacts/17053043567) has SHA-256 `43bcae2a0ed7e2a3d22e53e1e539d4ef4d7277ceaa7ff67a6511600241febfce`.

## Newtonian pair and source distance

**v2.0.4**

The [evidence](evidence/programme-ii/v1.1.6-evidence.csv) for V4-086–090 concerns manuscript v1.1.6, lines 1508–1604. Eqs. (53)–(56) have proofs for the scopes below. The two comparisons in Fig. 2 have partial formal coverage.

**V4-086 · Eq. (53).** The Newtonian scalar assumptions give a direction-independent vector *A*. In the [single-mode tests](CMBLean/AccelerationHierarchy.lean) take the multiplication and screened derivative weights (a, d) = (0, 1) for the angular source. T03 reduces the longitudinal product. Its subtraction supplies the full lower coefficient $`-(\ell-1)`$. The upper coefficient combines the direct term and the subtraction,

```math
(\ell+1)-\frac{(\ell+1)^2}{2\ell+3}
=\frac{(\ell+1)(\ell+2)}{2\ell+3}.
```

[T09](CMBLean/MultipoleRelabelling.lean) sums these tests over the available modes of a finite PSTF sky against an arbitrary target of rank ℓ ≥ 2. At rank four the tensor weights are −3 and 30/11. Ordinary Legendre projection gives −12/7 and 30/11 before conversion to the PSTF basis and removal of the aligned upper contraction. The dipole has a separate test. These coefficients describe the angular part alone.

**V4-087–088 · Eqs. (54)–(55).** Write *s* for the primary source distance and *r* for the lens distance. At fixed *x*, differentiation of the arguments (x − (s − r)e, e) along a sky curve with tangent *v* gives (−(s − r)v, v). The [emission chain rule](CMBLean/LineOfSight.lean) therefore gives $-(s-r)X(v)+B(v)$ for the position and intrinsic direction differentials X,B. At r = s the intrinsic derivative survives.

With $`F=aK_\perp`$ continuous, define the signed rotation $`\Delta e(x)=-\int_0^x F(r)\,dr`$. The primary integral is

```math
X\left(-\int_0^s(s-r)F(r)\,dr\right)-B(\Delta e(s)).
```

The minus sign before *B* compensates for the sign in the rotation. For *s* = 1 and F(r) = 1+r the rotation is −3/2 and the displacement is −2/3. The primary identity assumes fixed differentials. A bound on the intrinsic response requires the emission hypothesis discussed under T20. Linear secondary sources have their own paths.

**V4-089 · Eq. (56).** The compiled proof of `scalar_born_displacement` uses `curvature_potential_on_domain` and `source_displacement`. The former identifies $`\Phi_C=\Phi_H`$ under the supplied curvature relations and injectivity restriction. With $`aK_\perp=\nabla_\perp\Phi_A`$ and the combined force continuous on $`[0,s]`$, the displacement is the negative integral of $`(s-r)\nabla_\perp(\Phi_A-\Phi_H)`$. Division by *s* > 0 gives $W(r;s)=1-r/s$ on the foreground. The potential kernel has an additional factor 1/r for *r* > 0. Exchanging two integrals under the T14 integrability hypothesis retains the individual source distance in the integrand.

**V4-090 · Fig. 2.** Let $`0<s<b=\chi_{\ast}`$. Compare the kernels on the same foreground interval. For $`0\le r<s`$ the pointwise ratio is

```math
\frac{W(r;b)}{W(r;s)}=\frac{s(b-r)}{b(s-r)}.
```

At r = s the denominator vanishes. The near source receives no contribution from s < r < b. For the inset the two areas on $`[0,s]`$ are s/2 and s(1 − s/(2b)). Their ratio, inserted over own, is 2−s/b. It equals the pointwise ratio at r = s/2 because each kernel is affine on this interval. The inset compares the areas, without integrating their quotient.

| Source fraction s/b | Area ratio | Ratio with both integrands weighted by *r* |
|---|---|---|
| 1/5 | 9/5 | 13/5 |
| 1/2 | 3/2 | 2 |
| 4/5 | 6/5 | 7/5 |

The last column follows from integrating rW on the same interval, giving 3−2s/b. Even this simple change of radial weighting changes the excess. Fig. 2 alone determines neither a fractional change in angular power nor the sign of an observable correction. T14 supplies the individual kernel. The ratio identities still require separate formal evidence.

**Checks.** The [finite checks](scripts/test-efficiency.py) use exact rational arithmetic for 121 angular projections, 36 emission integrals and 60 pointwise comparisons, including the equal-distance control. The [24 additional links](evidence/programme-ii/v1.1.6-links.csv) bring the total to 319. Of 76 observations, 40 have proofs within scope, 28 have partial evidence and eight are inputs. The 166 named declarations reach 327 exports through the [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv).

**Verified v2.0.4 build.** [Run 49908123334](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49908123334) at [25457109a6e1b6fc6b422c17f3f6a347171232d4](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/25457109a6e1b6fc6b422c17f3f6a347171232d4) restored all 552 files from `CMBLean-v2.0.4.zip` (SHA-256 `98b9cff62a03e126cae7f785e829ff0dc1f836d90a0c5db4c42730cb6a46690a`). The independently assembled ZIP matched this digest. All 563 printed types and transitive axiom sets agree with Programme I. The compiled dependency table, the previous tests and all three sets of source-distance checks passed. In a disposable copy, removing V4-090 and its links caused the ledger check to fail as intended. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49908123334/artifacts/17051461955) has SHA-256 `5c1cb62f881874e2329308f11d0bbbeca8665217fff32b9d4c9dc009e2b29b98`.

## Tab. II and changes of frame

**v2.0.3**

The [nine observations](evidence/programme-ii/v1.1.6-evidence.csv) V4-077–085 cover manuscript v1.1.6, lines 1291–1507. Read Tab. II alongside Sec. V H and Tab. IV in App. G. The latter counts the arguments of the map. Several effects can act on the same argument. A further source has its own displacement and distance weight.

**V4-077–080 · Which derivatives can carry the rank?** In T00, $`E'=-E^2 Z`$ with $`Z=\Theta/3+A\cdot e+\sigma(e,e)`$. The energy integral gives −4ZΠ. T04 bounds the redshift coefficients. Neither calculation fixes the amplitude of a moving lens. There the transverse derivative acts on the potential, whereas a displacement samples the gradient of the anisotropy. The local collision term is supplied. Its density modulation needs a scattering model.

For fixed signed shifts *v* and first-order field $`F_n`$, [T20](CMBLean/SkyObservation.lean) isolates $`DF_n(x)v`$ after subtracting intrinsic second-order emission and the collision source. The nine coordinates in Lean start at zero.

| Coordinates | Physical argument | Rank dependence at fixed shift |
|---|---|---|
| 0, 1 | Transverse emission position | Can sample a high-rank gradient |
| 2 | Radial position | Uniform derivative bound *R* assumed |
| 3, 4 | Intrinsic baryon-frame direction | With local frequencies 0, 1, 2 and odd amplitudes bounded by *M*, each derivative is at most 3M in magnitude |
| 5 | Fractional energy | Bound $`E_b`$ assumed for the first-order response. The background $`B(x_5)`$ contributes $`B'(x_5)w_5`$ for shift *w* |
| 6, 7 | Transverse receiver velocity | Can differentiate the observed sky |
| 8 | Longitudinal receiver velocity | Uniform modulation bound *L* assumed |

Let $`S_n`$ be the sum over 0, 1, 6 and 7. The other five terms obey

```math
|DF_n(x)v-S_n|\le |v_2|R+3M(|v_3|+|v_4|)+|v_5|E_b+|v_8|L .
```

The residual divided by *n* tends to zero. The two screen pairs can cancel. For example, a radial field $`\sin(n x_2)`$ or an intrinsic field $`\sin(n x_3)`$ has derivative *n* at zero if the corresponding hypothesis is dropped. Tight coupling restricts the local emission pattern even when the observed rank is large. A homogeneous background with explicit time dependence requires a separate variation. The [general shear result](CMBLean/SkyShear.lean) uses the T03 identities without a scalar alignment. It supplies neither a tensor amplitude nor a curl calculation. The scalar curl argument additionally uses the symmetry of a smooth potential's Hessian.

**V4-081 and V4-083 · Fig. 1 and Eq. (52).** For the Newtonian scalar specialisation take $`aK_\perp=\nabla_\perp\Phi_A`$. Propagation from emission to reception has $`\chi:s\to0`$ and $`dt=-a\,d\chi`$. Integrating $`-K_\perp\,dt`$ thus gives $`-\int_0^s\nabla_\perp\Phi_A\,d\chi`$. T00 supplies the projected local rate. [T14](CMBLean/LineOfSight.lean) fixes the zero and derivative of the signed integral for a continuous force. Identifying the screen along the ray and supplying the time and distance convention are required. A constant force *F* gives rotation −sF and displacement −s² F/2.

For *b* > 0 and $`\Phi_H=-\Phi_A`$, [T15](CMBLean/PointMass.lean) gives the signed sum −4GM/b. For GM > 0 the normalised cumulative profile of either half is $`(1+z/\sqrt{b^2+z^2})/2`$. Thus half accrues before closest approach and $`1/\sqrt{2}`$ within $`|z|<b`$. These fractions follow from the primitive used in the proof. The public integral theorems give the whole-line totals.

**V4-082 · A full sky and an ensemble.** [T09](CMBLean/MultipoleRelabelling.lean) projects the angular variation of a finite PSTF sky onto the adjacent ranks. Consider just this angular term, with generator $`(1-\mu^2)\partial_\mu`$ along the boost axis. In ordinary Legendre normalisation,

```math
(1-\mu^2)P_3'(\mu)=\frac{12}{7}(P_2(\mu)-P_4(\mu)).
```

For $`P_2\pm P_3`$ the fractional first variations of the sample quadrupole power are ±24/7 per unit tilt. Averaging the two skies with equal weight gives zero. For a fixed boost, vanishing adjacent-rank cross moments suffice for the first-order ensemble cancellation wherever the moment expansion is valid. The selection rule alone gives no such cancellation for each realisation. Doppler modulation and the reference temperature enter separately.

**V4-084–085 · Physical receivers and intermediate threadings.** T06 reconstructs the same null momentum in either frame. T07 gives the fourth power of the Doppler factor for brightness. With $`d=v\cdot e`$ and ρ the derivative of the reference-temperature ratio, T09 gives the corresponding-label variation $`-d-d\tau+\rho(1+\tau)`$. At the order of Eqs. (73)–(74) the retained shift −d contributes only to the dipole. Undoing the direction change adds $`v_\perp\cdot\partial_e\tau`$. A change of physical receiver can therefore affect a measured sky even when the intermediate threading has no effect.

In [T08](CMBLean/MovingScreen.lean) the original screen projection annihilates *u* and *e*. Differentiating the observer projector on the FLRW ray contributes −EH Pv before division by −E. This gives the positive expansion term in $`P(\nabla_u v+\nabla_e v+Hv)`$. The independent kinematic route assumes the acceleration, shear and rotation variations. The compiled path for the moving screen uses the differentiated projector. Differentiating only the direction label omits the projector term.

[T10](CMBLean/FixedEndpoint.lean) takes two solutions on a common selected ray with the same physical endpoints, emission and scalar source. The arrival equality follows by integrating each supplied law. The [receiver hierarchy](CMBLean/ReceiverHierarchy.lean) uses the local brightness equation in a receiver chart and a finite sky expansion. To infer equivalence of the transport operators one must still transform the streaming and energy derivatives, the screen and the parameter along the flow. Two traces 2+3t and 2 + 3t + t(t − 4) coincide at both ends of $`[0,4]`$ but have different derivatives. They illustrate why the common law matters and do not satisfy T10 with the same source.

**Checks.** The [observation tests](scripts/test-observation.py) examine 2,048 signed variations, violation of the radial and emission bounds, neighbouring Legendre modes, the point-mass profile, the sign of Eq. (52), photon reconstruction and the moving projector. The [links](evidence/programme-ii/v1.1.6-links.csv) add 81 relations to the 214 in the hierarchy review. Across 71 observations, 36 have proofs within their stated scope, 27 have partial evidence and eight record inputs. The 159 named exports reach 322 of 563 through the [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv). These counts measure evidence coverage. Programme I retains its released scope.

**Verified v2.0.3 build.** [Run 49865618316](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49865618316) at [5638486885a46049dd42b4f38ca0adf8e3cf28cf](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/5638486885a46049dd42b4f38ca0adf8e3cf28cf) restored 551 files from `CMBLean-v2.0.3.zip` (SHA-256 `73bae75c8970e534156c7ec5fd03a63adfd52deda76d6b2fcff5451a891b8da3`). The independently assembled archive from the same Git tree gave the same digest. All 563 theorem types and transitive axiom sets agree with the released baseline. The compiled reference digest matches v2.0.2. The ledger, projection and observation checks passed in the restored tree. Removing V4-082 and its links in a disposable copy caused the ledger check to fail as intended. The [build evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49865618316/artifacts/17033316418) has SHA-256 `5cf49d81ecf97936c98f8b4595f691273a05f15b04e8d1019e9425308b981497`.

## Hierarchy evidence for v1.1.6

The v2.0.2 [evidence ledger](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/c5866c65be7b059d976810dd1d432bb8cf8e9f07/evidence/programme-ii/v1.1.6-evidence.csv) covers V4-013, V4-019–020, V4-027–076 and V4-115–123. Read each key beside the [source reading](evidence/programme-ii/v1.1.6-claims.csv). The 62 judgements concern the narrow statements in the scope column. Of these, 33 have a proved result within that scope, 21 have partial evidence and eight record inputs. A historical attribution, an extra implication in the prose or a physical interpretation may remain open even where the mathematical result is proved. No Programme I status has changed.

The [214 links](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/c5866c65be7b059d976810dd1d432bb8cf8e9f07/evidence/programme-ii/v1.1.6-links.csv) identify 109 distinct exports. Each link assigns a role in this comparison. A result proves the indicated part, support supplies an ingredient, an input identifies a premise or convention, a boundary treats exceptional ranks or limits and a pilot checks restricted algebra. A link to a group records its use here. It need not coincide with the original export’s equation label. In particular, the original theorem map has no direct `eq:eO-Pi` or `eq:vO` entry. These two labels require the comparisons below. Join on the qualified declaration for the [printed type](evidence/sky-observation/exported-types.json), [transitive axioms](evidence/sky-observation/axioms.json) and [original mapping](theorem-map.csv). V4-074–076 have no declaration link because the matter assumptions and growth substitution are outside the groups reviewed. No v1.2.5 key has been assigned at this stage.

### From the ray to the sky

**T00, Eqs. (1) and (17)–(20).** The [threading split](CMBLean/PhotonEnergyRate.lean) is a premise on arbitrary slots. The skew part drops out of the null diagonal. The [rest map](CMBLean/PhotonDirectionRate.lean) identifies the lower-index shear and oriented volume form and kills the observer. For an affine ray the energy rate is −E² Z and the projected direction rate is −E P K, where $`Z=\Theta/3+A\cdot e+\sigma(e,e)`$. The expansion drops out of the latter. The local statement requires no endpoint selection.

[Brightness transport](CMBLean/BrightnessLiouville.lean) uses a ray at each positive energy through the same event and direction. Write *B* for the differential of the third moment, h,v for the supplied chart lifts and C(E) for the affine collision derivative. After applying the chain rule and multiplying by E², the integrated identity is

```math
B(hu+he-vPK)
=Z\int_0^\infty E^4\partial_E f\,dE
 +\int_0^\infty E^2 C(E)\,dE .
```

The [finite interval identity](CMBLean/BolometricEnergy.lean) retains $`[E^4f]_a^b`$. The two endpoint limits, integrable moments, differentiability, measurability and local Lipschitz domination in `BrightnessDomination` give −4ZΠ and allow differentiation of the brightness. Transposing the angular term gives +B(vPK). The affine source has already been weighted by E² here. The theorem supplies neither the Thomson model nor its truncation.

**T01–T03, Eqs. (23)–(35).** On the unit sphere a PSTF test annihilates the trace corrections. The symmetric diagonal derivative supplies the input rank *n*. The [finite sum](CMBLean/FiniteAngularSky.lean) permits a constant and a differentiable extension agreeing on the sphere. The [infinite sum](CMBLean/InfiniteAngularSky.lean) requires summability at the centre of the chart ball, locally uniform convergence of the derivative partial sums there and a chart velocity mapping to PK. Summability of the radial correction at the evaluation point permits the two sums in (26) to be separated. To project an infinite series one must still justify exchange with the sphere integral, for example by convergence in L² of the tested sky.

For (31), [the first split](CMBLean/ShearLongitudinal.lean) retains the direction-dependent raised term and gives the two contraction factors. Subtracting its mixed weight from the final one gives $`2n/(2n+3)-n/(2n+1)=n(2n-1)/[(2n+3)(2n+1)]`$. This recovers the numerical content of (34)–(35) without verifying the stated pairing count. For (32), [one trace subtraction](CMBLean/SingleTrace.lean) requires a PSTF trace. At ranks two and three this holds automatically. For (33), [the product projector](CMBLean/AngularTensor.lean) gives the correction for a symmetric representative of a linear polynomial times a harmonic polynomial. A literal proof of the intermediate trace formula would identify that representative for $`O_n`$ and evaluate its trace before subtraction.

**T04–T05, Tab. I and Eqs. (16), (21)–(22).** In the oriented three-dimensional rest space take PSTF shear, PSTF inputs and one PSTF test *U* at the target rank. The [normalised test](CMBLean/SkyModeTest.lean) integrates against the diagonal of *U* and divides by $`\Delta_\ell`$. For multiplication weight *a* and screened derivative weight *d*, the three left columns use (4,0), (0,−1) and (4,−1). Each multiplier below multiplies the specified tensor pairing. The minimum rank refers to the individual test. The [joint table](CMBLean/HierarchyTable.lean) uses ℓ = m+4.

| Channel | Input *n* | Minimum ℓ | Multiplier | Left slope |
|---|---:|---:|---|---:|
| [Acceleration, raised](CMBLean/AccelerationHierarchy.lean) | ℓ − 1 | 2 | $`a-d(\ell-1)`$ | 1 |
| Acceleration, contracted | ℓ + 1 | 0 | $`(a+d(\ell+2))(\ell+1)/(2\ell+3)`$ | −1/2 |
| [Shear, raised](CMBLean/ShearHierarchy.lean) | ℓ − 2 | 4 | $`a-d(\ell-2)`$ | 1 |
| Shear, double contraction | ℓ + 2 | 0 | $`(a+d(\ell+3))(\ell+1)(\ell+2)/[(2\ell+3)(2\ell+5)]`$ | −1/4 |
| Shear, mixed | ℓ | 2 | $`(2a+3d)\ell/(2\ell+3)`$ | 0 |
| [Rotation](CMBLean/RotationHierarchy.lean) | ℓ | 2 | dℓ | −1 |

**The quadrupole.** In `shear_mixed_hierarchy_row`, *m* = 0 means ℓ = 2. The redshift, angular and total multipliers are 16/7, −6/7 and 10/7. This uses the separate mixed projection. It establishes neither the full quadrupole equation nor the historical claim about 2/7. At input rank zero the angular derivative vanishes, and the two longitudinal products have only their raised branches. At input rank one longitudinal shear gives ranks three and one with weights 1 and 2/5. Transverse shear and rotation retain only the dipole. The [low-rank reductions](evidence/angular-reductions/verification.json) should be used before any rank shift.

**Sign and order.** The raised shear test gives $`+(\ell+2)`$ on the left and $`-(\ell+2)`$ on the right. The source slope is −1. In table order the six source slopes are −1, 1/2, −1, 1/4, 0, 1. The redshift bounds are uniform in rank. Passing to temperature uses the positive first-order factor $`\pi/\rho_R`$ in (15). These are coefficient statements. A bound on the temperature remainder, projection of the spatial streaming terms and the collision calculation in (16) remain separate obligations. The aligned calculation below imposes further restrictions.

**Retained order, Eqs. (36)–(40).** At ℓ = 4 the raised shear factor 6 contains 4 from redshift and 2 from aberration. Both products are lost on linearising about FLRW. Only the rank-enhanced gravitational part can be identified with a single angular derivative. For the velocity terms in (16) the two acceleration tests at (a, d) = (1, 0) give 1 and $`(\ell+1)/(2\ell+3)`$. The deficit from the 1/2 used in (40) is $`1/(4\ell+6)`$, or 1/22 at rank four. This tests the angular multiplication alone.

The two barred gains in (38) are supplied. If $`n_e=\bar n_e(1+\delta_E)`$, the density correction multiplies the entire first-order scattering bracket. Its velocity part is the displayed Ostriker–Vishniac term. Using the full density in (38) and adding that part again would count it twice. A comparison must specify the density used, retain or explicitly discard the other modulation terms and separate the order of the brightness conversion from the scattering approximation.

### Aligned calculation and its limits

**T16, Eqs. (41)–(47) and (77)–(85).** All tensors here are built on one unit axis. The [recurrence](CMBLean/AlignedRecurrence.lean) for *m* ≥ 1 uses $m^2/(4m^2-1)$ and gives $`\Lambda_2=\mu^2-1/3`$ at *m* = 1. The [Newtonian](CMBLean/AlignedNewtonian.lean) and [CDM](CMBLean/AlignedCDM.lean) projections use target ranks at least two and four respectively. Their upper weights in (46) combine the transposed angular column alone with one or two direction contractions from (7). After division by rank the two weights tend to 1/4 and 1/16. The [change of normalisation](CMBLean/AlignedBeta.lean) to $`f_\ell=\beta_\ell\tau_\ell`$ gives 1/2 and 1/4. This calculation supplies no radial convolution or error bound for inserting a leading term into (47).

The [stencil identity](CMBLean/AlignedStencil.lean) retains the term hidden by the ellipsis in (82),

```math
\frac{c_+-c_-}{2}\big(f_{\ell+n}-2f_\ell+f_{\ell-n}\big).
```

The [residual](CMBLean/AlignedResidual.lean) compares the responses to a constant sequence. If $`R_N`$ and $`R_C`$ are the shifted coefficient differences and $`P_\ell`$ is the preserving coefficient, then $`\ell^2(R_N-R_C-P_\ell)\to-1/2`$. For $`f_j=(-1)^j`$ the two offsets instead give $`(-1)^\ell(-R_N-R_C-P_\ell)`$, with magnitude tending to two. At rank four the constant and alternating differences are −148/5005 and −10288/5005. An estimate on the multipoles therefore has to quantify their variation across both stencils. Equality of observed skies is a separate endpoint question.

**Physical inputs, Eqs. (48)–(51) and (86).** The energy-frame identification needs a matter limit. Given $`\sigma=-D'\Delta_0/a`$, the measure becomes $`-\Delta_0\,dD`$. For Einstein–de Sitter with $`0<a_{\ast}<1/2`$ and nonzero total weight, the fraction from *z* < 1 is $`1/[2(1-a_{\ast})]`$. At $`a_{\ast}=1/10`$ it is 5/9. One half is the limit as $`a_{\ast}\to0`$. This is a statement about the weight alone. In (86) the two positive weights divided by $`\sqrt{\ell}`$ approach one. Setting the damped source samples to 1 and 2 leaves a leading term of order $`\sqrt{\ell}`$. A cancellation claim requires a bound on their difference and on the weak-coupling approximation.

### Compiled proof paths

[Run 49849118025](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49849118025) at [c5866c65be7b059d976810dd1d432bb8cf8e9f07](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/c5866c65be7b059d976810dd1d432bb8cf8e9f07) reproduced the dependency table in the restored checkout. The 563 exported statements and transitive axiom sets agree with the Programme I baseline. The two integration tests passed all 127 projections. The [evidence archive](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49849118025/artifacts/17025200709) has SHA-256 `989546f710a4379a2a5e539585680fa751bb2a4b239c769eacab76c8fe011c04`. The compiled reference digest agrees with the earlier extraction below.

**Reader correction.** [Run 49846425102](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49846425102) at [f0a14fc52951133e600b48b2e397a5cb293ec34f](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/f0a14fc52951133e600b48b2e397a5cb293ec34f) passed the restored Lean build, comparison of all 563 types and axiom sets, and extraction. The subsequent Python uniqueness check failed. The [Lean output](scripts/Dependencies.lean) was recovered from the grouped log and verified against its SHA-256 `c5d9933e28e26e743b13e0279bc42b738649ae1d130fb782a9ca6ae9134f5926`. Its 1,837 rows name 1,836 constants. The generated helper `CMBLean.accelerationSkyTerm.eq_1` occurs in both AlignedNewtonian and MultipoleRelabelling with identical type and value reference sets. The [reader](scripts/check-references.py) retains both origins. A conflicting set, a repeated entry within one module or a second origin for an export fails the check.

**First reader failure at v2.0.2.** [Run 49843844324](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49843844324) at [d1e8edce](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/d1e8edce03415d81088e2ce0f7aefc603d015f2d) restored 544 files and passed the type and axiom comparison. The reader expected four fields and found two. Reading the nested product pairs exposed the distinct uniqueness issue recorded above. The [failed run evidence](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49843844324/artifacts/17023685642) has SHA-256 `c4ccfad84fbdbe3fcb71915165c7664d8523f2683dc318db2b1c662edaa8114a`.

The [dependency table](evidence/programme-ii/v1.1.6-dependencies.csv) has one row for each of the 563 exports. Each column starts at the indicated field of the compiled declaration. Follow both fields through project definitions and private or generated helpers, stopping each path at its first exported theorem. A blank means no export was reached along that route. The same export can occur in both columns. These are syntactic references, not a minimal list of logical premises. The 109 explicitly linked declarations reach 257 exports including themselves. Reachability does not establish physical applicability.

- The proof of `brightness_liouville` directly uses `brightness_ray_velocities`, `ray_brightness_derivative` and `bolometric_energy_Ioi`. The velocity proof uses the null split and both photon rates. The full chain reaches 16 exports including the starting theorem.
- The proof of `hierarchy_coefficient_table` uses both acceleration rows, `shear_top_mode_test`, the double and mixed shear rows and the rotation row. Its full chain reaches 157 exports including the starting theorem. The private expansions use `pstf_sky_screen_derivative`, the individual reductions and angular pairing. Rotation uses tangency and the vanishing double contraction. The normalised tests distinguish equal and unequal ranks.
- The table takes the weights 4 and −1 in its definition. Its compiled chain does not include `brightness_liouville`, the three brightness source splits, the joint T03 statement or either infinite-sky theorem. To apply the results together, identify the chart differential $`B\circ v`$ with the sky derivative on tangent directions, supply the PSTF shear condition and use the same orientation and angular expansion. The split identities hold for a general linear differential. The single-mode tests alone do not make these identifications. The separate sign proof and the table share `shear_top_mode_test`. The redshift bounds and signed limits are additional results.
- Both aligned normalisation proofs use `angular_norm_sq_succ` and their respective projected coefficients. Their chains pass through the common-axis recurrence. The aligned shear calculation also uses the screened shear identity. The residual estimate is a statement about the resulting scalar functions.

Run `python3 scripts/check-hierarchy.py` to check the ledgers and graph offline. With fresh [compiled output](scripts/Dependencies.lean), add `--compiled evidence/compiled-references.json` to regenerate the comparison in memory. The [sphere checks](scripts/test-hierarchy.py) integrate real and imaginary parts of powers of x+iy by exact spherical moments. The [aligned checks](scripts/test-aligned.py) integrate Rodrigues polynomials directly. Their 37 and 90 tests respectively are independent finite checks. They confer no new Lean certification.

## Programme I manuscript reading

**v2.0.1**

The [v1.1.6 source ledger](evidence/programme-ii/v1.1.6-claims.csv) records 164 local observations from the abstract through App. G. These keys identify individual assertions, definitions, qualifications and contextual passages. They do not expand C1–C8. Each entry separates the manuscript statement from the review qualification. The line numbers refer to the public TeX. Replacing its bibliography argument changes no line number.

The ledger covers all 101 numbered rows and 146 source labels, including the captions of three figures and four tables. A display may contain several numbered rows. Multiple observations may refer to the same source. The equations column identifies local displays, and the labels column gives source labels within the span. A blank field denotes a prose passage, an unlabelled row or a part of a display whose label is elsewhere. Use the line range and named anchor together. App. A entries C0.1–C6.7 are the paper’s convention keys, distinct from the Lean claim identifiers.

**Initial evidence comparisons.** The following checks use the Programme I [printed types](evidence/sky-observation/exported-types.json) and [transitive axioms](evidence/sky-observation/axioms.json). They identify the boundary of the existing proofs. The [later reconciliation](#reconciliation-of-exports-and-claim-links) completes the declaration and dependency review.

| Source observations | Existing result | Boundary to test in the comparison |
|---|---|---|
| V4-032–037 · (16)–(20) | [brightness_liouville](CMBLean/BrightnessLiouville.lean) derives the integrated redshift factor −4 and positive screened derivative under a microscopic transport law, regularity, domination and vanishing energy boundary terms. | The theorem integrates a supplied collision contribution. It does not derive the Thomson kernel. The statement that linearisation removes one operator in V4-061 needs the restriction to enhanced gravitational terms. |
| V4-051–060 · Tab. I and transposition | [hierarchy_coefficient_table](CMBLean/HierarchyTable.lean) tests the six projections at target rank *m* + 4. The redshift entries lie between zero and four. The signed limits are for the left-hand side. | At ℓ=4 the raised shear coefficient is +6 on the left. Its leading source coefficient divided by rank tends to −1. V4-058 at rank two needs independent evidence. |
| V4-068 and V4-076 · (40), (51) | Subtracting the upper coefficient in (16) from 1/2 gives 1/(4ℓ+6). In Einstein–de Sitter, integrating a uniform growth weight over *a* from 1/2 to 1 and dividing by the integral from $`a_{\ast}`$ to 1 gives $`1/[2(1-a_{\ast})]`$ for $`0<a_{\ast}<1/2`$. | These are arithmetic checks of the printed approximations. The finite-rank collision law and the growth model retain their own assumptions. |
| V4-089–090, V4-101, V4-105, V4-159 · source-distance bias | [source_angular_efficiency and distributed_source_swap](CMBLean/LineOfSight.lean) give the efficiency for positive source distance with a continuous force and an exchange of integrals under integrability on the triangle. Fig. 2 already gives both the pointwise ratio and the integrated foreground ratio 2−s/b. | The exchange retains the source-specific kernel. It gives no licence to remap the entire integrated sky at b. Check the potential difference, the contribution from behind the nearer source and an explicit example of noncommutation separately. |
| V4-022, V4-085, V4-109–114, V4-149–153 · exact covariance | [photon_brightness_boost](CMBLean/BrightnessBoost.lean) gives the fourth power at corresponding directions. [fixed_endpoint_arrival](CMBLean/FixedEndpoint.lean) compares two solutions on the same selected ray with common incoming data and scalar source. | The two solution laws are premises. Equivalence of the differential operators along a common null flow needs a chain-rule argument. Keep that exact statement separate from the tilt expansion, the choice of dipole in (75) and any rank truncation. |

**Compiled reference inspection at v2.0.1.** [Run 49716175375](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49716175375) at [6f45d6f8](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/6f45d6f8335a827395f422f75f99aabf7acc13df) restored 543 files and passed the type and axiom comparison. The source ZIP has SHA-256 `3b232d54361a0591cc66ddfc6c96c50959fc70913251aaa2bbdf9e7a7f1c0bd2`. The [evidence archive](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49716175375/artifacts/16962952364) has SHA-256 `c1fc1de3d14076fd8bd871676c9419d60756a29d91fd0a8ccfe0f20dda21e2ba`.

## Opening source checks

**v2.0.0**

The inheritance point is [Lean v1.8.0](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/f3e2595924d2f6bcb24427d739ea39a8bb7cc04f), [final build 49239314136](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49239314136). The Programme I closing review follows with its scientific content unchanged. Its earlier proof run and the published source distribution have distinct identities.

**Scope of this check.** The [pinned sources](SOURCE-RECOVERY.md#public-manuscript-intakes) agree with all three manifests. Restoring just the public v1.1.6 bibliography argument in memory gives the original manuscript digest. Both public ZIPs and their 17 members match the [recorded hashes](evidence/programme-ii/sources.json). The corrected [immutable manifest](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/IMMUTABLE-MANIFEST-SHA256.txt) includes the v1.2.5 archive, independent check script and two result files. This verifies file identity. The calculations and their relation to the claims require a separate review.

| Edition | Numbered rows | Source labels | Figures | Tables | Independent claim review |
|---|---:|---:|---:|---:|---|
| v4 · v1.1.6 | 101 | 146 | 3 | 4 | [Evidence comparison complete](#reconciliation-of-exports-and-claim-links) for 164 observations. |
| v5 · v1.2.5 | 116 | 164 | 3 | 4 | [Independent reading complete](#independent-reading-of-v125) for 229 observations. No Programme II certificate assigned. |

The [label index](evidence/programme-ii/labels.csv) contains 141 shared labels, five specific to v1.1.6 and 23 specific to v1.2.5. The [equation correspondence](evidence/programme-ii/equations.csv) pairs all 101 original numbered rows. Nine lacked labels. In source order v4 Eqs. (34), (35), (38), (40), (43), (44), (49), (86) and (89) correspond provisionally to v5 Eqs. (34), (35), (38), (40), (J3), (J4), (J9), (J12) and (77). The fifteen additional rows are H1–H5 and I1–I10. Source lines identify display openings and label locations separately. For the revised edition the numbers follow source order. These are locators, not evidence of a mathematical implication.

**Questions for the comparison.** v5 Eqs. (38) and (40) need a fresh collision and temperature-order check. App. G allows a time-dependent background. H5 concerns remapping before or after integration, whereas T14 exchanges two integrals. I1 concerns a differential operator, whereas T10 compares solutions on a selected ray. The move to App. J requires a check of the approximations around each formula. Follow the [independent reviews](CONTRACTS.md#independent-claim-reviews-and-comparison) before deciding which claims require a new proof.

**Opening build.** [Run 49248611974](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49248611974) passed all five build and inspection stages at `23451e56b874300e8474c6267891e23fe4956ea7`. The evidence archive (artifact 16731979643) has SHA-256 `96784c2bd67fcb171ff7e03a64eedb44cbe60749579e442ae849d0e1b28ac1f5`. The restored ZIP for that exact commit contains 541 files and has SHA-256 `abb93c2182b5dcc5faf566e662dd7b87f304c03bc9bab20023a517457887c983`. Replaying the type and axiom check on the fresh print log reproduced all 563 accepted statements and axiom sets. A later commit has its own source ZIP checksum.

---

# Programme I closing audit · v1.8.0 candidate

## Scientific scope

**Paper 1 · arXiv v4 · manuscript v1.1.6.** The following review uses this edition’s numbering.

The review compared the [frozen source](SOURCE-RECOVERY.md), [contracts](CONTRACTS.md), [claims](claim-coverage.csv), [certificate groups](certificate-groups.csv) and [printed declarations](evidence/sky-observation/exported-types.json). It checked the principal conclusions, signs, rank ranges and hypotheses against each claim. The 101 equations constitute the source inventory. Certification covers the specified claims within their domains. It does not imply a proof of every statement in the paper.

| Claim and groups | Manuscript and formal comparison | Scope retained |
|---|---|---|
| C1 · T00–T05, T16 | [Brightness transport](CMBLean/BrightnessLiouville.lean) gives the factor −4 and the positive screened angular derivative on the right of (20). The harmonic fixed-point and sphere derivative results support (25)–(30). The six [Table I](CMBLean/HierarchyTable.lean) left-hand coefficients divided by rank tend to 1, −1/2, 1, −1/4, 0 and −1. | Local affine-ray and energy-integration hypotheses, convergence for an infinite sky, Table I at target rank at least four and separate lower-rank reductions. The raised shear sign reverses on moving to the right. |
| C2 · T06–T10, T16 | (D1)–(D5), (73)–(75) and [fixed arrival](CMBLean/FixedEndpoint.lean) distinguish a change of direction label from the physical endpoint sky. The [aligned residual](CMBLean/AlignedResidual.lean) times rank squared tends to −1/2 in the Newtonian minus CDM convention including the preserving term. | Positive energy, subluminal tilt, finite-sky relabelling at the retained order. The solutions share one selected characteristic, physical endpoints, emission and prescribed source. No existence or uniqueness assertion for the full transport problem. |
| C3 · T11–T13, T15 | The connection in (57)–(61) gives unit transverse coefficient after (70). The [potential identification](CMBLean/CurvaturePotential.lean) in (67) requires an injective trace-free Hessian. The signed point-mass sum is −4GM/b. | Scalar shear-free hypotheses, including the nonzero flat-mode example. No inversion on the full Hessian kernel. The magnitude check uses positive impact parameter and nonnegative GM. |
| C4 · T14, T15 | The [line-of-sight identities](CMBLean/LineOfSight.lean) in (54)–(56), (68)–(69) and (87) distinguish displacement weight s−r from angular efficiency (s−r)/s. The intrinsic emission-direction term retains its endpoint sign. | Each source has its own positive distance. The weighted double integral requires absolute integrability. The full-ray point-mass test checks normalisation only. |
| C5 · T20 | In [the nine slots](CMBLean/SkyObservation.lean) of Tables II and IV, the remainder after both screen pairs is uniformly bounded, hence negligible after division by observed rank. | Fixed shifts, bounded radial, energy and longitudinal responses, local baryon-frame tight coupling through rank two. Separate emission and collision inputs. |
| C6 · T17, T18 | For (88)–(91), the cubic mean vanishes under centring and independence. The quadratic contribution cancels exactly in the [retained terms](CMBLean/SkyRetained.lean). The quartic bracket has coefficients 1, 17/16 and 3/16. | Spectral representation and regularity are hypotheses. The [plane limit](CMBLean/SkyPlaneLimit.lean) holds at fixed positive multipole under concentration and tail control. It gives no uniform large-rank expansion. A representing density is identified almost everywhere. |
| C7 · T19 | The [product-law proof](CMBLean/SkyEnsemble.lean) preserves the first two moments and variance. The integrated correction in (90) vanishes under separate spectral assumptions, independently of (91). | Constant one-point moments and square-integrable sections. The conclusion concerns ensemble variance. Individual modes and the spatial integral of one realisation can change. |
| C8 · T03, T10, T20 | [General STF shear](CMBLean/SkyShear.lean) uses both angular rows and preserves the arrival variation under intermediate frame changes. Unequal polarisation rates cannot be obtained from conformal compatibility. | Appendix E permits tensor shear in the operator. The scalar calculation supplies no tensor lensing amplitude. |

## Source and recovery checks

- The [intake check](scripts/check-intake.py) matched the v1.1.6 archive and TeX digests, all 146 labels and 101 numbered equations. Nine unlabelled rows are inferred by order. Eq. (89) starts at line 2371 and is indexed through §VII.
- All 563 rows agree field by field across the CSV and JSON maps. Declaration names, module locations, both print lists, 57 historical axiom reports and the 26 claim–group links agree. The 21 group checkpoints yielded 8,820 comparisons of printed types and axiom sets counting repeated earlier exports. All matched the v1.7.1 baseline after whitespace and axiom-order normalisation. Earlier qualified or partial results retain their historical scope in the maps.
- The [v1.3.30 log](evidence/shear-tensor/types-and-axioms.log) has 220 complete matching statements out of 247. The original temporary artifact was unavailable. All five new results are present and all 247 axiom sets match. The other 27 statements match in the [preceding](evidence/shear-reduction/exported-types.json) and [following](evidence/shear-contraction/exported-types.json) snapshots and in the current baseline. The old file is preserved as incomplete. Current verification uses a fresh full printout.
- In disposable copies, removing a claim link, changing a JSON name, misnumbering a source label, duplicating an audit entry, altering an axiom and renaming a declaration each failed the [release check](scripts/check-release.py). The intact copy passed. Protected math delimiters resolve the prime/subscript conflicts in the README, contracts and historical notes without changing their formulae.
- [Pinned run 49236151172](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49236151172) rebuilt the restored archive at `753d6314594f017ec75bfff19c7727f04915f25b` with Lean 4.19.0 and the locked Mathlib revision. All 563 printed statements and transitive axiom sets matched. Independent extraction and replay of the full print log with the project checker gave the same result. The [verification record](evidence/programme-i/verification.json) identifies this proof build. The closing commit adds documentation and verification metadata. Its distribution checksum is generated separately from its own Git revision.

# Conditional enhanced terms and tensor shear at v1.7.1

1. **Source and scope.** The [intake check](scripts/check-intake.py) verified the archived v1.1.6 ZIP and TeX digests, all 146 source labels and 101 equations. T20 follows Tables II and IV (labels at lines 1317 and 2975), §V H (1877), Appendix E (2847) and Appendix G (2949). The count is local to the nine coordinates of the fixed-endpoint observation map. A secondary source has its own transverse displacement and distance weight. Its presence does not add a coordinate.
2. **Order and background.** Let $`F_n`$ be the first-order field, $`\gamma(0)=x`$ and $`\gamma'(0)=v`$. Subtract the unshifted first-order term from $`t F_n(\gamma(t))+t^2(J+C)`$, divide by t² and subtract J+C. The [map proof](CMBLean/SkyObservation.lean) gives the limit $`DF_n(x)v`$ using one derivative. *J* and *C* are separate coefficients for second-order emission and collisions. Their generation, angular content and collision ordering are outside this derivative. The homogeneous isotropic background is $`B(x_5)`$ in zero-based fractional energy coordinates. Its response to a second-order map shift *w* is $`B'(x_5)w_5`$. No universal bound on a collision source is inferred.
3. **Rank separation.** Write $`F_i`$ for a coordinate derivative of $`F_n`$ at *x*. The two pairs give $`S_n=v_0F_0+v_1F_1+v_6F_6+v_7F_7`$. In each intrinsic great-circle coordinate, tight coupling is assumed in the form $`a+b\sin t+c\cos t+d\sin(2t)+e\cos(2t)`$ near zero. The derivative b+2d has absolute value at most 3M when $`|b|,|d|\le M`$. This restriction is local to the baryon frame. It puts no cutoff on the observed rank *n*. With fixed signed shifts and uniform bounds R,E,L for the radial, energy and longitudinal responses,

```math
|DF_n(x)v-S_n|\le |v_2|R+3M(|v_3|+|v_4|)+|v_5|E+|v_8|L .
```

Consequently $`(DF_n(x)v-S_n)/n\to0`$. This identifies the only slots capable of carrying a linear rank enhancement under the hypotheses. It neither forces either screen contribution to grow nor prevents cancellation. The physical radial scale and tight-coupling model are inputs.

4. **Tensor boundary.** The [shear proof](CMBLean/SkyShear.lean) combines the projected derivative with both T03 shear identities at rank *m* + 2. The factor *m* + 2 multiplies the difference between the transverse contraction row and the longitudinal product row. T03 retains the low-rank boundaries. T10 gives equality of arrival traces for each member of a family of common selected rays, hence equality of their first variations. For a conformal connection the symmetric metric identity gives $`\langle y,C(e,y)\rangle=\langle g,e\rangle`$ for every unit *y*. This excludes distinct diagonal rates, for example the two screen rates of a plus polarisation. The Newtonian shear-free restriction is scalar. There is no tensor amplitude or gravitational-wave propagation calculation here.
5. **Independent checks.** At the origin, use the field

```math
\sin(n(x_0-2x_1))+2x_2+\sin x_3-\sin(2x_3)+\cos x_3+
\sin x_4+\sin(2x_4)+3x_5+\sin(n(x_6+3x_7))-x_8 .
```

For $`x_k(t)=tv_k+(k-4)t^2`$, the predicted residual is $`2v_2-v_3+3v_4+3v_5-v_8`$. Across all 512 sign vectors and $n=1,4,16,64,256$, centred differences extrapolated from $10^{-4}/n$ and half that step agreed with the full derivative to within $`8\times10^{-12}`$ after division by *n*. Replacing 2x₂ by nx₂ gives a unit normalised residual for a pure unit radial shift, illustrating the need for the radial bound. For $`\sigma=\mathrm{diag}(1,-1,0)`$ and $`\mathrm{Re}(x+iy)^n`$ on the equator, the projected derivative divided by *n* is $`\sin(2\phi)\sin(n\phi)`$. Centred directional differences with step $10^{-5}/n$ agreed within $`2.4\times10^{-10}`$ for ranks 2 through 32 and 32 angles $`\phi=0.173+0.17k`$ per rank.

6. **Decision.** [Run 49226090982](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49226090982) at `9889d9b58f0962a631007c0b2dd1080ca86fef00` checked 563 exports including nine new statements. All 554 earlier types and transitive axiom sets agree with v1.7.0. The [printed types](evidence/sky-observation/exported-types.json) and [axioms](evidence/sky-observation/axioms.json) support T20 and C5, and C8 with T03 and T10. This closes 21 groups and eight claims within their contracts. The acceptance commit records evidence, maps and documentation only. It reuses the tested proof sources, audit commands, build scripts and dependency pins under §7 of the [version policy](VERSION_POLICY.md). The Programme I release review remains outstanding.

# Ensemble variance and integrated power under independent remapping at v1.7.0

1. **Source and meaning.** T19 and C7 concern the unnumbered *Power is conserved* passage in §VII of the [frozen manuscript](SOURCE-RECOVERY.md), indexed at line 2419. The one-point ensemble statement is exact. The Fourier statement requires integrable spectra. The fourth-order application uses (89)–(90) in the [equation inventory](numbered-equations.json).
2. **Measurability and independence.** Write $`Y(\omega,b)=T(\omega,B(b))`$ on the product of the source and position probability spaces. Joint measurability of *T* and measurability of *B* make *Y* measurable. The product law implements independence. The position space carries a measurable structure only. There is no change of variables through *B* and no requirement that *B* be invertible or preserve area. The moment assumptions hold at every position because the position law may charge any single point.
3. **Integrability and variance.** The [ensemble proof](CMBLean/SkyEnsemble.lean) requires an integrable square at every fixed position. The inner integral of $`|Y(\omega,b)^2|`$ equals the common second moment m₂, hence is integrable over *b*. The product integrability criterion gives $`Y\in L^2`$ and the probability measure gives $`Y\in L^1`$. This step excludes a spurious equality from the default value of a non-integrable Bochner integral. Fubini applied to the square and to the sample gives

```math
\mathbb E[Y^2]=m_2,\qquad
\mathbb E[Y]=m_1,\qquad
\mathrm{Var}(Y)=m_2-m_1^2=\mathrm{Var}(T(\cdot,x)).
```

The mean-square result requires no common first moment. The variance comparison uses both moments and applies to every fixed *x*. Higher moments may vary with position.

4. **Spectral consequences.** At zero separation the Fourier wave is one. For integrable densities F,G the difference of their syntheses there equals $`(2\pi)^{-2}\int (G-F)\,d^2k`$. The [integrated-power proof](CMBLean/SkyIntegratedPower.lean) cancels the nonzero common factor when the syntheses represent the two variances. It makes no assertion of spectral existence from the one-point law. Separately, for (90), the [inverse convolution identity](CMBLean/SkySpectrum.lean) evaluated at zero separation contains the same temperature moment in each of the two terms. The [radial identity](CMBLean/SkyRadial.lean) gives $`R\delta_{ij}`$ for the deflection factor, so each difference vanishes. Integrable coordinate second moments give absolute integrability of the correction. The [T18 identification](CMBLean/SkyUniqueness.lean) transfers the result to every representing density under its hypotheses. None of these steps integrates the approximation (91).
5. **Independent checks.** Let s,b be independent uniform draws from $`\mathbb Z/4`$ and $`T_s(x)=2+\cos(\pi(x+s)/2)`$. Exact enumeration of all 4⁴ = 256 choices of B(b) gave mean 2, second moment 9/2 and variance 1/2. Setting B = −s instead preserves a uniform marginal but violates independence. The sample is then identically 3 with zero variance. For the spatial map $`x\mapsto2x\bmod 4`$, the ensemble power of the centred field in modes 0,1,2,3 changed from $(0,1/4,0,1/4)$ to $(0,0,1/2,0)$ using a Fourier amplitude normalised by 1/4. The spatial mean square of the centred remapped field is 1 or 0 depending on the realisation. Only the ensemble total is preserved.

For the five Gaussian parameter pairs and closed expression *D* in the v1.6.5 audit below, integrate $`2\pi rD(r)`$ from zero to $`10\sqrt{(a+b)/(ab)}`$ by composite Simpson quadrature with compensated summation. The maximum absolute residual fell from $`3.76\times10^{-13}`$ at 16,384 subintervals to $`1.46\times10^{-15}`$ at 65,536 (rounded). Each correction had both signs.

6. **Evidence and decision.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49218804554) checked 554 exports, preserving all 543 earlier printed types and transitive axiom sets. The eleven new exports in the two modules agree with both maps and the audit. The four earlier spectral results used directly here agree with their original type and axiom evidence. T19 and C7 are certified within the scope above. The acceptance record reuses the tested source at `c6aa6377be11d8323db2988ff294914d7b5d87cc` with identical Lean sources, Audit.lean, scripts and dependency pins. [Verification](evidence/sky-ensemble/verification.json)

# Exact polar reduction and the squeezed limit on the plane at v1.6.7

1. **Source and scope.** The [frozen displays](numbered-equations.json) give the remapping in (88), the deflection variance in (89), the signed correction in (90), its approximation in (91) and the lens-variable calculation (C1)–(C4). T17 covers the cubic cancellation and quartic factorisation under their respective independence and moment hypotheses. For T18 the [scalar covariance theorem](CMBLean/SkyScalarPower.lean) supplies the expectation and Fourier synthesis, and [spectral uniqueness](CMBLean/SkyUniqueness.lean) identifies the density up to equality almost everywhere. The change of variables in [sky_lens_variable](CMBLean/SkySpectrum.lean) preserves plane volume.
2. **Geometry.** Put $`k=\ell(\cos a,\sin a)`$, $`v=L(\cos\theta,\sin\theta)`$ and $`u=\cos(\theta-a)`$. The [coordinate calculation](CMBLean/SkyPolar.lean) gives $`(k-v)\cdot v=\ell L u-L^2`$ and $`|k-v|^2=\ell^2-2\ell L u+L^2`$. These are Euclidean lengths on the orthonormal screen. The absolute Jacobian is *L* on the positive radial half-line. The omitted polar cut is null. Periodicity identifies the shifted interval of length 2π with the interval defining the normalised circle mean.
3. **Absolute integrability.** With $`|C|\le B`$ on nonnegative radii, the absolute polar integrand including the Jacobian is bounded by $`2B(\ell^2 |L^3P(L)|+|L^5P(L)|)`$. The two radial moment hypotheses and finite angular measure therefore justify Fubini. The Jacobian theorem gives integrability of the original plane slice. The radial mean is integrable with its weight, discharging the corresponding premise of v1.6.6. With $`F_\ell(L)`$ the [exact angular mean](CMBLean/SkyAngularError.lean), the result is

```math
\Delta C(k)=\frac{1}{2\pi}\int_0^\infty L P(L) F_\ell(L)\,dL-\ell^2 R C_\ell,\qquad |k|=\ell>0.
```

4. **Interpretation of (91).** The [retained terms](CMBLean/SkyRetained.lean) cancel the subtraction using (89). The derivative calculation for the shifted spectrum incorporates the displacement curvature of (C3). The [plane bound](CMBLean/SkyPlaneLimit.lean) uses the same inner and outer factors as the v1.6.6 audit below. The limit uses the absolute fifth moment as its scale, including when the leading coefficient is zero. The power-law calculation in (C4) is a local coefficient identity. A singular power law at zero need not meet the boundedness hypothesis of the global estimate.

The [plane estimate and limit](CMBLean/SkyPlaneLimit.lean) apply to the explicit density in (90). For fixed ℓ > 0 let $`J_n(d)=\int_d^\infty |L^5 P_n(L)|\,dL`$ for the lens spectra $`P_n`$. Assume $`J_n(0)>0`$, $`0<d_n<\ell`$, $`d_n\to0`$, $`J_n(d_n)=o(d_n^2J_n(0))`$ and the [common local derivative bound](CMBLean/SkyLocal.lean). Then the difference between (90) and the right side of (91) is $`o(J_n(0))`$. This controls the error even when the quartic bracket vanishes. A limit as $`\ell\to\infty`$ would require separate hypotheses.

Under the [two-position covariance and independence hypotheses](CMBLean/SkyUniqueness.lean), any other representing density agrees with this radial expression almost everywhere for plane volume. A whole circle has plane measure zero, so this identification alone gives no value on a prescribed circle.

5. **Independent check.** For five Gaussian parameter triples at seven directions each, the Cartesian and refined polar integrals agreed to within 1.33 × 10⁻¹⁵ in absolute value. Both agreed with the closed Gaussian expression to within 1.37 × 10⁻¹⁵. Take $C(r)=e^{-ar^2}$ and $P(L)=e^{-bL^2}$ with $`(a,b,\ell)`$ equal to $(1,1,1),(1/2,1,2),(2,1/2,1/4),(1,4,3/2),(1/4,2,3)$. Use directions $`0,\pi/7,-2,\pi/2,\pi-10^{-6},-\pi+10^{-6},\pi`$ in radians. With $`U=8/\sqrt b`$, compare a Cartesian midpoint grid of 256² cells on $`[-U,U]^2`$ with 128 equispaced angles and Simpson integration on $`[0,U]`$. Increasing the radial subinterval count from 2048 to 8192 reduced the maximum discrepancy from $`3.35\times10^{-13}`$ or less to below $`1.33\times10^{-15}`$. Both computations subtract $`\ell^2 e^{-a\ell^2}/(8\pi b^2)`$. The independent closed formula appears in the v1.6.5 audit.

6. **Evidence and decision.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49216004380) checked 543 exports, preserving all 534 earlier printed types and transitive axiom sets. Both maps agree with the audited names and with each other. The 66 C6 declarations across 16 modules match their source exports. All 57 earlier C6 types and axiom sets agree with their original evidence. T18 is certified within the scope above. Together with T17 this certifies C6. The acceptance record reuses the tested source at `44528eb324042406aa7110a504e664de9382e7be` with identical Lean sources, Audit.lean, scripts and dependency pins. [Verification](evidence/sky-polar/verification.json)

# Radial cancellation and a controlled limit for (91) at v1.6.6

1. **Cancellation.** The circle mean in (C4) contains $`\ell^2L^2 C_\ell/2`$. Integrating it with $`L P(L)/(2\pi)`$ gives $`\ell^2 R C_\ell`$ by (89). The [radial identity](CMBLean/SkyRetained.lean) subtracts exactly this term. The residual quartic bracket $`Q=C_\ell+17\ell C'_\ell/16+3\ell^2 C''_\ell/16`$ multiplies $`\int_0^\infty L^5 P(L)\,dL/(2\pi)`$. Integrability of both moments is explicit.
2. **Local Taylor estimate.** Write $`u=\cos\theta`$ and $`g_u(t)=C(\sqrt{\ell^2-2\ell ut+t^2})`$. For $`0\le t\le d<\ell`$ the distance is at least $`\ell-t>0`$. The [derivative calculation](CMBLean/SkyLocal.lean) gives $`g'_u(0)=-uC'_\ell`$ and $`g''_u(0)=(1-u^2)C'_\ell/\ell+u^2 C''_\ell`$. With a uniform third derivative bound *M*, Mathlib's second-order Taylor estimate bounds the absolute error by M L³/2. The bound is sufficient and need not be sharp.
3. **Full product.** The exact kernel is $`(\ell L u-L^2)^2`$. Multiplication by the quadratic expansion introduces powers up to six. The degree-five term is odd in *u*. The [full circle mean](CMBLean/SkyAngularError.lean) differs from the retained expression by L⁶ S, where $`S=C'_\ell/(4\ell)+C''_\ell/4`$. The absolute difference between the exact mean and the retained one is bounded locally by $`(\ell+d)^2 M L^5/2 + |S|L^6`$.
4. **Integration and limit.** For $`L>d`$ use $`\ell\le(\ell/d)L`$ and $`|C|\le B`$. Write $`J(d)=\int_d^\infty |L^5P(L)|\,dL`$ and let *D* be the exact radial correction with the subtraction in (C1). The [finite estimate](CMBLean/SkyRadialError.lean) is

```math
\begin{aligned}
\left|D-\frac{Q}{2\pi}\int_0^\infty L^5P(L)\,dL\right|
&\le \frac{A(d)[J(0)-J(d)]+T(d)J(d)}{2\pi},\\
A(d)&=(\ell+d)^2 M d/2+d^2 |S|,\\
T(d)&=(\ell/d+1)^2 B+(\ell/d)^2 |C_\ell|/2+|Q|.
\end{aligned}
```

The inner integral in Lean is over $`(0,d]`$. The [limit theorem](CMBLean/SkySqueezed.lean) uses its upper bound J(0). For fixed ℓ > 0 and fixed *C*, let $`d_n\to0`$ with a common *M* and positive $`J_n(0)`$ for lens spectra $`P_n`$. Then $`A(d_n)\to0`$ and $`d_n^2T(d_n)`$ stays bounded. A sufficient tail condition is $`J_n(d_n)/(d_n^2 J_n(0))\to0`$. This controls the absolute error divided by $`J_n(0)`$ even when *Q* = 0. The family, regularity and concentration condition specify one regime for (91). They are additional hypotheses. The exact plane integral in (C1) still needs to be identified with the radial integral for isotropic spectra. The limit here concerns a concentrating family at fixed ℓ. A general large-ℓ limit would require separate hypotheses.

5. **Independent calculation.** Across 30 Gaussian cases, quadrature of the exact kernel agreed with the closed plane formula to within 2 × 10⁻¹⁵ in absolute value. Separately, quadrature of the retained terms agreed with the quartic prediction to the same tolerance. The actual difference between the exact and quartic formulae was below 2.31% of the derived upper bound in all cases. Use $C(r)=e^{-ar^2}$ and $P(L)=e^{-bL^2}$ with $`(a,\ell)=(1,1),(1/4,2),(1/2,3),(2,1/2),(1/8,1)`$ and $b=16^j$ for $`j=0,\ldots,5`$. Compare with the plane formula from the v1.6.5 audit below and with $`Q/(2\pi b^3)`$. Integrate in $`y=\sqrt b L`$ by Simpson's rule on $`[0,8]`$ with 1024 subintervals and 128 equispaced angles. Subtract the quadratic contribution in the integrand and, for the Taylor product, the sixth-degree contribution. To evaluate the bound take $`d=\min(\ell/2,b^{-1/4})`$, *B* = 1, $`M=8a^3(\ell+d)^3+12a^2(\ell+d)`$ and $J(d)=e^{-z}(1+z+z^2/2)/b^3$ with z = bd².

6. **Evidence.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49165719906) checked 534 exports, preserving all 522 earlier printed types and transitive axiom sets. Both maps agree with the audited names. The acceptance record reuses the tested source at `a73ca59f6e81cbda4b008f8a3fab79e47c70f9bb` with identical Lean sources, Audit.lean, scripts and dependency pins. [Verification](evidence/sky-retained/verification.json)

# Identification of the signed spectral correction at v1.6.5

1. **Statement.** [SkyUniqueness.lean](CMBLean/SkyUniqueness.lean) characterises the integrable real densities whose synthesis represents the fourth-order term in the mean product of two copies of (88). The equivalence is with equality to (90) almost everywhere for plane volume. In particular the result permits a signed correction.
2. **Normalisation and separation.** The nonzero weight $`(2\pi)^{-2}`$ cancels from an equality of syntheses. The positive phase $`e^{i k\cdot r}`$ agrees with the probability character for the unscaled coordinate pairing. This pairing is continuous and separates points, as testing the coordinate vectors shows. Uniqueness of character integrals therefore applies to finite Borel measures on the plane.
3. **Signed densities.** Given integrable f,g, add $`|f|+|g|`$ to each. The resulting densities are nonnegative and integrable. Their finite measures have equal character integrals, so their densities agree almost everywhere. Cancelling the common shift gives the claim. Conversely, changing a density on a null set leaves every synthesis integral unchanged.
4. **Application.** The [integrability proof](CMBLean/SkySpectrum.lean) and [two-position theorem](CMBLean/SkyScalarPower.lean) give existence for the explicit density. For any separation *r* choose the pair (r,0). The independence assumption applies to every pair, and the scalar regularity assumptions remain those of v1.6.4. The lens-variable identity for the explicit expression transfers to any representing density almost everywhere. No continuity of that density is assumed. The integrated approximation in (91) still requires a local Taylor error estimate, a specified small-L regime and control of the lens-spectrum tail.
5. **Independent check.** Five pairs of Gaussian spectra, seven separations each. Numerical synthesis of the signed correction agreed with the real-space contraction to within 5 × 10⁻¹⁷ in absolute value. All five corrections had both signs. The zero-separation value alone cannot identify the spectrum. Take $`C(k)=e^{-a|k|^2}`$ and $`C^\psi(k)=e^{-b|k|^2}`$. For s = a+b and $`t=|k|^2`$, completing the square gives

```math
D(k)=\frac{e^{-abt/s}}{4\pi s}\left[\frac{a^2 b^2 t^2}{s^4}+\frac{((a-b)^2/2-2ab)t}{s^3}+\frac{2}{s^2}\right]-\frac{t e^{-at}}{8\pi b^2}.
```

Use 256 midpoint cells per axis on $`[-8\sqrt{s/(ab)},8\sqrt{s/(ab)}]^2`$ and the weight $`(2\pi)^{-2}`$. Compare with the contraction of the negative Hessian of $`e^{-|r|^2/(4a)}/(4\pi a)`$ against the corresponding tensor for *b* minus its value at zero. The pairs (a,b) are $(1,1),(1/4,1),(1,1/2),(1/2,2),(2,1/4)$ and the separations are $(0,0),(1/4,-3/8),(3/4,5/4),(1,-2),(-5/4,3/4),(2,1/4),(5/2,1)$. This check tests the sign and normalisation. The uniqueness argument uses all separations.

6. **Evidence.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49162217768) checked 522 exports, preserving all 516 earlier printed types and transitive axiom sets. Both maps agree with the audited names. All 45 C6 entries match the declarations across nine modules and carry the frozen manuscript digest. The acceptance record reuses the tested source at `f6c88dca9596f260d49d05208378ff9ce2cf80bf` with identical Lean sources, Audit.lean, scripts and dependency pins. [Verification](evidence/sky-uniqueness/verification.json)

# Scalar covariance derivatives and radial deflection variance at v1.6.4

1. **Statement.** For two positions x,y the separation is r = x−y. The starting data are the uncentred scalar second moments represented by the temperature and potential spectra. These are covariances for centred fields. [Differentiation proof](CMBLean/SkyDerivatives.lean)
2. **Interchanges.** The spectral density, each coordinate first moment and every coordinate second moment are integrable. The modulus of the complex phase is one. For sample products the moving factor has a derivative almost surely throughout a common neighbourhood. Its derivative times the fixed factor has an integrable bound there. The hypotheses include measurability of the relevant products and integrability at the centre. This suffices for both applications of differentiation under the integral. The second sample derivative is required only for temperature.
3. **Signs.** With positive synthesis phase the first multiplier is $`i k_i`$. Moving the second point supplies $`-i k_j`$ and moving the first again supplies $`i k_j`$. Hence the gradient pair has multiplier $`k_i k_j`$ and the Hessian–scalar pair has $`-k_i k_j`$. Interchanging the two real gradient factors and their indices proves the required symmetry for the other Hessian.
4. **Radial moment.** On the orthonormal screen the radius is $`\sqrt{k\cdot k}`$. Reflection removes the mixed entry. Exchanging coordinates gives equal diagonal entries. The polar trace carries 2π and the synthesis weight is $`(2\pi)^{-2}`$. Taking half the trace gives 1/(4π). The polar identity uses Bochner integrals. The application assumes integrable planar second moments. [Radial proof](CMBLean/SkyRadial.lean)
5. **Application and scope.** [The combined statement](CMBLean/SkyScalarPower.lean) supplies the differentiated representations and integrability of the products used in [the earlier proof](CMBLean/SkyPairPower.lean). Independence concerns both deflections together and all source data at both positions. The result identifies the synthesis at the selected separation. Establish uniqueness up to equality almost everywhere from synthesis at every separation. Keep the small-L estimate, smoothness bounds and lens-spectrum tail required for (91) separate.
6. **Independent check.** For P(L) = exp(−aL²), a two-dimensional midpoint sum reproduces the Gaussian covariance, both first derivatives and three independent second moments at 30 combinations of scale and separation. The largest absolute difference was below 6 × 10⁻¹⁵. Independent radial Simpson integration gives 1/(8πa²) within 1.2 × 10⁻¹⁴. Use $a=1/4,1/2,1,7/4,3$ and separations $(0,0),(0.3,-0.95),(0.75,0.125),(-0.875,-1.5),(1.25,0),(0,1.625)$. The comparison function is $`e^{-|r|^2/(4a)}/(4\pi a)`$. Use 256 midpoint cells per coordinate on $`[-9/\sqrt a,9/\sqrt a]`$ and 16,384 Simpson subintervals on $`[0,9/\sqrt a]`$. The differences are numerical checks only.
7. **Evidence.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49159887847) checked 516 exports, preserving all 506 earlier printed types and transitive axiom sets. Both maps agree with the audited names. The acceptance record reuses the tested source at `5b437a929fe6d7f2dd74edfb728f5c9de5145987` with identical Lean sources, Audit.lean, scripts and dependency pins. [Verification](evidence/sky-scalar-power/verification.json)

# Two-point remapping and the flat-sky spectrum at v1.6.3

1. **Statement.** At order four the two-position product from (88) contains the gradient product and two distinct Hessian terms. Each Hessian has weight 1/2. Coincident data recover the real T17 quartic coefficient. [Two-position calculation](CMBLean/SkyPairPower.lean)
2. **Independence.** Both deflections taken together are independent of both sets of source data taken together. This permits correlation between positions within each field. Integrable deflection products and integrable source products give integrability of the mixed terms. The diagonal second moments yield the half-trace in (89).
3. **Spectral calculation.** With phase $`e^{i k\cdot r}`$ each synthesis carries $`(2\pi)^{-2}`$. Modulation preserves integrability. Fubini and translation invariance convert the product into the synthesis of a normalised convolution. Summing all four coordinate products gives $`[p\cdot(k-p)]^2`$, including both mixed terms. Reflection and translation in the plane give (C1). Absolute integrability of the slices follows almost everywhere. [Fourier calculation](CMBLean/SkySpectrum.lean)
4. **Hypotheses and limits.** At the given separation the gradient and deflection second moments are assumed to be the syntheses of $`k_i k_j C`$ and $`k_i k_j C^\psi`$. Both Hessian–temperature moments have the opposite sign to the gradient moment. Contracting each against $`R\delta_{ij}/2`$ gives the subtraction in (90) after summation. The formal statement uses real moments embedded in the complex plane after integration. It does not derive these representations from scalar random fields or establish the radial formula in (89) or the estimate in (91).
5. **Independent check.** Exact finite Fourier check on the 2π-periodic square. Enumerating 256 temperature and 256 potential realisations independently at 16 separations gives the same mean gradient product and both mean Hessian terms as the separate spectral sums. At zero separation R = 6 and the contributions are 108, −54 and −54. At (π/2, 0) they are 4, −3 and −3. The modes $(1,0),(0,1),(1,1),(1,-1)$ have amplitudes $(1,1,2,2)$ and $(2,2,1,1)$ for temperature and potential respectively. Each sine and cosine has an independent sign. The spectral mass at each signed mode is half the amplitude squared. The comparison uses both components of the deflection and all Hessian entries at separations $`(i,j)\pi/2`$ for $`0\leq i,j\leq3`$. This finite test checks signs and contractions.
6. **Evidence.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49156993840) checked 506 exports, preserving all 496 earlier printed types and transitive axiom sets. Both maps agree with the audited names. The acceptance record reuses the tested source at `8895a5fc0fb4e180f793e6bc38876128bdfa1a08` with identical Lean sources, Audit.lean, scripts and dependency pins. [Verification](evidence/sky-pair-power/verification.json)

# Circle moments and the retained angular average at v1.6.2

1. **Statement.** Evaluating the kernel gives $`(\ell L\mu-L^2)^2`$ in (C2). The Taylor polynomial uses the retained displacement in (C3). For ℓ > 0 the statement of `circle_retained` in [CircleMoments.lean](CMBLean/CircleMoments.lean) integrates precisely the degree two, three and four terms of the product.
2. **Angular measure.** Integrate over $`0\leq\theta\leq2\pi`$ with $`\mu=\cos\theta`$ and divide by 2π. The boundary terms at both endpoints vanish. The recurrence $`M_{k+2}=(k+1)M_k/(k+2)`$ starts with M₀ = 1 and M₁ = 0. Thus M₂ = 1/2, $`M_4=3/8`$ and all odd moments vanish.
3. **Coefficients.** The quadratic mean is $`\ell^2 C_\ell/2`$. Both contributions to the cubic coefficient are odd. At degree four the $`\ell C'_\ell`$ coefficient is $(5/2)(1/2)-(1/2)(3/8)=17/16$. The $`\ell^2 C''_\ell`$ coefficient is $(1/2)(3/8)=3/16$. Differentiation on the positive half-line gives $`\ell C'_\ell=-n C_\ell`$ and $`\ell^2 C''_\ell=n(n+1) C_\ell`$ for the power law.
4. **Scope.** The finite angular identity supplies (C4) and the bracket in (91). In particular the zeros of this bracket do not imply a vanishing correction at higher orders. The covariance calculation, cancellation against the subtraction in (90), Taylor error and radial tail estimates remain open.
5. **Independent checks.** A Laurent polynomial calculation with 2μ = z + z⁻¹ extracts the constant Fourier mode. It gives the moments 1, 0, 1/2, 0, 3/8 and zero for every odd order tested through 31. Direct multiplication gives the three retained coefficients for 7,290 integer inputs. All 780 power-law cases agree, including the zeros at n = 2 and n = 8/3. The integer grid uses $`1\leq\ell\leq10`$ and $`-4\leq C,C',C''\leq4`$. With $w=z+z^{-1}$ multiply $`(\ell Lw-2L^2)^2`$ by $`8\ell C-4\ell C'wL+[4C'+(\ell C''-C')w^2]L^2`$ and divide the constant mode by 32ℓ. For n = p/q use ℓ = 1 and $`(C,C',C'')=(q^2,-pq,p(p+q))`$ for $`-32\leq p\leq32`$ and $`1\leq q\leq12`$.
6. **Evidence.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49134930904) checked all 496 exports. The 485 earlier types and transitive axiom sets are unchanged. The 11 new statements agree with the two theorem maps and use only the permitted foundational axioms. [Verification](evidence/circle-moments/verification.json)

# Cubic cancellation and quartic remapping power at v1.6.1

1. **Statement.** For the retained amplitude in (88), the cubic power coefficient is $`2\mathrm{Re}(t_1\overline{t_2})`$ and the quartic coefficient is $`|t_2|^2+2\mathrm{Re}(t_1\overline{t_3})`$. For a real temperature field the cubic expectation vanishes when the deflection is centred and independent of the joint temperature and gradient, with the stated measurability and integrability assumptions. [Remapping proof](CMBLean/RemapPower.lean) The evaluation identity holds for the retained polynomial. No estimate of the omitted amplitude is used.
2. **Perturbative order.** The real and imaginary parts are squared separately. At order three only the (1,2) and (2,1) products contribute. At order four (2,2) and the two (1,3) cross terms contribute. The real specialisation retains the full double sum. The factor 1/2 in (88) cancels the cross-term factor 2, including off-diagonal Hessian components.
3. **Cubic expectation.** The real pointwise theorem takes a measurable joint field and integrates each deflection component against the product of the temperature and the corresponding gradient component. Independence and separate integrability give integrability of each mixed product. Centring then eliminates the expectation term by term. Temperature and gradient may be dependent. No joint Gaussian assumption is needed.
4. **Quartic expectation.** The fourth-order contraction contains both the gradient product and the temperature times the Hessian. The proof factors its expectation by assuming that the deflection is independent of the temperature, gradient and Hessian taken jointly. The vanishing of the cubic mean alone does not imply that factorisation. The proof factors each summand separately. It assumes integrable deflection pairs, gradient pairs and temperature–Hessian products. In a single component take T = g = 1, deflection a uniform on {−1,0,1} and H = a². The cubic mean vanishes, yet E[a²(1+H)] = 4/3 while E[a²] E[1+H] = 10/9. This example tests the logical implication for local random variables.
5. **Independent checks.** Direct convolution on the integer grid from −2 to 2 for the six real amplitude components confirms both coefficients in 15,625 cases. A second calculation on {−1,0,1} for T, two deflection components, two gradient components and three independent symmetric Hessian entries gives agreement in all 6,561 cases. Fourth order is the first possible correction under these hypotheses and may also vanish. The Fourier and remainder claims of T18 remain open.
6. **Evidence.** The artifact SHA-256 agrees with the run record. All five exit codes are zero. Both maps agree with the printed names and axiom reports. Lean reports an unused section instance in both expectation theorems. The statements retain the probability-measure instance so the integrals have their intended ensemble interpretation. The proofs do not need to invoke normalisation separately. The pinned build checked 485 exports. All 479 earlier printed types and transitive axiom sets match v1.6.0. T00–T17 are certified, covering 18 of 21 groups. C1–C4 are certified within their stated hypotheses. C6 remains partial pending T18. [Verification](evidence/remap-power/verification.json) [Pinned run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49133001245)

# Point-mass normalisation and coverage of C3 and C4 at v1.6.0

1. **Statement.** For a straight ray with impact parameter *b* > 0, the transverse point-mass gradient is absolutely integrable. Its integral is 2GM/b. With $`\Phi_H=-\Phi_A`$ the signs in (52) and (62) give the same inward contribution. The signed sum is −4GM/b and its magnitude is 4GM/b when GM ≥ 0, in units *c* = 1. [Point-mass proof](CMBLean/PointMass.lean)
2. **Convergence.** For positive b the derivative of z/√(b²+z²) is the nonnegative density b²/(b²+z²)^(3/2). The primitive tends to +1 and −1 at the two ends. The integrals of the norm over expanding intervals tend to 2, which establishes absolute integrability. The whole-line fundamental theorem then gives the integral. Scaling by GM/b permits either sign of GM.
3. **Signs.** The gradient of the curvature potential is the negative of the acceleration-potential gradient by the stated no-stress specialisation. The minus sign in (52) and plus sign in (62) therefore add the inward components. No ray through the mass is included.
4. **Claim coverage.** C3 uses the first-order scalar conformal comparison and the T13 domain for potential recovery. C4 retains the emitter term and the distance to each source. The point-mass calculation checks the normalisation in a weak field along a straight ray. T11 supplies the spatial connection, T12 the longitudinal cancellation and T13 the potential identification on an injective domain. T14 proves the individual efficiency with the intrinsic direction derivative and assumes absolute integrability for the source exchange. T15 supplies the common normalisation check. The statistical power and observation-map classifications remain outside C3 and C4.
5. **Independent checks.** Composite Simpson quadrature after z = b tan(t), with 4096 subintervals, G in {−1,1,2}, M in {0,0.5,3} and b in {0.25,1,3,12}. Maximum absolute error against 2GM/b across 36 cases was below 7 × 10⁻¹⁴.
6. **Evidence.** Both theorem maps, the printed declarations, the audit and the axiom reports contain the same 479 names without duplicates. All theorem rows retain the frozen manuscript digest. The pinned build checked 479 exports. All 475 earlier printed types and transitive axiom sets match v1.5.4. T00–T16 are certified, covering 17 of 21 groups and claims C1–C4 within their stated hypotheses. [Verification](evidence/point-mass/verification.json) [Pinned run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49129139595)

# Source-distance efficiency at v1.5.4

1. **Statement.** For a source at distance *s*, a change of direction at *r* contributes with displacement weight s−r and angular weight (s−r)/s. The primary signal also contains the intrinsic directional derivative at the emitter. Its coefficient is $`-\Delta e_\perp(s)`$ with the convention $`\Delta e_\perp(0)=0`$. [Line-of-sight proof](CMBLean/LineOfSight.lean)
2. **Emission.** In (54) the two derivative slots are evaluated on the same differentiable sky curve. For a unit-sky curve the velocity is tangent. At fixed emission position the second term is independent of the displacement. The primary-emission integral in (55) holds for fixed endpoint covectors. It makes no model for secondary emissivity.
3. **Endpoints.** The derivative of the force primitive is −F. The product rule for the angular covector paired with that primitive gives (68). The observer contribution vanishes. For (69) the product of the remaining distance and the accumulated deflection vanishes at both ends. A continuous extension by clamping is eliminated on the whole segment.
4. **Scope.** The scalar Born force is $`\nabla_\perp(\Phi_A-\Phi_H)`$ on the T13 domain. In (87) the angular derivative supplies a factor *r* at *r* > 0. For distributed sources the exchange of integration order requires absolute integrability of the weighted field on $`0<r\leq s\leq s_{\max}`$. The local force uses the T12 screen derivative with spatial streaming moved across the equation. The linear transverse gradient and the relation between acceleration and its scalar potential are supplied. The identification of the curvature potential uses T13. No angular differentiation through the radial integral at the observer is assumed.
5. **Independent checks.** Exact rational checks with F(r)=r^n, G(r)=r^m, n=0,…,5, m=0,…,4 and s=1,…,5. All 150 endpoint identities agree and all fail with the emitter sign reversed. Both integration orders agree for all 150 triangles with weight s^m. Replacing the source distance by 5 changes the efficiency in all 24 distinct cases with s<5.
6. **Evidence.** The pinned build checked 475 exports. All 463 earlier printed types and transitive axiom sets match v1.5.3. T14 brings the total to 16 of 21 certified groups. C3 and C4 still require T15. [Verification](evidence/line-of-sight/verification.json) [Pinned run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49127627994)

# Scalar curvature potential at v1.5.3

1. **Statement.** The irrotational Gauss and shear equations give (66) with the quadratic shear term retained. In the shear-free scalar sector, (63) and (64) then give $`D_{\langle a}D_{b\rangle}(\Phi_C-\Phi_H)=0`$. Equation (67) identifies the potentials on an injective domain, including each nonzero flat Fourier mode. [Curvature proof](CMBLean/CurvaturePotential.lean)
2. **Inputs.** The two named equations take PSTF components in an orthonormal rest triad. The acceleration gradient and acceleration square cancel before imposing zero shear. Neither the Gauss equation nor the shear evolution law is derived from a metric here.
3. **Signs and order.** The signs in (66) are +π/2, −Θσ/3 and +PSTF(σσᵀ). Under σ ↦ εσ the last term scales as ε². A supplied linear sector projection gives (E1) at first order with H = Θ/3. This step supplies no tensor projection or tensor conformal ansatz.
4. **Domain.** The second relation in (64) and (63) have the same minus sign. Differentiating a real plane wave twice gives the negative of its value times the PSTF wavevector dyad. The squared norm of the dyad after projection is 2|q|⁴/3. Injectivity concerns the mode amplitude for a fixed nonzero wavevector. On a flat patch $`a+v_i x^i+k|x|^2`$ has vanishing PSTF Hessian and ordinary Hessian trace 6k. The PSTF equation alone therefore leaves the isotropic part undetermined. No boundary condition is imposed to remove these modes. The exhibited family suffices to refute unrestricted uniqueness. Completeness of the kernel is outside this result.
5. **Independent checks.** Exact rational elimination on 2187 component assignments with seven inputs in {−1,0,1}. Omitting the quadratic term fails 1458 cases. The squared PSTF symbol norm equals 2|q|⁴/3 on the integer cube [−2,2]³, positive for its 124 nonzero vectors.
6. **Evidence.** The pinned build checked 463 exports. All 452 earlier printed types and transitive axiom sets match v1.5.2. T13 brings the total to 15 of 21 certified groups. C3 still requires T15. [Verification](evidence/curvature-potential/verification.json) [Pinned run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49110538774)

# Conformal normalisation at v1.5.2

1. **Statement.** Equation (70) absorbs the longitudinal part of (61) into the derivative of the multipole normalisation. One common brightness mode on corresponding unit skies. Use a reference orthonormal triad and differentiable potential and coefficient along a ray. The potential rate is the sum of its temporal and directional derivatives. Assume a symmetric metric-compatible temporal comparison and the spatial hypotheses of T11. [Lean proof](CMBLean/ConformalNormalisation.lean)
2. **Basis and coefficients.** Identify upper tensors on test covectors using the reference metric. Multiplying the metric by exp(2Φ) preserves the kernel of the upper trace at rank two and above. At ranks zero and one the PSTF projector is the identity. The rescaled direction is unit for this metric. The T01 angular basis is homogeneous of degree ℓ, so its factor is exp(−ℓΦ). Equality of one mode on corresponding unit spheres extends to arbitrary vectors by homogeneity. Injectivity of the symmetric diagonal fixes the lower coefficient factor exp(+ℓΦ). The argument includes rank zero.
3. **Index sign.** Differentiating the lower coefficient along the ray produces a positive ℓ times the potential rate. Each inverse metric contributes exp(−2Φ). Raising all indices reverses the exponent to −ℓΦ. Differentiating this raised tensor and contracting in reference units gives the reference component derivative minus ℓ times the potential rate acting on that mode.
4. **Temporal and spatial transport.** For a nonrotating comparison, temporal metric compatibility makes the temporal action scalar with rate τ. The sum over its upper slots gives +ℓτ. T11 gives the spatial contribution +ℓ(e·g) and the screen derivative. The ray rate τ + e·g removes both scalar terms. The proof compares the full conformal correction with the reference ray derivative at the event. Common background connection terms can be added to both sides. A relative frame rotation would require a separate angular action.
5. **Transverse term.** Holding the gradient covector fixed, the physical inverse metric gives weight −2 to its vector representative. Projection with the physical metric and unit direction preserves that weight. Differentiating the equal-mode identity supplies weight +1. The resultant factor is exp(−Φ). Scaling both Φ and its gradient from zero therefore leaves the same first variation of the angular operator, with the reference mode fixed.
6. **Checks and scope.** With direction (2,3,6)/7 and scale 3/2, sum every slot on trace-free tensors built from the real and imaginary parts of powers of x+iy and y+iz. Differentiate a linearly varying reference coefficient with temporal, longitudinal, transverse and mixed rates. The combined transport and the exact screen weight agree in 24 rational cases at ranks zero to five. Using the lower coefficient derivative in the upper-index equation fails all 15 positive-rank cases with nonzero ray rate. Projecting out the spatial longitudinal term before the cancellation fails all 10 positive-rank cases with nonzero directional rate. Symbolic first variations agree at ranks zero to eight. The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49106375769) checked 452 exports at `4ed6d6a99f64ad1256079dadeea4c6b4b00b1051`. All 437 previous printed types and transitive axiom sets match v1.5.1. T13 and T15 remain open for C3. [Verification](evidence/conformal-normalisation/verification.json)

# Conformal spatial connection at v1.5.1

1. **Statement.** The contribution from the difference of spatial connections to free streaming in the scalar conformal sector is the ambient directional derivative in (61) for each PSTF brightness multipole. At a fixed event use a common directional component derivative and transpose connection matrices on test slots. Assume torsion-free symmetry and first-order conformal metric compatibility for g = D Φ_C. Contract in an orthonormal triad with a unit sky direction and a PSTF source at each rank. [Lean proof](CMBLean/ConformalConnection.lean)
2. **Indices and signs.** In (57) each contravariant index contributes a positive term. The common component derivative cancels on subtraction. Expanding the changed test slot in the triad gives the sum over the replacement index. Cyclic permutation of the metric compatibility equations and symmetry in the two lower slots give (58). Contracting (58) with the direction gives (59). Transposition interchanges the direction and gradient in the outer products when acting on tests.
3. **Angular contraction.** Symmetrisation against the PSTF angular basis makes the slot contributions equal. Single contraction gives the factor ℓ/(2ℓ−1). Raising the angular factor in the negative term cancels the direct product proportional to the longitudinal component of the gradient. The remaining projected metric insertion gives (ℓ−1)/(2ℓ−1). Counting all ℓ slots gives exactly the two coefficients of (60).
4. **Ranks and derivative.** Contracting the source once with the gradient gives a symmetric trace-free tensor of rank ℓ−1. Its diagonal is homogeneous of that degree. T02 applied radially equates the two pairings in (60) for ℓ ≥ 2. The coefficients sum to ℓ, giving the unit coefficient of the ambient derivative. The scalar has no slots. The rank-one proof uses the scalar basis directly. The screen decomposition (26) still contains the term ℓ times the radial gradient component times the brightness multipole.
5. **Independent check.** Project the polynomial $(x+2y-z)^n+2(2x-3y+4z)^n$ and the angular monomial $`(e\cdot X)^n`$ onto harmonic polynomials, with $X=(x,y,z)$. For successive Laplacians multiplied by powers of X·X, start at coefficient one and divide by $-2j(2n-2j+1)$ at step *j*. Pair like monomials with the reciprocal multinomial weights. Exact rational polynomial checks in three dimensions at ranks 0 through 7. For e = (2,3,6)/7 and g equal to e, (3,−2,0) or (1,−2,5), the ambient derivative and screen split agree in all 24 cases. Both terms of (60) were evaluated separately for the 18 cases at rank at least two. The longitudinal term is nonzero in all seven positive-rank parallel tests. Reversing the transpose spoils all 14 nonparallel positive-rank tests. Direct enumeration of all tensor components and slot replacements also agrees in the 18 cases through rank five, with equal paired contributions from each occupied slot.
6. **Evidence and scope.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49100073636) checked 437 exports at `bf019683af97a1e7bc028495a5387675714a6131`. The 425 previous printed types and transitive axiom sets match v1.5.0. T11 is certified. T12 must establish the cancellation in (70) after lowering indices and combining temporal and spatial transport. T13 and T15 also remain open for C3. [Verification](evidence/conformal-connection/verification.json)

# Fixed-endpoint frame covariance at v1.5.0

1. **Statement.** For a fixed physical emitter and receiver, every intermediate observer recovers the same null momentum from the measured energy and direction. The scalar arrival value is the emitted value plus the integral of the prescribed source along the selected ray. Brightness, temperature and all well-defined multipoles therefore agree in the receiver’s basis. [Endpoint proof](CMBLean/FixedEndpoint.lean) The exact comparison in §VI B follows the same photon through each change of direction label. The retained-order expansions (73)–(75) have their separate T09 hypotheses.
2. **Physical endpoints.** For a null momentum, a symmetric pairing, a unit observer and positive measured energy, the reconstructed momentum is the input and the direction is unit and spatial. Induction gives exact composition for any finite list. The list may vary along the ray. The physical emitter and receiver can have different velocities. Their measured energies and directions enter at their respective events.
3. **Scalar transport.** Each solution supplies its own distribution, emitter condition and derivative along the selected characteristic. Momentum reconstruction removes the intermediate observers from the derivative. The fundamental theorem of calculus gives the same terminal value for a common prescribed integrable scalar source, including collisionless propagation. Existence of the solutions and selection of the same ray at a caustic are inputs. A collision law coupled to an unknown sky requires its own well-posedness argument.
4. **Observables.** At each unit direction and positive energy the arrival result identifies the receiver distributions. The third moments agree by integral congruence. Nonnegative temperatures follow by injectivity of the fourth power for a common positive radiation constant. A common sphere test gives every multipole, including the mean. Physical use requires convergent integrals. Changing the physical receiver changes the label and Doppler factor as in T06–T07.
5. **Transport and hierarchy.** A local phase curve represents the incoming scalar history near reception after a shift of affine parameter. Differentiation supplies the microscopic input of T00. The chart restriction represents the first distribution, whose brightness equals the second on the sphere. For a finite expansion of the second sky, the T01 pairing and T02 derivative convert the first chart’s angular term into a finite sum. T03 reduces the acceleration, shear and rotation terms at rank two and above. Antisymmetry removes the longitudinal rotation contraction. The transverse rotation term preserves rank. The monopole derivative vanishes and the dipole uses (26) directly. An infinite derivative series requires T02’s convergence hypotheses. [Hierarchy proof](CMBLean/ReceiverHierarchy.lean)
6. **Checks and scope.** In a time-dependent frame, 120 exact photon reconstructions and 48 third energy moments with zero or nonzero source agreed. At ranks 2 through 7 the angular reductions agreed with the direct screened derivative as polynomials modulo the unit-sphere relation. Both frozen hashes, 146 labels and 101 equations passed the intake check. The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49071857433) reproduced 408 prior theorem types and axiom sets and checked 17 new theorems. The recorded commits for T06–T09 and T16 matched their successful builds. T06–T10 and T16 cover C2 under their respective hypotheses. C8 still needs T20. [Verification](evidence/fixed-endpoint/verification.json)

# Multipole relabelling at v1.4.3

1. **Statement.** At the order retained in (73), the common label shifts the dipole by $`-v_a`$ and preserves all higher multipoles. Undoing the change of argument adds $`v_\perp^a\partial_{e^a}\tau`$. For a finite PSTF sky, the lower and upper neighbours in (75) have coefficients $`-(\ell-1)`$ and $`(\ell+1)(\ell+2)/(2\ell+3)`$ for ℓ ≥ 2. At rank one the quadrupole contraction has coefficient 6/5. [Relabelling proof](CMBLean/MultipoleRelabelling.lean)
2. **Temperature and direction.** Write $`d=v_a e^a`$ and let ρ be the derivative of the original to boosted reference-temperature ratio at zero tilt. T06 gives the direction tangent $`-v_\perp`$ in the original rest components. T07 gives the common-label derivative $`-d-d\tau+\rho(1+\tau)`$ from the bolometric integral for corresponding directions. The reference derivative is an input. The modulation and reference correction carry no angular derivative and are omitted only at the order of (73).
3. **Sign.** For a jointly differentiable sky evaluated along the moving label, the derivative of the argument contributes $`-v_\perp^a\partial_{e^a}\tau`$. Solving for the derivative at fixed argument gives the positive angular term in (75). This is a local derivative at zero tilt.
4. **Ranks and normalisation.** The vector reduction from T03 enters through the [acceleration tests](CMBLean/AccelerationHierarchy.lean) with radial weight zero and derivative weight one. For a source of rank *n* the two targets have ranks *n* + 1 and *n* − 1. Orthogonality eliminates all other terms before summation. Testing with an arbitrary PSTF tensor and dividing by the target sphere normalisation gives the tensor pairing. The constant monopole differentiates to zero. Missing neighbours contribute zero, including at finite cutoffs.
5. **Independent checks.** Exact sphere moments reproduced 396 angular projections and 396 Doppler projections for four skies at target ranks 1–9. Sixteen separate inverse-boost examples reproduced the common-label and fixed-label derivatives with a varying reference ratio. The projection checks used harmonic projections of Cartesian monomials, including a sparse sky, an isolated quadrupole and a constant sky. The expected pairings came from polynomial coefficients and the integrals from isotropic monomial moments.
6. **Evidence and limits.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49016927040) checked seven new theorems and reproduced all 401 prior printed types and transitive axiom sets. The frozen intake passed both hash checks and the checks of 146 labels and 101 equations. Infinite skies require T02’s convergence hypotheses. T10 remains open. [Verification](evidence/multipole-relabelling/verification.json)

# Moving-screen rate at v1.4.2

1. **Statement.** At first order about FLRW, differentiating the two direction equations (D3) on the original screen gives $`P(\nabla_u v+\nabla_e v+Hv)`$. The variation of the observer projector contributes −EH Pv before division by −E. The acceleration, shear and vorticity terms in (8) give the same rate independently. [Lean proof](CMBLean/MovingScreen.lean)
2. **Ray and observers.** First variation in a common frame through FLRW, with one differentiable photon family, a common base observer gradient and the direction equations (D3). The independent kinematic calculation takes the three variations in (8) as inputs. In the identified frame, the differences of the first observer and gradient variations represent the spatial tilt and its covariant gradient. The algebra allows arbitrary differences, so it applies in particular to a spatial tilt. Existence of a congruence realising the data is an input.
3. **Projector.** The derivative of inverse energy along the affine ray is H at the FLRW member. Hence the background direction derivative is Hp − EH e = EH u and its contraction with u is −EH, as in (D4). In the variation of the observer projector the term proportional to u vanishes on the original screen. The free observer slot supplies −EH Pv. Equation (76), differentiated at fixed screen, supplies the projected tilt derivative alone.
4. **Subtraction and order.** The common variation of momentum cancels. The derivative of the inverse-energy rate multiplies the original photon and the energy variation multiplies the zero background screen rate. This leaves (9) and (D5) after division by −E. Products of the tilt with first-order acceleration, shear or expansion perturbations are beyond this derivative. Retaining them requires the finite family.
5. **Independent calculation.** With L the spatial gradient of v, the shear contributes the symmetric part of L applied to e, less the trace term. The signed curl contributes the antisymmetric part. The trace is longitudinal, so projection leaves L e on the screen. The acceleration variation adds the time derivative and Hv. Rest components intertwine the two screen representations. Sixteen exact rational examples with varying null momentum and normalized observers, including longitudinal, transverse, mixed and zero relative tilts. Both the projector term and the kinematic reduction agree with the direct derivative.
6. **Evidence.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49012485402) checked 401 exports, including eight new theorems. The previous 393 printed types and axiom sets agree with v1.4.1. The frozen intake passed both hash checks and the checks of 146 labels and 101 equations. T09 and T10 remain open. [Verification](evidence/moving-screen/verification.json)

# Bolometric boost at v1.4.1

1. **Statement.** For a fixed event and corresponding photon directions, the Doppler factor $`\mathcal D=\gamma(1-v_a e^a)`$ is positive and independent of energy. The scalar distribution gives $`\widetilde\Pi(\widetilde e)=\mathcal D^4\Pi(e)`$ and hence $`\widetilde T(\widetilde e)=\mathcal D T(e)`$ for nonnegative bolometric temperatures. The ratio in (14) also carries the factor $`T_R/\widetilde T_R`$. [Lean proof](CMBLean/BrightnessBoost.lean)
2. **Direction and energy.** Applying T06 to the unit-energy photon gives a positive Doppler factor and the corresponding boosted direction. Scaling the reconstructed momentum establishes a common ray for the entire energy integral. Each observer samples the same scalar distribution at the same momentum.
3. **Measure and convergence.** At fixed direction the integrand has weight E³ on positive energies. A positive linear change of variables preserves integrability of the weighted distribution and gives the fourth power, including the Jacobian. The integral identity holds for signed distributions with integrable third moment, so it includes the nonnegative physical case.
4. **Temperature and normalization.** The direction-dependent bolometric definition uses the same positive constant in both frames. Injectivity of the fourth power on nonnegative temperatures yields the temperature transformation. The reference temperatures in (14) are positive inputs. Relating their values to angular averages in the two frames would require the corresponding sky integrals. Equation (73) is a retained-order statement.
5. **Independent check.** In 20 exact Minkowski configurations, direct integrations of the anisotropic distribution (1+p₁²+2p₂²) exp(−p⁰) reproduced the brightness factor and its fourth root. The frozen intake check reproduced both hashes, 146 labels and 101 numbered equations.
6. **Coverage.** The pinned build checked 393 exports. All 388 earlier printed types and transitive axiom sets match v1.4.0. T07 is certified. C2 remains open for T08–T10. [Verification](evidence/brightness-boost/verification.json) [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49009009951)

# Pointwise photon frame map at v1.4.0

1. **Statement.** At one event, a subluminal spatial tilt gives a future unit observer ũ = γ(u+v). The photon has measured energy Ẽ = γE(1−v·e) > 0 and unit spatial direction ẽ = p/Ẽ−ũ. Both observers reconstruct the same null momentum. Along v(t)=tw, the derivatives at zero tilt are −E(w·e) and −w+(w·e)(u+e), as in (D1)–(D2). [Lean proof](CMBLean/PhotonBoost.lean)
2. **Metric and domain.** At the event the spacetime pairing is a symmetric continuous bilinear form with signature convention (−,+,+,+). The finite split assumes a unit timelike u, nonnegativity on its spatial complement, spatial unit e, positive E and subluminal spatial v. Normalization of the boosted observer follows from γ²(1−v²)=1. Its negative pairing with u fixes its time orientation.
3. **Energy and direction.** The energy comes from the metric contraction −g(p,ũ). Applying rest-space nonnegativity to v−e gives v·e<1. The incoming decomposition makes p null. The existing photon_direction_split then proves orthogonality, unit length and exact reconstruction in the second frame.
4. **First variation.** Along v(t)=tw, γ has zero derivative at t=0. Differentiate the measured energy and p/Ẽ−ũ at fixed p. The full spacetime direction variation includes the (w·e)u component required by the change of rest space.
5. **Independent check.** Twenty exact Minkowski configurations covered zero, parallel, antiparallel, transverse and oblique boosts, including speed 99/100. The finite contractions, normalization, positive energy, reconstruction and both zero-tilt derivatives matched. The frozen archive and TeX hashes, 146 labels and 101 numbered equations passed intake verification.
6. **Coverage.** The pinned build checked 388 exports. All 384 earlier printed types and transitive axiom sets match v1.3.58. T06 is certified for the pointwise photon map. C2 remains open for T07–T10. [Verification](evidence/photon-boost/verification.json) The fourth-power brightness law, moving-screen variation, multipole relabelling and fixed-endpoint transport remain in T07–T10. [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/48573274859)

# Aligned residuals and C1 coverage at v1.3.58

1. **Statement.** For common target ranks ℓ≥4, the shifted Newtonian residual in (83) tends to 1 and the shifted CDM residual in (84) tends to 3/4. The CDM preserving term (85) supplies the remaining 1/4. At finite rank the signed coefficient difference is

```math
R_N-R_C-P_\ell = \frac{-4(2\ell^2+2\ell-3)}{(2\ell-3)(2\ell-1)(2\ell+3)(2\ell+5)}.
```

Multiplication by ℓ² gives the limit −1/2. [Lean proof](CMBLean/AlignedResidual.lean)
2. **Finite-rank derivation.** The proof subtracts the lower weight from the upper weight of each stencil in (81) and uses the positive denominator factors on ℓ≥4. Equation (84) includes the two shifted CDM channels. The separately proved coefficient (85) enters the CDM total once.
3. **Large-rank limits.** Partial fraction expansion reduces each remainder to affine reciprocal terms that vanish at large natural rank. The two residuals tend to 1 and 3/4, the preserving coefficient tends to 1/4, and the scaled difference tends to −1/2.
4. **Independent check.** Symbolic simplification of the coefficients reproduced (83), (84), the exact discrepancy and its scaled limit. At the common lower endpoint ℓ=4 the signed difference is −148/5005.
5. **Claim coverage.** T00 supplies the local null-ray and bolometric transport bridge under its chart and integration hypotheses. T01–T03 supply the PSTF basis, angular derivative and pointwise reductions. T04–T05 supply the six Table I projections and shear sign for ℓ≥4. T16 supplies the aligned coefficient comparison (78)–(85). These cover C1 as defined in the [claim index](claim-coverage.csv). A derivative approximation to a particular sequence requires additional regularity. Fixed-endpoint covariance remains open in T06–T10.
6. **Build and provenance.** The pinned build checked 384 exports. All 379 earlier printed types and transitive axiom sets match v1.3.57. T00–T05 and T16 cover C1 under their stated hypotheses. Seven primary claims remain open. [Verification](evidence/aligned-residual/verification.json) The frozen archive and TeX hashes, 146 source labels and 101 numbered equations were verified. [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/48539976220)

# Aligned finite-difference stencils at v1.3.57

1. **Statement.** For a common target ℓ≥4, Eq. (82) splits each aligned stencil into a centred first difference, a central amplitude and a centred second difference. The coefficient of the second difference is (c₊−c₋)/2. The CDM term (85) remains a separate multiple of fℓ. For stencil widths two and four, respectively, width times the first-difference weight divided by ℓ tends to one in both threadings. [Lean proof](CMBLean/AlignedStencil.lean)
2. **Hypotheses.** The two stencils share a natural target ℓ=n+4 and an arbitrary real sequence f. The physical use takes fℓ=βℓτℓ from (81).
3. **Exact split.** Expand each bracket c₊f₊−c₋f₋ about fℓ. The remainder after the centred first difference and (c₊−c₋)fℓ is exactly (c₊−c₋)(f₊−2fℓ+f₋)/2. In CDM the term (85) is carried through the split.
4. **Limits.** Factor the four rational coefficients divided by rank into affine ratios. The signed bracket uses the difference of amplitudes, so its first-difference weight is the mean of the two positive coefficients. Width times that weight divided by rank tends to one for each threading.
5. **Independent check.** Symbolic rational simplification reproduces both finite identities for independent high, central and low amplitudes and both width limits. An approximation by a common derivative requires additional control of the sequence.
6. **Evidence and scope.** The pinned build checked 379 exports. All 377 earlier printed types and transitive axiom sets match v1.3.56. T00–T05 are certified. T16 and all eight primary claims remain open. [Verification](evidence/aligned-stencil/verification.json) The finite residuals and their scaled comparison in (83)–(84) remain open.

# β-normalized aligned coefficients at v1.3.56

1. **Statement.** Equation (81) holds for an arbitrary multipole sequence, with fℓ = βℓ τℓ and βℓ the squared norm of the angular PSTF tensor. In the Newtonian threading the projected terms involve fℓ₊₁ and fℓ₋₁ for ℓ≥2. In the CDM threading they involve fℓ₊₂ and fℓ₋₂ for ℓ≥4, with the central coefficient (85) multiplying fℓ. [Lean proof](CMBLean/AlignedBeta.lean)
2. **Normalization.** Frozen Table III C5.2 gives βℓ = ℓ!/(2ℓ−1)!!. The tensor norm recurrence in (6) moves the target factor βℓ onto each incoming multipole, once per rank shift. A same-rank term already has the target normalization.
3. **Newtonian threading.** The two signed coefficients on the normalized multipoles are +(ℓ+1)(ℓ+2)/(2ℓ+3) and −ℓ(ℓ−1)/(2ℓ−1). The projected equation follows from (79) per unit acceleration.
4. **CDM threading.** The shifted terms have coefficients +(ℓ+1)(ℓ+2)(ℓ+3)/[(2ℓ+3)(2ℓ+5)] and −ℓ(ℓ−1)(ℓ−2)/[(2ℓ−1)(2ℓ−3)]. The central term is ℓ(ℓ+1)fℓ/[(2ℓ−1)(2ℓ+3)]. The projected equation follows from (80) and (85) per unit shear.
5. **Independent checks.** Normalized Legendre projections of (1−μ²)∂μ and μ(1−μ²)∂μ gave 55 Newtonian and 63 CDM comparisons, including zero channels. Targets ran from the lower bound of each theorem through ℓ=12. The factorial expression for β independently reproduced both shifted weight ratios for every tested target.
6. **Evidence and scope.** The pinned build checked 377 exports. All 375 earlier printed types and transitive axiom sets match v1.3.55. T00–T05 are certified. T16 and all eight primary claims remain open. [Verification](evidence/aligned-beta/verification.json) The sequence is arbitrary. The interpretation of the stencil on a slowly varying sequence belongs to (82).

# Aligned CDM shear at v1.3.55

1. **Statement.** For each target rank ℓ≥4, the aligned CDM shear couples the incoming ℓ+2, ℓ−2 and ℓ amplitudes to the same normalized rank-ℓ PSTF test. Per unit shear, their coefficients are (ℓ+1)²(ℓ+2)²(ℓ+3)/[(2ℓ+1)(2ℓ+3)²(2ℓ+5)], −(ℓ−2) and ℓ(ℓ+1)/[(2ℓ−1)(2ℓ+3)], respectively. The last coefficient tends to 1/4. [Lean proof](CMBLean/AlignedCDM.lean)
2. **Hypotheses.** The alignment axis and sky direction are unit vectors in the three-dimensional rest space. The projected result allows three independent amplitudes and an arbitrary rank-ℓ PSTF test tensor.
3. **Derivation.** The projected rank-two axis tensor sends e to μk−e/3, with μ the inner product of k and e. Screening removes the component along e. Multiplication of the aligned acceleration derivative by μ and use of the recurrence on both outgoing modes give the three CDM channels.
4. **Normalization and ranks.** The angular derivative uses weights (0,1). Orthogonality eliminates unequal ranks under the normalized sphere test. Eq. (80) supplies the two shifted coefficients at ℓ≥4. The finite identity in (85) holds for ℓ≥2, and its limit is taken through natural ranks.
5. **Independent check.** Exact integration of the plain-PSTF Legendre modes against the screened derivative μ(1−μ²)∂μ reproduced the coefficients for targets 4 through 10 and inputs ℓ−4 through ℓ+4, including every off-channel zero. All 63 comparisons passed.
6. **Evidence and scope.** The pinned build checked 375 exports, including six new theorems. All 369 earlier printed types and transitive axiom sets match v1.3.54. T00–T05 are certified. T16 and all eight primary claims remain open. [Verification](evidence/aligned-cdm/verification.json) The β normalization (81) and the stencil and residuals (82)–(84) remain open. [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/47479398449)

# Aligned Newtonian angular term at v1.3.54

1. **Statement.** At every target rank ℓ≥2, Eq. (79) gives the Newtonian-threading angular term per unit acceleration. The incoming ℓ+1 amplitude has coefficient (ℓ+1)²(ℓ+2)/[(2ℓ+1)(2ℓ+3)], and the ℓ−1 amplitude has coefficient −(ℓ−1). Both multiply the same normalized pairing with an arbitrary rank-ℓ PSTF test tensor. [Lean proof](CMBLean/AlignedNewtonian.lean)
2. **Hypotheses.** The axis and sky direction are unit. The normalized sphere projection allows independent amplitudes and an arbitrary PSTF test at the common target rank.
3. **Derivation.** For incoming m≥1 the screened derivative (26) gives m[m/(2m−1) Λₘ₋₁−μΛₘ]. Substituting (78) gives the lowering coefficient m²(m+1)/[(2m−1)(2m+1)] and the raising coefficient −m. Equal-rank normalization and angular orthogonality select the two incoming neighbours of ℓ.
4. **Sign and normalization.** The weights (0,1) select the angular derivative. Equation (79) factors out the common acceleration amplitude and uses the plain PSTF normalization.
5. **Reproduction.** The pinned build checked 369 exports. All 366 earlier printed types and transitive axiom sets matched v1.3.53. T00–T05 are certified. T16 and all eight primary claims remain open. [Verification](evidence/aligned-newtonian/verification.json) [Pinned run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/47426605390). The manuscript intake check reproduced both hashes, 146 labels and 101 numbered equations. Independent exact projections of (1−μ²) times the derivative of the normalized Legendre polynomial recovered the coefficients for target ranks 2 through 9.
6. **Scope.** The CDM, β-reweighting and residual results remain open in T16.

# Aligned PSTF recurrence at v1.3.53

1. **Statement.** Equation (78) holds for every positive rank m and any two unit rest-space directions. Contracting the aligned PSTF tensor with the sky tensor gives Λ₀=1 and Λ₁=μ. The coefficient of Λₘ₋₁ is m²/(4m²−1), giving Λ₂=μ²−1/3 at m=1. [Lean proof](CMBLean/AlignedRecurrence.lean)
2. **Hypotheses.** Both directions are unit for the recurrence and quadrupole. The scalar and dipole formulas also hold for arbitrary directions. The orthonormal basis is indexed by Fin 3.
3. **Derivation.** Equation (27) splits the product with μ. For the raised term the projected vector insertion is adjoint to first-slot contraction; evaluating the remaining slots along the axis recovers Λₘ₊₁. Equation (7) contracts the incoming aligned tensor. Its factor m/(2m−1) multiplies m/(2m+1) from the reduction.
4. **Normalization.** The plain angular PSTF contraction fixes the scalar, dipole and quadrupole. An independent polynomial check confirmed ranks 0 through 9 against m!/(2m−1)!! times the Legendre polynomial.
5. **Reproduction.** The pinned build checked 366 exports. All 363 prior printed theorem types and transitive axiom sets were preserved. T00–T05 are certified. T16 and all eight primary claims remain open. [Verification](evidence/aligned-recurrence/verification.json) [Pinned run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/47342614521)
6. **Scope.** This proves the recursion used by both threadings. Their screened angular coefficients and the finite-rank residual still require their own proofs.

# Table I at v1.3.52

1. **Statement.** Table I is certified for every natural target rank ℓ≥4. All six projections use one rank-ℓ PSTF test tensor. Each redshift coefficient lies in [0,4]. Dividing the signed left-hand coefficients of (16) by ℓ gives limits 1, −1/2, 1, −1/4, 0 and −1 in table order. [Lean proof](CMBLean/HierarchyTable.lean)
2. **Domain.** Write ℓ=m+4 with m natural. One oriented real rest space, one orthonormal basis and one normalized sphere test cover all rows. The five incoming PSTF modes have ranks ℓ−2 through ℓ+2. Both rank-preserving channels use the same incoming tensor.
3. **Derivation.** The six angular projections specialize the previously checked acceleration, shear and vorticity projections. The radial, screened and combined tests carry the weights (4,0), (0,−1) and (4,−1). The coefficient definitions used in the estimates are those in the projection statement.
4. **Signs and bounds.** Both shifted denominators and their product are positive. The two raised channels attain the common bound 4. The mixed shear term has finite LHS coefficient 5ℓ/(2ℓ+3), giving zero slope after division by ℓ. The rotation term contributes −ℓ.
5. **Reproduction.** The pinned build checked 363 exports. All 359 prior printed types and transitive axiom sets were preserved. T00–T05 are certified. All eight primary claims remain open. [Verification](evidence/hierarchy-table/verification.json) [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/47073000551). The frozen intake check reproduced both hashes, 146 source labels and 101 numbered equations. Direct comparison with Table I, lines 921–940, and an independent symbolic simplification gave all six row sums and limits.
6. **Scope.** T04 closes for the pointwise general angular hierarchy. C1 still requires T16, where a unit spatial direction is selected and the PSTF modes are aligned.

# Oriented rotation at v1.3.51

1. **Statement.** A single incoming rank ℓ=m+2 rotation mode contributes only at rank ℓ. The formal result includes every rank in the manuscript range ℓ≥4.
2. **Hypotheses.** The angular test uses a three-dimensional oriented real inner-product rest space, its sphere area measure, an orthonormal basis, arbitrary vorticity, and input and test tensors fixed by the PSTF projector. The source split uses the orientation of the photon rest data.
3. **Derivation.** The alternating two-form in (19) sends the photon direction to a tangent vector. Its radial pairing vanishes. The screened derivative (26) and reduction (30) leave the rank-ℓ tensor. Equal-rank normalization and orthogonality evaluate the sphere tests.
4. **Sign.** The angular term enters positively on the right of (20). Its coefficient on the left of (16) is −ℓ. Independent weights (4,0), (0,−1) and (4,−1) give the redshift term, angular term and their sum.
5. **Reproduction.** The pinned build checked 359 exports. All 355 previous printed theorem types and transitive axiom sets were preserved. T00–T03 and T05 are certified. T04 and all eight primary claims remain open. [Verification](evidence/rotation-hierarchy/verification.json) [Pinned run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/47033180926)
6. **Scope.** This completes the individual Table I projections. Joint assembly and the table-wide estimates remain open in T04.

# Acceleration projections at v1.3.50

1. **Statement.** Table I rows 1 and 2 hold for every target rank ℓ≥4 and arbitrary PSTF test tensor. The first tensor is the PSTF projection of the symmetrized product with the acceleration covector. The second is the incoming tensor contracted with the acceleration vector.
2. **Hypotheses.** The local source split uses the rest-space metric pairing at a spatial photon direction. The angular identities use a three-dimensional orthonormal rest basis, arbitrary acceleration and PSTF input and test tensors. The source has rank m+1, with target m+2 or m respectively. Both parameterizations cover the Table I range.
3. **Derivation.** Equation (20) supplies the radial product and screened angular derivative. Equation (27) resolves the product into two ranks. Equation (26) adds the single contraction and subtracts the radial derivative. After integration, orthogonality removes the unwanted rank and equal-rank normalization identifies the surviving tensor pairing.
4. **Signs and weights.** Transposing the acceleration terms of (20) gives weights (4,−1) on the left of (16). The independent tests (4,0) and (0,−1) give the two columns of the register. For ℓ≥4 the negative angular contribution in row 2 outweighs the positive redshift contribution. The sum agrees with the [earlier arithmetic pilot](CMBLean/Coefficient.lean).
5. **Reproduction.** The pinned build checked 355 exports and preserved all 347 previous theorem types and transitive axiom sets. T00–T03 and T05 are certified. T04 and all eight primary claims remain open. [Acceleration projection evidence](evidence/acceleration-hierarchy/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/46877560357)
6. **Scope.** The five acceleration theorems and three shared sphere-test lemmas establish the two acceleration projections. The [earlier shear proofs](evidence/shear-double-mixed/verification.json) supply rows 3–5. Closing T04 still requires row 6 and the table-wide estimates.

## Table I row register

The entries are the frozen left-hand coefficients for target rank ℓ ≥ 4 from lines 921–940. Here $`c_2=(\ell+1)(\ell+2)/[(2\ell+3)(2\ell+5)]`$. The last column describes the Lean projection evidence. The table-wide projections, bounds and limits are certified in [T04](evidence/hierarchy-table/verification.json).

| Row | Source rank and channel | Redshift | Aberration | Sum on LHS | Projection at v1.3.51 |
|---|---|---|---|---|---|
| 1 | ℓ − 1, acceleration | 4 | ℓ − 1 | ℓ + 3 | Derived. [Acceleration projection evidence](evidence/acceleration-hierarchy/verification.json) |
| 2 | ℓ + 1, acceleration contraction | $`4(\ell+1)/(2\ell+3)`$ | $`-(\ell+1)(\ell+2)/(2\ell+3)`$ | $`-(\ell+1)(\ell-2)/(2\ell+3)`$ | Derived. [Acceleration projection evidence](evidence/acceleration-hierarchy/verification.json) |
| 3 | ℓ − 2, shear PSTF product | 4 | ℓ − 2 | ℓ + 2 | Derived, transposition and signed limit certified in [T05](evidence/shear-top-hierarchy/verification.json) |
| 4 | ℓ + 2, shear double contraction | 4c₂ | $`-(\ell+3)c_2`$ | $`-(\ell-1)c_2`$ | Derived. [Shear projection evidence](evidence/shear-double-mixed/verification.json) |
| 5 | ℓ, mixed PSTF shear | $`8\ell/(2\ell+3)`$ | $`-3\ell/(2\ell+3)`$ | $`5\ell/(2\ell+3)`$ | Derived. [Shear projection evidence](evidence/shear-double-mixed/verification.json) |
| 6 | ℓ, oriented rotation | 0 | −ℓ | −ℓ | Derived. [Rotation evidence](evidence/rotation-hierarchy/verification.json) |

Row 5 combines two bounded contributions. Row 4 retains both denominator factors of the double contraction. All six rows have angular projection proofs. The common-rank theorem assembles these projections and supplies the table-wide estimates. T16 remains open for C1.

# Double and mixed shear projections at v1.3.49

1. **Statement.** Table I rows 4 and 5 are derived against every rank-ℓ PSTF test tensor, with independent tests for the redshift term, the aberration term and their sum on the left of (16).
2. **Hypotheses.** The pointwise real rest space has an orthonormal basis indexed by Fin 3. The input mode, shear and test tensor are fixed by the PSTF projector. Row 4 is proved for target rank m and row 5 for target rank m+2, covering the manuscript domain ℓ≥4 in both cases.
3. **Derivation.** The general weighted shear source is expanded via (28), (29) and the screened derivative. Sphere orthogonality removes the two unwanted ranks in each test. Equal-rank pairing identifies the surviving tensor. The tensor identities for the double and mixed contractions are in [ShearContraction.lean](CMBLean/ShearContraction.lean).
4. **Normalisation and sign.** The sphere integral is divided by Δℓ. The weights on the product and screened derivative are (4,0), (0,−1) and (4,−1) for the three LHS tests. The row register gives the resulting coefficients in the manuscript convention.
5. **Reproduction.** The pinned build checked 347 exports. All 343 earlier types and transitive axiom sets were preserved. T00–T03 and T05 are certified. T04 and all eight primary claims remain open. [Shear projection evidence](evidence/shear-double-mixed/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/46827912978)
6. **Scope.** These results complete the shear projections in T04. Row 3 and its signed large-rank limit retain their [v1.3.48 evidence](evidence/shear-top-hierarchy/verification.json). The acceleration and rotation channels and the outstanding bounds and limits require separate proofs.

# Repository and manuscript fidelity audit at v1.3.48

The accepted checkpoint is [c2fd5da](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/c2fd5da7f227dd39a15d5637a82a0aff661d4ac9). Five groups are certified under their recorded hypotheses: T00–T03 and T05. T04 has one fully derived Table I row. All eight primary claims remain open.

| Audit question | Finding and disposition |
|---|---|
| Do the two manuscript indices reproduce the intake? | Both the ZIP and inner TeX match their recorded SHA-256 digests. Seven multi-line equations had lost part of their display: (20), (48), (68), (75), (77), (82) and (D4). The inventory now includes every source row, including the streaming and redshift terms of (20) and both frame cases of (77). All 101 equation bodies were compared with the frozen TeX. |
| Can a reader locate the source? | All 143 original indexed labels occur at their recorded source lines. Three previously unindexed figure labels now have separate source-order entries. The nine unlabelled equation numbers follow from sequential source order. Printed pages retain the original compilation's pagination. This audit checked the TeX, without retypesetting the PDF. [Source guide and replay command](SOURCE-RECOVERY.md) |
| Do the registered exports link to the proof evidence? | The JSON and CSV theorem maps agree on all 343 rows. Every declaration was located in its recorded Lean module (54 modules), in the printed audit and in the reported axioms. Each row's frozen source digest, equation label and number agree with the intake index. Each of its referenced axiom entries across 28 report files agrees with the accepted build. All 339 prior printed types and axiom sets are preserved. [Theorem map](theorem-map.json) · [Accepted build evidence](evidence/shear-top-hierarchy/verification.json) |
| Can the historical certificate evidence be followed? | Of 24 verification records, 21 identify a successful Actions run at the recorded proof head. Three older local Linux runs have a matching repository commit file, successful retained build log and zero exit codes for the recorded checks. These are the [shear contraction](evidence/shear-contraction/verification.json), [longitudinal shear](evidence/shear-longitudinal/verification.json) and [joint angular reductions](evidence/angular-reductions/verification.json). Their scope statements describe the original checkpoints. |
| Are the contract and claim links sufficiently precise? | All 21 groups now link to their individual contract sections. Their index includes the manuscript's supporting anchors, the evidence for each certified group and partial evidence for T04 and T18. T15 also points to the point-mass figure. T19 points to the unnumbered variance paragraph. T20 now includes §V H and Appendix G as well as the Appendix E tensor comparison. T03 contributes to both C1 and C8. T18 proves finite quartic identities for C6; circle moments, ensemble assumptions and remainder estimates remain open. [Group index](certificate-groups.csv) · [Claim index](claim-coverage.csv) |
| Does the startup sequence lead to the next proof? | The current handoff gives the two remaining shear projections, their source ranks and acceptance conditions. The v1.3.25 design history and v1.3.24 forecast are marked as historical. A contract reference to an absent recovery directory was removed. [Current handoff](NEXT.md) |

# T05 closure review at v1.3.48

1. **Statement.** For every target rank ℓ≥4, shear acting on an arbitrary rank-(ℓ−2) PSTF brightness mode gives the coefficient +(ℓ+2) on the left of (16) and −(ℓ+2) on the right. The signed right-hand coefficient divided by ℓ tends to −1, as required by (22).
2. **Hypotheses.** The rest space admits a real orthonormal basis indexed by Fin 3. Shear, incoming mode and arbitrary test tensor are fixed by the PSTF projection. Writing ℓ=m+4 covers all ranks required by Table I.
3. **Derivation.** The source split isolates the two shear terms of (20). The normalized sphere test uses (28) and (29) and the screened derivative. Orthogonality removes the two lower ranks. Equal-rank pairing leaves the PSTF projection of the symmetric product of shear and the incoming mode.
4. **Normalisation and sign.** The integration measure is sphereArea and the divisor is skyDelta ℓ. Redshift and angular weights (4,−1) give 4+(ℓ−2) on the left. Transposing both gives its negative on the right. The leading coefficient is the limit of that signed number divided by ℓ.
5. **Reproduction.** [Verification](evidence/shear-top-hierarchy/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45998604742). All 343 exported types and axiom reports were inspected. All 339 previous entries agree with the T00 acceptance record. The only reported foundational axioms are Classical.choice, Quot.sound and propext.
6. **Scope.** T05 and T04 row 3 are accepted. T04 and C1 remain open. The sign theorem concerns the frozen manuscript and does not adjudicate historical priority or wording.

# T00 closure review at v1.3.47

1. **Statement.** At one event and direction the Fréchet derivative of the bolometric moment evaluated on the observer and spatial streaming lifts gives the left-hand side of (20). The right-hand side has redshift −4QΠ, positive screened angular advection, and the collision moment. The target signs were checked against page 6 of the frozen v1.1.6 manuscript.
2. **Hypotheses.** There is an affine ray for each positive energy with the same central observer, metric and direction. A chart represents horizontal motion and angular change by the supplied lifts and path tangent. The distribution has a total phase-space derivative and obeys its scalar collision law along each path. Weighted local measurability, an integrable local Lipschitz envelope, weighted energy and collision integrability, and both endpoint limits are explicit.
3. **Derivation.** The velocity theorem uses the proved null split, energy rate (17) and projected direction rate (18) with the oriented force (19). The chain rule gives the streaming identity for each ray. Multiplication by the square of the photon energy and integration produce the brightness weights. The proved positive-energy integration by parts gives the factor −4. Dominated differentiation identifies the actual chart derivative of the same brightness integral on all three lifts.
4. **Normalisation and orientation.** The source here is the affine derivative of the distribution. Its brightness moment has weight E²; equivalently the per-unit-energy-normalised source $`C_{\rm aff}/E`$ carries the brightness weight E³. Moving the negative angular velocity to the right gives the positive aberration term. The oriented raising and signed basis check are retained in the [direction-rate evidence](evidence/photon-direction-rate/verification.json).
5. **Reproducibility.** [Verification](evidence/brightness-liouville/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45990995454). The 339 source exports match their printed types, theorem maps and axiom reports. All 336 previous printed types and transitive axiom reports were preserved.
6. **Scope and decision.** T00 is certified for the specified local, metric-compatible affine-ray and chart hypotheses. The [bolometric identity](evidence/bolometric-energy/verification.json), [energy rate](evidence/photon-energy-rate/verification.json) and [direction rate](evidence/photon-direction-rate/verification.json) discharge the preceding obligations. The collision physics is supplied. Table I, the remaining C1 groups and the global existence of a transport solution are outside this result.

# Equations (18) and (19) review at v1.3.46

1. **Statement.** Along the ray, the constructed photon direction has a component derivative. Adding the along-ray connection and projecting gives the screened rate in (18). The vector inside the screen is built from the three terms in (19).
2. **Hypotheses.** The metric-compatible affine ray and threading satisfy the hypotheses of (17). At the event a surjective linear rest-component map annihilates the observer and pulls the rest inner product back to $`g+u^\flat\otimes u^\flat`$. The lower shear and rotation forms agree with their spatial components on every pair of slots.
3. **Proof.** Differentiating reciprocal energy with (17) gives $`d(1/E)/d\lambda=\Theta/3+A\cdot e+\sigma(e,e)`$. The product rule for p/E−u and affine transport give the full covariant derivative. Raising the free index of (1) gives the projected observer gradient. The isotropic expansion cancels, leaving the radial subtraction in the screen projector.
4. **Fidelity.** The existing T03 raised action pairs with *y* as $`\varepsilon(y,e,\omega)`$. Its radial contraction vanishes. For e = b₁ and $`\omega=b_2`$ in a positive orthonormal frame, its contribution to (18) has b₀-component −E. This distinguishes the two index orders at positive photon energy.
5. **Reproducibility.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45957878491) checked 336 exports. All 332 previous types and transitive axiom reports were preserved. [Verification](evidence/photon-direction-rate/verification.json)
6. **Scope.** Projection is applied to the covariant derivative at the event. The rest frame and lower-index component identifications are supplied. The result establishes the two kinematic rates together with v1.3.45; the distribution-level transport and differentiation through the integral in (20) remain open.

# Equation (17) review at v1.3.45

1. **Statement.** The conclusion is the affine-parameter derivative of the function −g(p,u), with the direction defined by p/E−u.
2. **Hypotheses.** The metric and field components have derivatives along the ray. Metric compatibility holds for every pair of frame vectors, the photon has zero covariant acceleration, and the observer gradient satisfies (1) in both free slots. The photon is null with positive measured energy and the observer is unit timelike.
3. **Proof.** Two applications of the bilinear differentiation rule produce the metric and field derivatives. Metric compatibility combines the frame terms into covariant derivatives. The photon derivative vanishes by affine transport. Nullity leaves the isotropic factor E², spatiality gives the acceleration and shear contractions, and skew symmetry annihilates the rotation diagonal.
4. **Fidelity.** The sign follows from $E=-g(p,u)$, the expansion enters as $`\Theta/3`$, and the general shear enters through both directional slots. Equation (17) is insensitive to the sign convention for the vorticity two-form. That orientation must be checked for (18).
5. **Reproducibility.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45952555782) checked all 332 exports. All 328 previous printed types and axiom reports were preserved. [Verification](evidence/photon-energy-rate/verification.json)
6. **Scope.** This is a local-frame proof along a given ray. The hypotheses supply differentiable component data, metric compatibility and the threading decomposition. The theorem requires only the metric properties used by its contraction. A global construction of null geodesics from spacetime data is outside this statement. The projected direction rate and brightness transport remain open.

# T02 closure review at v1.3.43

1. **Statement.** Equation (25) follows from symmetric diagonal differentiation and STF contraction. Applying the screen subtracts the radial Euler term. The finite sky identity includes the constant monopole.
2. **Hypotheses.** On an open ball in a proper real normed parameter space, the sphere parametrisation has a specified derivative, the mode values are summable at the centre, and finite derivative sums converge locally uniformly in operator norm. The evaluation velocity maps to the screened direction.
3. **Proof.** Uniform control on compact subballs propagates summability from the centre by the mean-value theorem. Differentiating the limit and evaluating it on a velocity gives the sum of the rankwise screened contractions.
4. **Fidelity.** The printed form of (26) subtracts separately summed series. Summability of the radial correction gives the missing convergence of the insertion series. The proof retains this extra hypothesis.
5. **Reproducibility.** The [pinned run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/44964180784) checked 326 declarations. All 323 previous types agree modulo whitespace, and the reported transitive axioms satisfy the repository policy.
6. **Scope.** The infinite PSTF sky differentiates term by term on a sphere parameter patch when the mode values are summable at the centre and the derivative partial sums converge locally uniformly. With a summable radial correction, the screened derivative equals the difference of the two separately convergent sums in (26). T00 carries the physical transport and energy integration obligations.

# T01 closure review at v1.3.42

1. **Statement.** The [obligation index](evidence/harmonic-fixed-points/verification.json) matches the T01 contract to compiled types in the same pinned build. Symmetric tensors represent homogeneous polynomials uniquely. STF fixed points represent the harmonic subspace uniquely.
2. **Hypotheses.** The correspondence uses any finite real orthonormal basis. Manuscript coefficients and sphere integrals use three spatial dimensions. Directional raising and contraction use unit directions. The one-trace formula at rank two and above requires the single trace to be STF, as used in Appendix B.
3. **Construction.** The projector comes from the symmetric trace-free subspace and orthogonality. The trace–Laplacian identity at rank two and above, the low-rank identity projector, and homogeneous polynomial reconstruction imply the two new statements.
4. **Fidelity.** The review covers (6), (7), (23), (24), (32), Appendix B and the angular entries of Table III C5–C6. The unit-sphere integral has the full free-index STF kernel with coefficient Δ at equal rank and vanishes at unequal ranks. C6.7 distinguishes the sphere contraction from spatial gradient divergence.
5. **Reproducibility.** The [pinned run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/44934197440) built the source and audited 323 theorem exports. All 321 previous types agree modulo whitespace, and every reported transitive axiom belongs to the repository allowlist.
6. **Decision.** T01 is certified for angular algebra at a single event. T02 carries the infinite-series derivative question, and T00 carries the transport and energy-integration obligations for C1.

# Six-part audit — v1.3.29

1. **Statement.** The transverse reduction in equation (29) is proved in spatial-operator form. For a unit direction, an STF coefficient of rank n≥2, and any continuous spatial linear map S, its contraction with S(e) splits into the projected rank-n mixed coefficient and the rank-(n−2) double contraction with factor (n−1)/(2n−1). At rank one only the mixed term remains, and that boundary holds for every evaluation vector.
2. **Hypotheses.** A three-dimensional real inner-product rest space with a finite orthonormal basis. An arbitrary continuous linear endomorphism. The positive-rank coefficient is fixed by the independent STF projector and the direction is unit. The rank-one boundary allows every coefficient and direction.
3. **Build and axioms.** All 242 supporting exports passed [the pinned Lean run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/42980185269). All 240 earlier printed types agree after whitespace normalization. The theorem maps and transitive axiom reports match the printed declarations, and all five audit steps passed.
4. **Fidelity.** Expand S(e) in the orthonormal basis, contract one slot of the coefficient, and apply (27) to each term. shearMixed is the sum of independently projected vector insertions. shearDouble is the sum of two-slot partial applications. The map S is arbitrary, so symmetric trace-free shear is included. The explicit correspondence between a rank-two shear tensor and this endomorphism, with its slot conventions and basis independence, is the next interface proof.
5. **Coverage.** Supporting T03/C1 evidence. Full T03 and all eight primary claims remain open.
6. **Scope.** Rest-space angular algebra only. No transport or physical hierarchy closure is claimed.

## Six-part audit — v1.3.28

1. **Statements.** The unit-sphere measure is induced by radial cones in the Euclidean rest-space volume. Every orthogonal transformation preserves it. In three dimensions the total area is 4π, so the full STF self-contraction integrates to 4πβℓ at each rank. The uncontracted two-tensor integral and its Δℓ factor remain open. For any acceleration vector and STF coefficient of positive rank n, equation (27) splits the longitudinal product into the pairing with the projected rank-(n+1) coefficient and the first-slot contraction of rank n−1 weighted by n/(2n+1). At rank zero only the raised term remains. Both statements follow from the independent projector. They require no sphere integral.
2. **Hypotheses.** Sphere invariance uses a finite-dimensional real inner-product space with its Borel structure and an orthogonal automorphism. Area and the integral normalization use dimension three. The positive-rank reduction takes a coefficient fixed by the STF projector and a unit direction. The scalar formula holds for any evaluation vector.
3. **Build and axioms.** All 240 supporting exports passed [the pinned Lean run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/42864736920). All 233 earlier printed theorem types agree after whitespace normalization. The theorem maps, printed types and axiom reports cover the same declarations. All five checks passed under the existing axiom policy. [Exact record](evidence/sphere-area/verification.json).
4. **Fidelity.** The formal upper term pairs Oₙ₊₁ with the STF projection of the symmetrized acceleration–coefficient product. The lower term uses actual multilinear partial application. The frozen manuscript has the coefficient n/(2n+1) and the same raised and contracted terms in eq:red-A. Table III C5.5 specifies the two-tensor angular integral. Integrating the pointwise norm supplies its full contraction only.
5. **Coverage.** T01 gains the measure and full-contraction integral. T03 gains equation (27). Equations (28)–(30), all 21 complete certificate groups and the eight full claims remain open.
6. **Scope.** Rest-space angular algebra and integration only. No physical energy-transport, hierarchy or numerical-spectrum result follows here.

## Six-part audit — v1.3.27

1. **Statement.** In a three-dimensional rest space with an orthonormal basis, let Oℓ(e) be the independent STF projection of the ℓ-fold metric product of a unit direction e. Its squared contraction is βℓ = ℓ!/(2ℓ−1)!!. At rank zero the empty product gives β₀ = 1. First-slot insertion is adjoint to first-slot contraction. Applying this identity to the existing tensor raising formula gives βℓ₊₁ = (ℓ+1)βℓ/(2ℓ+1), and induction gives the closed form.
2. **Hypotheses.** The rank-zero and rank-one formulas allow any direction and finite orthonormal dimension. The general recurrence and factorial formula require a three-dimensional real rest space and ⟨e,e⟩ = 1.
3. **Build and axioms.** All 233 supporting exports passed [the pinned Lean run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/42818019551). The 228 preceding theorem types agree after whitespace normalization. The printed types, theorem maps and transitive axiom reports cover the same declarations. All five build and audit steps passed. The only reported axioms are `propext`, `Classical.choice` and `Quot.sound`. [Verification record](evidence/angular-norm/verification.json).
4. **Definitions.** angularNormSq is the full tensor pairing of angularPSTF with itself. Its diagonal evaluation follows from projection and idempotence. Raising applies to the harmonic polynomial of the projected tensor. The final denominator is the product of the first ℓ positive odd integers and covers ℓ = 0.
5. **Coverage.** The five additions support T01/C1. All eight primary claims and all 21 complete groups remain open.
6. **Scope.** The computation is pointwise on the unit sphere. The sphere measure, integral orthogonality, Δℓ and the physical transport hierarchy have separate proof obligations.

## Six-part audit — v1.3.26

1. **Statement.** At a unit direction in the rest space, the screened derivative of a differentiable extension of a finite PSTF sky equals the sum of the screened derivatives of its positive-rank terms. For each rank ℓ the two terms are ℓ times the pairing of the rank-(ℓ−1) angular tensor with the coefficient contracted with K, and −ℓ⟨e,K⟩ times the original pairing. A constant monopole contributes zero. This proves the finite-expansion form of equation (26).
2. **Hypotheses.** A finite orthonormal basis of a real inner-product space, an arbitrary finite family of positive-rank coefficients fixed by the independent STF projector, a constant scalar term, a unit evaluation vector e, and an arbitrary direction K. The ambient sky is differentiable at e and agrees with the displayed expansion on the unit sphere.
3. **Build and axioms.** The five new results bring the total to 228 supporting exports. All five audit steps passed in [run 42813281643](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/42813281643). All 223 prior printed types agree after whitespace normalization. The theorem maps, printed types and transitive axiom reports cover the same 228 declarations. The only reported axioms are `propext`, `Classical.choice` and `Quot.sound`. The [verification record](evidence/finite-angular-sky/verification.json) distinguishes the PR source commit from the Actions checkout and records the artifact digest.
4. **Definitions.** The angular tensor is the STF projection of the metric product of e. Projector contraction gives its pairing with an STF coefficient. Slot symmetry and the metric trace prove that contracting the coefficient with K again gives an STF tensor. Sphere restriction then makes the screened derivative independent of the chosen differentiable extension.
5. **Coverage.** Five supporting results for T02/C1. The eight primary claims and 21 full groups remain open.
6. **Scope.** The finite sum permits differentiation term by term. Infinite-series convergence, sphere integration and physical transport require separate proofs. The frozen manuscript and its 1+3 formulation are unchanged.

## Six-part audit — v1.3.25

1. **Statement.** At a unit direction e in the rest space, every differentiable extension that agrees on the sphere with the diagonal of a symmetric rank-n tensor T has the same screened derivative. For an arbitrary K and any slot j, the result is n times the tensor with K inserted in that slot minus n⟨e,K⟩ times the diagonal. The choice j : Fin n explicitly requires positive rank.
2. **Hypotheses.** In three real orthonormal coordinates, let T be a symmetric tensor of rank ℓ=n+1 with harmonic tensor polynomial. Let A be a symmetric representative of the product of that polynomial with the linear form from a vector v. Such a representative exists by the earlier projection theorem. The independent STF projection of A equals A minus ℓ/(2ℓ+1) times the symmetrized metric insertion of the first-slot contraction of T with v. Equality follows from diagonal evaluation and injectivity on symmetric tensors. The tensor calculation permits arbitrary v.
3. **Build and axioms.** All 223 supporting exports passed [run 42771342315](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/42771342315). All 221 previous printed types agree after whitespace normalization. The theorem maps, exported types and transitive axiom reports cover the same declarations. All five steps passed under Lean 4.19.0 and the pinned mathlib revision. The only transitive axioms reported are propext, Classical.choice and Quot.sound. The new declarations and their exact hypotheses are in [the printed type record](evidence/angular-tensor/exported-types.json).
4. **Definitions.** Both proofs reuse the existing constructions. For the sphere theorem, agreement on the sphere lets the derivative be evaluated on the tensor diagonal. For raising, the first-slot evaluation equals the diagonal of the contracted tensor. Symmetry and injectivity lift the diagonal calculation to equality with the independent orthogonal projector.
5. **Coverage.** The results support T01 and T02 and equations (24) and (26). All eight full claims and 21 groups remain open.
6. **Physical scope.** The calculation is pointwise in the rest space. Sphere normalization, the full hierarchy reductions, transport and observer transformations retain their own obligations.

## Historical audit records

# Six-part audit — v1.3.24

## Current situation

All 221 supporting exports passed [cloud run 42616478390](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/42616478390) at `cd2590305b516363a6310b1470c7d2288e6a01c0`. The previous 217 printed types agree after whitespace normalization. All 221 names match across printed types, equation map and transitive axiom reports. All five exit codes are zero; the only axioms reported are propext, Classical.choice and Quot.sound.

At a unit vector e, two real-valued functions differentiable at e and equal on the unit sphere have equal Fréchet derivatives on each v orthogonal to e. A rational curve remains on the sphere and has initial velocity v. Applying the chain rule along this curve proves extension independence, including for the screen projection of any K. This supports the intrinsic interpretation of equation (26) in T02.

1. Statement. Tangent derivatives of differentiable extensions agree at a unit vector when the extensions agree on the sphere.
2. Definitions. Tangency is orthogonality to e. The screen is the existing orthogonal projection. The rational curve is constructed explicitly.
3. Hypotheses. Unit e and tangent v ensure the curve has unit norm for every real parameter. Only differentiability at e and equality on the sphere enter the extension theorem.
4. Proof. The curve starts at e with velocity v. Equality of the restricted compositions and uniqueness of their one-variable derivative give equality of the projected Fréchet derivatives.
5. Evidence. All 38 archived source, audit, map, script and configuration files matched the tested Git commit. All 217 earlier printed types were preserved.
6. Scope. This is a first-derivative statement for functions admitting ambient differentiable extensions. It does not construct extensions, normalization integrals or physical transport.

## Future situation

Apply extension independence to the symmetric tensor diagonal to obtain the intrinsic angular derivative formula. Then derive the acceleration, general STF shear and rotation reductions and the normalization integrals. T00 remains a prerequisite for full physical hierarchy credit.

## Historical v1.3.23 audit

## Historical v1.3.23 situation

All 217 supporting theorems passed [cloud run 42614322432](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/42614322432) at `e5e97d5c4bbc2c28af3d5e9b632705bf8e5a2d24`. The 211 previous printed types agree after whitespace normalization. All 217 printed types, axiom reports and theorem-map entries correspond. All five exit codes are zero; the only reported axioms are propext, Classical.choice and Quot.sound.

In three-dimensional real rest space, a symmetric tensor T of rank l=n+1 has directional derivative l times its single-slot evaluation. For harmonic input and a symmetric representative A of the linear product, the independent STF projection satisfies
`diagonal(STF(A))(x) = inner(K,x) diagonal(T)(x) - [l/(2l+1)] inner(x,x) T(K,x,...,x)`.
The vectors K and x are arbitrary. For homogeneous degree-zero polynomial input the directional derivative vanishes and the linear product is homogeneous of degree one and harmonic.

## Historical v1.3.23 review

1. Equation (24). Positive-rank projection evaluation follows by combining the proved projector identity with the analytic directional derivative.
2. Definitions. Orthonormal coordinates use the real inner product. Single-slot evaluation inserts K into slot zero, with x in every other slot.
3. Hypotheses. Slot symmetry supplies the rank multiplier. Harmonicity, three orthonormal coordinates and the symmetric linear-product representative enter the projected evaluation. The earlier existence theorem realizes the representative. No unit-length assumption is required.
4. Low ranks. For l=1 the coefficient is 1/3, consistent with the earlier rank-two metric subtraction. Degree zero has no derivative correction; its linear product is harmonic.
5. Build and dependencies. All 37 archived source, audit, script, map and configuration files matched the tested revision byte-for-byte. Types, names and allowed axioms passed the recorded checks.
6. Scope. The theorem gives the evaluation identity for a symmetric linear-product representative. Intrinsic differentiation on the sphere, angular integrals and the physical transport equations remain open.

## Historical v1.3.23 next step

Establish intrinsic differentiation on the unit sphere (T02): prove that the tangent derivative is independent of the ambient extension. Derive the angular reductions and normalization integrals. Keep the T00 physical energy-integration prerequisite for full hierarchy and sign credit.

## Historical v1.3.22 audit

## Historical v1.3.22 situation

All 211 supporting theorems passed the pinned [cloud build and audit](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/41674624713) at `ddde6cdcb1a2744de9f9f49fd8939b00fb112560`. All 201 previous theorem types agree after whitespace normalization. The audited types, axiom reports and equation map cover the same 211 names. The transitive axiom reports contain only propext, Classical.choice and Quot.sound. All five recorded exit codes are zero.

In three orthonormal coordinates, for a homogeneous harmonic input polynomial of positive degree n+1, the harmonic-raising polynomial equals the polynomial of the independently defined STF projection of its symmetric linear-product representative. The existence theorem supplies that representative. Metric insertion is adjoint to first-pair trace, so a symmetrized metric correction pairs to zero with every symmetric trace-free tensor. Orthogonal projection uniqueness identifies the projected representative.

The eight primary claims and all 21 full certificate groups remain open. This result supports T01 and equation (24).

## Historical v1.3.22 next step

Derive the explicit vector-insertion contraction rank factor and handle the degree-zero raising boundary separately. Then prove intrinsic sphere differentiation and normalization integrals. The T00 transport and energy-integration obligation precedes full hierarchy/sign credit in T04/T05.

## Historical v1.3.22 review

1. Statement fidelity. The ten new statements concern metric insertion, tensor pairing and the projector identity for the positive-degree input to equation (24).
2. Definitions. The existing projector comes from orthogonality to the STF subspace. Metric insertion uses the metric in the first two slots. Its actual evaluation is proved.
3. Hypotheses. Symmetrization uses slot symmetry of the test tensor. Orthogonality also requires its trace to vanish. The final polynomial identity requires three orthonormal coordinates, homogeneous degree n+1 and harmonic input. Existence of the linear-product representative is proved.
4. Dependencies. The cloud run used the pinned toolchain and manifest. All 36 archived source, audit, map, script and configuration files matched the tested Git revision byte-for-byte.
5. Proof checks. All 211 exports appear in the printed types, map and allowed-axiom report. The 201 previous types agree after whitespace normalization. Build, update, cache, type/axiom and policy checks passed.
6. Limits. Vector insertion, its explicit contraction coefficient, the degree-zero boundary, sphere calculus, normalization measures and transport are open. The polynomial evaluation identity alone does not establish those results.

## Historical v1.3.21 audit


## Historical v1.3.21 situation

v1.2 is complete; v1.3 remains open. All 201 exported theorems passed cloud run [41402088187](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/41402088187) at 5e0e4fb541e6d8db0178d92d8655130e39f7d291. All previous 191 printed types are unchanged. Source/map/audit coverage is exact; only propext, Classical.choice and Quot.sound occur transitively. Final proof sources and dependency pins match the successful artifact and all five build/audit exit codes are zero.

For a real homogeneous harmonic polynomial p of degree n+1 in three orthonormal coordinates, the explicit polynomial (v dot X)p minus r-squared times D_v p/(2n+3) is homogeneous of degree n+2 and harmonic. The coefficient follows from the proved linear-product Laplacian, commutation of constant directional differentiation with the Laplacian, and the radial-product formula with coefficient 4n+6. Partial derivatives commute in arbitrary finite coordinate dimension.

The construction has an exact evaluation decomposition, including its restriction to unit coordinate vectors. These two evaluation identities are algebraic and do not require homogeneity or harmonicity. For a homogeneous harmonic input, the existing polynomial/tensor correspondence gives a unique symmetric trace-free continuous (n+2)-linear tensor representative in any supplied three-dimensional orthonormal basis.

Equality of this representative with the independently constructed tensor STF projection is not yet proved. The tensor contraction rank factor, intrinsic sphere calculus, normalization integrals and physical transformations remain open. Positive input degree is explicit as n+1; the degree-zero raising boundary is not part of this checkpoint. All eight full claims and 21 complete certificate groups remain uncertified.

## Historical v1.3.21 next step

Identify the harmonic raising representative with the independently constructed tensor STF projection, derive the tensor contraction rank factor and include the degree-zero raising boundary. Then establish intrinsic sphere differentiation and normalization integrals. Physical transport and observer/threading transformations retain separate contracts; T00 is required before full T04/T05.

## Historical v1.3.21 review

1. Statement fidelity: ten new exported results prove partial derivative commutation, homogeneity of a constant directional derivative, its commutation with the Laplacian, the linear-product and homogeneous radial-product Laplacians, homogeneity and harmonicity of an explicit raising polynomial, two evaluation decompositions, and its unique symmetric trace-free tensor representative. They support the polynomial infrastructure behind equation (24); they do not yet prove that full tensor identity.
2. Explicit hypotheses: partial commutation allows any finite dimension. The raising construction and other new results use three real coordinates. The homogeneous input has positive degree n+1, with n any natural number including zero. Harmonicity is required only for harmonic_raise_harmonic and harmonic_raise_unique_tensor; unit length is required only for harmonic_raise_unit_split. The evaluation split is valid even for inhomogeneous/nonharmonic inputs. The unique representative uses an actual OrthonormalBasis (Fin 3) Real V and a real inner-product space. No unit, harmonicity or tensor projection assumption is silently added to the auxiliary statements.
3. Axioms and holes: all 201 exports match the maps and Audit.lean. Only propext, Classical.choice and Quot.sound occur transitively, including through private supporting lemmas. All previous 191 printed types are unchanged; final proof files and dependency pins match the passing artifact, and all five exit codes are zero. Project source scans reject sorry, admit, added axiom and native_decide. The restored v1.3.20 ZIP matches its recorded checksum and all 279 manifest entries. The first source upload was blocked by automatic review; explicit user authorization was then obtained before upload. Failed builds retain their source artifacts and logs without proof credit: [{'sha256': 'a1890e798a4e496234a6dcaf899e191c18c9e7d48f7904f2769a7be0c99eee1c', 'id': 13121368273, 'run_id': 41401029092, 'job_id': 125132677321, 'source_commit': 'fbee86c1575b90f0443ffa843bdce7e4d1400d19'}, {'sha256': '7b18214174247651de2332bad5fc1f1e04cc8c168dfb1c2e62387bc1c94c39c6', 'id': 13121702046, 'run_id': 41401558520, 'job_id': 125134266920, 'source_commit': '56a092f63cb12f4bd23c3cd4ab01dad7dc9bd6ce'}].
4. Definitional fidelity: radiusSquared is the sum of the three coordinate squares; linearPolynomial is the actual linear form; constantDirection specializes the existing formal directional derivative to constant components. Derivative product rules and Euler homogeneity give Laplacian(r-squared q) = r-squared Laplacian(q) + (4n+6)q for degree-n q. The nonzero denominator 2n+3 permits cancellation against the 2 D_v p term from the linear product. The independently proved homogeneous harmonic correspondence gives the unique STF representative. harmonicRaise is an explicit polynomial construction, not a redefinition of tensorPSTFIn, and no equality between those constructions is asserted.
5. Eight-claim coverage: C1/T01 gains the polynomial raising coefficient and a unique STF representative; the tensor projection identification and contraction coefficient are still open. All eight full claims and 21 complete groups remain open. Existing basis-independent all-rank STF and rank-two compatibility results retain their earlier scope.
6. Scope limitations: no completed tensor raising identity, degree-zero raising boundary, intrinsic sphere derivative, sphere measure/normalization integral, infinite brightness expansion, photon/Liouville transport, observer/threading transformation or numerical spectrum validation. The frozen manuscript and strict self-contained 1+3 formulation are unchanged. The coordinate implementation does not import a gauge-invariant metric transcription; integral_solution.py remains outside scope.

## Historical v1.3.20 audit

## Historical v1.3.20 situation

v1.2 is complete; v1.3 remains open. All 191 exported theorems passed cloud run [41174698472](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/41174698472) at fae418a33d7365738b49bf1ee7cee625f0022268. All previous 182 printed types are unchanged. Source/map/audit coverage is exact; only propext, Classical.choice and Quot.sound occur transitively. Final proof sources and dependency pins match the successful artifact and all five build/audit exit codes are zero.

The intrinsic all-rank STF projector is now proved to agree at rank two with the earlier independently constructed three-dimensional matrix projector. General component extraction, complete tensor contraction and metric trace are linked exactly to the earlier matrix components, matrix trace pairing and scalar trace. The rank-zero output of the metric trace is treated as an actual zero-slot multilinear tensor; its value is the earlier scalar trace.

For an arbitrary rank-two tensor and arbitrary vector tuple, the projector is one-half of the sum of the tensor and its transpose, minus one-third of its scalar trace times the actual rest-space inner product. No input symmetry or unit-vector assumption is used. The coefficient 1/3 comes from the three-dimensional rest space. Equality of the two projectors follows from their independent STF range and residual-orthogonality properties via the earlier matrix uniqueness theorem.

Basis independence, intrinsic fixed-point characterization and all-rank contraction remain established. Explicit general-rank raising coefficients, intrinsic sphere calculus, normalization integrals and physical transformations remain open. All eight full claims and 21 complete certificate groups remain uncertified.

## Historical v1.3.20 next step

Derive explicit general-rank contraction and raising coefficients from the intrinsic STF projector, then establish intrinsic sphere differentiation and normalization integrals. Physical transport and observer/threading transformations retain separate contracts; T00 is required before full T04/T05.

## Historical v1.3.20 review

1. Statement fidelity: nine new results identify the general rank-two coordinates, pairing and trace with their earlier matrix counterparts, characterize STF membership, prove agreement of the independently constructed projectors, recover projected components, and derive explicit matrix/tensor evaluation formulas.
2. Explicit hypotheses: the compatibility statements use the actual three-dimensional real Euclidean rest space and finite orthonormal bases. Tensors and matrices may be nonsymmetric; evaluated vectors need not be unit vectors. Symmetry is included only inside the STF equivalence. The general metric trace has rank-zero tensor output and is evaluated on an arbitrary empty tuple. The factor 1/3 is dimension-specific, not an asserted all-dimensional formula.
3. Axioms and holes: all 191 exports match both theorem maps and Audit.lean. Only propext, Classical.choice and Quot.sound occur transitively. All previous 182 printed types are unchanged; final proof files and pins match the passing artifact. All five exit codes are zero. Project-source scans reject sorry, admit, added axiom and native_decide. The saved v1.3.19 ZIP was restored after the working session reset and verified against its original SHA-256, every manifest entry and its unchanged predecessor archive. Failed iterations, if any, retain original logs and artifacts without proof credit: [].
4. Definitional fidelity: the bijection between two-slot index functions and ordered index pairs identifies the complete component sum with the matrix trace pairing. Evaluating the actual metric trace identifies its rank-zero value with the earlier scalar trace. The intrinsic projector gives symmetric trace-free matrices and residual orthogonality against every matrix STF tensor. The previously proved pstf2_projection_unique then identifies the projector; neither construction is redefined to force equality. The explicit evaluation formula follows from the earlier finite matrix expression and actual rest-space inner product.
5. Eight-claim coverage: C1/T01 gains an independent consistency check of the all-rank construction against the earlier explicit rank-two formula, including its normalization and metric subtraction. All eight full claims and 21 complete groups remain open. Explicit general-rank raising coefficients and sphere obligations remain.
6. Scope limitations: these are finite-dimensional rank-two compatibility results. No explicit general-rank trace-subtraction coefficient formula, sphere measure, infinite brightness expansion, photon/Liouville transport or observer/threading transformation is certified. The frozen manuscript and strict self-contained 1+3 formulation are unchanged; integral_solution.py is outside scope.

## Historical v1.3.19 audit

## Historical v1.3.19 situation

v1.2 is complete; v1.3 remains open. All 182 exported theorems passed cloud run [41074985869](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/41074985869) at 8b66960b93527f04aea948a326e4fb0db14e1e67. The previous 174 printed types are unchanged. Source/map/audit coverage is exact; only propext, Classical.choice and Quot.sound occur in transitive axiom reports. Final proof sources and dependency pins match the successful artifact and all five build/audit exit codes are zero.

The all-rank tensor STF projection is now proved independent of the actual finite orthonormal basis used to construct it. Complete component contraction of arbitrary tensors is basis-independent. For symmetric tensors of rank n+2, the every-pair component trace-free condition is equivalent to vanishing actual metric trace. These establish basis independence of the STF subspace, and orthogonal-projection uniqueness proves equality of the projected tensors.

At rank n+2 the tensors fixed by the projector are exactly the slot-symmetric tensors with vanishing metric trace. The rank-zero and rank-one identity from v1.3.18 covers the low-rank cases. The residual is orthogonal to every fixed tensor, and projection preserves contraction against such tensors in every orthonormal basis. Natural rank and dimensions may be zero; no sphere or physical hypotheses are assumed.

Agreement with the earlier rank-two construction, explicit raising coefficients, sphere analysis and physical transformations remain open. All eight full claims and 21 complete certificate groups remain uncertified.

## Historical v1.3.19 next step

Establish agreement of the intrinsic all-rank projection with the earlier rank-two construction. Then derive explicit all-rank contraction/raising identities and intrinsic sphere differentiation and normalization integrals. Physical transport and observer/threading transformations retain separate contracts; T00 is required before full T04/T05.

## Historical v1.3.19 review

1. Statement fidelity: eight new exported results establish basis-independent complete tensor contraction, its component inner-product representation, equivalence of all-pair component trace vanishing with actual metric trace for symmetric tensors, basis-independent STF membership, equality of projections constructed in different bases, the intrinsic fixed-point criterion, residual orthogonality and contraction preservation.
2. Explicit hypotheses: actual finite orthonormal bases in a real inner-product space. Input tensors are continuous real-valued multilinear maps. General-rank statements include ranks zero and one and dimension zero. Trace equivalence assumes rank n+2 and SlotSymmetric T; fixed-point equivalence uses rank n+2 and includes symmetry in its conclusion. Residual/contraction statements assume S is fixed by the projection; this is characterized intrinsically by the independent theorem, not introduced as a definition of STF.
3. Axioms and holes: all 182 exports match both maps and Audit.lean. Only propext, Classical.choice and Quot.sound occur transitively, including private supporting lemmas. All previous 174 printed types are unchanged. Final proof sources and dependency pins match the passing artifact; five exit codes are zero. Source scans reject sorry, admit, added axiom and native_decide. The v1.3.18 archive CRC and every manifest entry were verified before creating the isolated working copy. Failed iterations retain original artifacts and logs, without proof credit: [{'sha256': 'b7fd9e02f2bfb31b794f10599cf67439cf34cc29f47308b5407b239b7d7260bc', 'id': 12986398124, 'run_id': 41074160745, 'job_id': 124125760353, 'source_commit': 'f5c067ab2a9805b0dedfde8cc3dbbabbb552a245'}].
4. Definitional fidelity: tensorPairing is the complete finite sum of products of actual components. Multilinear reconstruction, symmetry of the real inner product and finite-sum interchange prove basis independence, without imposing a new norm on the multilinear-map space. An explicit slot permutation carries any two distinct slots to the first pair, proving the trace-free equivalence for symmetric tensors. Intrinsic symmetry and previously proved metric-trace basis independence establish basis-independent STF membership. Residual orthogonality is transported by the proved pairing invariance; uniqueness of the independently defined coordinate orthogonal projection then gives equality of the actual projected tensors.
5. Eight-claim coverage: C1/T01 gains a basis-independent tensor STF projector and its intrinsic fixed-point and contraction properties. All eight full claims and 21 complete groups remain open. Rank-two compatibility, explicit raising coefficients and sphere integration are still required.
6. Scope limitations: no explicit general-rank trace-subtraction coefficient formula, sphere measure, infinite brightness expansion, photon/Liouville transport or observer/threading transformation is certified. Agreement with the independently developed rank-two projector remains to be checked. The manuscript and strict self-contained 1+3 formulation are unchanged; integral_solution.py remains outside scope.

## Historical v1.3.18 audit

## Historical v1.3.18 situation

v1.2 is complete; v1.3 remains open. All 174 exported theorems passed cloud run [41071432067](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/41071432067) at f1b387bddf5de77a9072daac9d544108a832caa3. The previous 159 printed types are unchanged. Source/map/audit coverage is exact; only propext, Classical.choice and Quot.sound occur in transitive axiom reports. Final proof sources and dependency pins match the successful artifact and all five build/audit exit codes are zero.

Every continuous real-valued multilinear tensor now has a proved full component expansion in an actual finite orthonormal basis. Reconstruction is the explicit sum of component coefficients times products of continuous inner-product coordinate forms. Extraction and reconstruction are inverse linear maps, without a symmetry assumption. The all-rank component transformation law between two actual orthonormal bases is proved, as is equivalence of component symmetry and tensor slot symmetry. Rank and dimension may be zero.

The coordinate STF projection is transported through this linear equivalence to actual continuous multilinear tensors in a chosen orthonormal basis. It is real-linear, symmetric and idempotent, and is the identity at ranks zero and one. For input rank at least two its actual metric trace vanishes in the construction basis and in every other orthonormal basis.

Independence of the projected tensor from the construction basis is not yet proved. It remains distinct from the established component basis-change formula and basis independence of trace vanishing. Agreement with the earlier rank-two projection, explicit raising coefficients, sphere analysis and physical transformations also remain open. All eight full claims and 21 complete certificate groups remain uncertified.

## Historical v1.3.18 next step

Prove that the transported STF projection is independent of the actual orthonormal construction basis, and establish compatibility with the earlier rank-two projection. Then derive explicit all-rank contraction/raising identities and intrinsic sphere differentiation and normalization integrals. Physical transport and observer/threading transformations retain separate contracts; T00 is required before full T04/T05.

## Historical v1.3.18 review

1. Statement fidelity: fifteen results establish evaluation and full component expansion, both reconstruction identities, component injectivity, the all-rank component basis-change law, symmetry equivalence, and the components, symmetry, idempotence, linearity, low-rank identity and metric trace-zero properties of the transported projection. These support T01. No equality of projections constructed in different bases is asserted.
2. Explicit hypotheses: real inner-product V supplied with actual finite orthonormal bases. Input tensors are arbitrary continuous real-valued multilinear maps, including nonsymmetric maps. Rank and dimension may be zero. Basis change allows separately indexed actual bases. Trace statements use input rank n+2 and output rank n; the low-rank identity assumes n <= 1. No unit-vector, sphere, curvature, transport or observer premise is introduced.
3. Axioms and holes: all 174 declarations match both maps and Audit.lean. Only propext, Classical.choice and Quot.sound occur; all prior 159 printed types are unchanged. Final proofs and dependency pins match the passing artifact, and all five exit codes are zero. Source scans reject sorry, admit, added axiom and native_decide. The baseline archive was found truncated locally and in its saved copy. All 249 manifest files and all 120 Git blobs remained intact; reconstruction reproduced the exact original ZIP SHA-256. The saved release was repaired and a fresh download verified byte-for-byte before reuse. Failed build iterations, if any, retain original artifacts and logs without proof credit: [{'sha256': 'e8baba8e275cbd6845a88d51afae8512e17e3055a127b1f2af8e2e375ea7af4c', 'id': 12984329332, 'run_id': 41070838031, 'job_id': 124114178059, 'source_commit': '09b3557dd516f2899f35501ab978cbe32c60c703'}].
4. Definitional fidelity: extraction evaluates the actual tensor on every basis tuple. Reconstruction is a finite sum of genuine continuous multilinear product tensors built from innerSL coordinate forms. Multilinearity and actual orthonormal expansions prove reconstruction; products of Kronecker deltas prove recovery of component arrays. These inverse maps form a linear equivalence. The tensor projector is the conjugate of the independently constructed coordinate STF projector by this equivalence. Its first-pair metric trace is zero because the coordinate trace constraint sums exactly those repeated basis components; injectivity lifts the component statement to tensor equality. The previously proved metric-trace basis independence transfers trace vanishing to other bases.
5. Eight-claim coverage: C1/T01 gains exact all-rank tensor/component transport and a genuine symmetric trace-free tensor-valued projection in a chosen basis. All eight full claims and 21 complete groups remain open. Projector basis independence, compatibility with rank two, explicit raising coefficients and sphere integrals are still required.
6. Scope limitations: the basis-change formula is a component transformation theorem. Trace vanishing in every basis is a trace theorem. Neither alone proves that the projected tensor is independent of the basis used to construct it. The fixed-point equivalence with the intrinsic tensor STF condition and rank-two compatibility remain to be established. No sphere measure, infinite brightness expansion, photon/Liouville transport or observer/threading transformation is certified. The frozen manuscript and strict self-contained 1+3 formulation remain unchanged; integral_solution.py is outside scope.

## Historical v1.3.17 audit

## Historical v1.3.17 situation

v1.2 is complete; v1.3 remains open. All 159 exported theorems passed cloud run [41068591129](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/41068591129) at 31279d716522fd13cb032a40fb11ec8130022493. The previous 148 printed types are unchanged. Source/map/audit coverage is exact; only propext, Classical.choice and Quot.sound occur in transitive axiom reports. Final proof sources and dependency pins match the successful artifact and all five build/audit exit codes are zero.

An all-rank coordinate STF projection is now constructed as the orthogonal projection onto an independently defined subspace of real component arrays. That subspace requires invariance under every slot permutation and zero actual metric contraction in every pair of distinct slots. The Euclidean inner product is the full component contraction. Rank and dimension may be zero.

The projection is linear, self-adjoint and idempotent; its fixed points are exactly the symmetric trace-free arrays. Its residual is orthogonal to every STF array, which uniquely characterizes the projection. Contracting an STF coefficient with a projected array equals contraction with the original array. Specializing the latter to a plain vector product proves the finite-coordinate form of the contraction used in equation (23). No unit-vector hypothesis is required. At ranks zero and one the projection is the identity.

Transport to the existing continuous multilinear tensors, independence under actual orthonormal basis changes, agreement with the earlier rank-two construction, explicit raising coefficients, sphere analysis and physical transformations remain open. All eight full claims and 21 complete certificate groups remain uncertified.

## Historical v1.3.17 next step

Transport the coordinate STF projection to continuous multilinear tensors and prove independence under actual orthonormal basis changes, including compatibility with the earlier rank-two construction. Then derive the explicit all-rank contraction/raising identities and intrinsic sphere differentiation and normalization integrals. Physical transport and observer/threading transformations retain separate contracts; T00 is required before full T04/T05.

## Historical v1.3.17 review

1. Statement fidelity: eleven results establish the coordinate projection's STF output, real linearity, fixed-point characterization, idempotence, orthogonal residual, uniqueness, self-adjointness, contraction preservation, plain-product contraction and rank-zero/one identity. The plain-product result supports the finite-coordinate content of equation (23). The full tensor and sphere certificates remain open.
2. Explicit hypotheses: real component arrays indexed by all functions Fin n -> Fin d, with the actual Euclidean component inner product. Rank n and dimension d are natural and may be zero. Symmetry is invariance under every slot permutation. Trace-freeness is vanishing of sums over equal coordinate values in every pair of distinct slots, for every choice of the other coordinates. Input arrays need not be symmetric or trace-free. Coefficient arrays must be STF in the contraction results. The vector in the plain product is arbitrary; the low-rank theorem requires n <= 1.
3. Axioms and holes: all 159 declarations match both maps and Audit.lean; transitive axiom reports contain only propext, Classical.choice and Quot.sound. All prior 148 printed types are unchanged. Final proofs and dependency pins match the successful artifact; all five exit codes are zero. Source scans reject sorry, admit, added axiom and native_decide. The baseline ZIP, every manifest entry, workspace identity and all 115 baseline Git blobs were verified. Failed iterations, if any, are retained without proof credit: [].
4. Definitional fidelity: the STF subspace is built by proving closure under zero, addition and real scalar multiplication of the independent permutation and trace constraints. The finite-dimensional Hilbert projection theorem supplies the actual orthogonal projection; no desired PSTF contraction equality is included in the definition. Contraction preservation follows from the proved orthogonality of the residual, with the Euclidean inner product expanded into a full component sum. The plain product is the actual product of coordinate entries, including the empty product. The low-rank identity follows because no distinct pair of slots exists and all slot permutations are trivial.
5. Eight-claim coverage: C1/T01 gains an independently defined all-rank coordinate STF projector and the corresponding plain-product contraction identity. It does not yet identify that projector with the manuscript's basis-independent spatial tensor operation. All eight full claims and 21 complete groups remain open. The explicit raising relation and sphere integrals are not established here.
6. Scope limitations: this checkpoint concerns finite real component arrays. Actual multilinear tensor transport, orthonormal-basis covariance, agreement with the earlier rank-two tensor projection and explicit raising coefficients are separate obligations. No sphere measure, infinite brightness expansion, photon/Liouville transport or observer/threading transformation is certified. The immutable manuscript and strict self-contained 1+3 formulation remain unchanged; integral_solution.py is outside scope.

## Historical v1.3.16 audit

## Historical v1.3.16 situation

v1.2 is complete; v1.3 remains open. All 148 exported theorems passed cloud run [41066514664](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/41066514664) at 70bfa12c56a34e279dc0d760934a96710b0998bd. The previous 137 printed types are unchanged. Source/map/audit coverage is exact; only propext, Classical.choice and Quot.sound occur in transitive axiom reports. Final proof sources and dependency pins match the successful artifact and all five build/audit exit codes are zero.

Formal polynomial partial derivatives are now linked to actual Frechet derivatives. The derivative theorem first treats arbitrary continuous linear coordinate forms. In an actual finite orthonormal basis it proves that the analytic basis Laplacian equals evaluation of the formal coordinate Laplacian for every real polynomial, without a homogeneity restriction.

For symmetric tensors of rank m at least two, the formal polynomial Laplacian equals m(m-1) times the polynomial of the metric trace. Formal harmonicity is equivalent to trace-freeness. Every formally harmonic homogeneous polynomial of degree at least two has a unique symmetric trace-free tensor representative. Degree-zero and degree-one homogeneous polynomials have zero formal and analytic Laplacians. The zero polynomial and zero-dimensional space are included.

General PSTF projection, sphere analysis and physical transformations remain separate obligations. All eight full claims and 21 complete certificate groups remain uncertified.

## Historical v1.3.16 next step

Independently construct the arbitrary-rank PSTF projection and prove its contraction identities, followed by intrinsic sphere differentiation and normalization integrals. Physical transport and observer/threading transformations retain separate contracts; T00 is required before full T04/T05. The six-milestone forecast remains provisional.

## Historical v1.3.16 review

1. Statement fidelity: eleven results establish the formal/analytic derivative bridge, agreement with the existing three-coordinate Laplacian, low-degree harmonicity, tensor polynomial evaluation, the formal trace-Laplacian identity and formally harmonic homogeneous tensor representation. These support T01 and the derivative infrastructure of T02; general PSTF and sphere identities remain open.
2. Explicit hypotheses: the generic derivative theorem uses arbitrary continuous real linear coordinate forms on a real normed space. Metric statements use actual finite orthonormal bases on a real inner-product space. The all-polynomial Laplacian bridge requires no homogeneity. Tensor trace statements use symmetric input tensors of rank n+2. Unique representation requires homogeneity of that degree and formal polynomial harmonicity. Degree zero/one and dimension zero are explicitly allowed; no physical or sphere premise enters.
3. Axioms and holes: all 148 declarations match both theorem maps and Audit.lean; only propext, Classical.choice and Quot.sound occur. All previous 137 printed types are unchanged. Final proof sources and dependency pins match the passing artifact; all five exit codes are zero. Source scans reject sorry, admit, added axiom and native_decide. Baseline recovery and workspace identities were verified. Failed iterations, retained with original source, artifacts and logs without proof credit: [{'sha256': '7a7f349f86df3cf8afd64fc17d4e80295f163de7d0e8b943ec79f49c52e9c72e', 'id': 12981998682, 'run_id': 41065171439, 'job_id': 124094338658, 'source_commit': 'ebc3101ffc3c5b763a00433b993dbd8b0f303479'}, {'sha256': 'f1c2ca23a097cd321e6d933d42a879e044ded07547d439f1b0a3e8bddbb54843', 'id': 12982238879, 'run_id': 41065860241, 'job_id': 124096964655, 'source_commit': 'a523973504d3d676759500eb0d104600bcc91157'}].
4. Definitional fidelity: coordinateLaplacian is the finite sum of actual MvPolynomial second partial derivatives. basisPolynomial evaluates actual orthonormal coordinates. The Frechet derivative formula is proved by polynomial induction using constant, sum and product derivative rules. Orthonormality isolates the coordinate direction; applying the formula twice proves the analytic Laplacian bridge. Polynomial extensionality and coordinate surjectivity transfer the independently proved analytic trace identity into polynomial equality. Trace-free equivalence and unique representation use those proved bridges; they are not assumed by definition.
5. Eight-claim coverage: C1/T01 gains the formal/analytic interface and formally harmonic homogeneous tensor representation; T02 gains derivative infrastructure. All eight full claims and 21 complete groups remain open. Supporting polynomial results do not close arbitrary-rank PSTF, angular hierarchy or physical transport obligations.
6. Scope limitations: this is ambient finite-dimensional real polynomial calculus. It is not intrinsic sphere calculus, a sphere integration/normalization theorem, a general PSTF projection or an observer/threading transformation. Smoothness is proved through polynomial differentiation; no harmonicity claim is made for arbitrary nonsmooth functions under the total fderiv operator. The frozen manuscript and strict self-contained 1+3 formulation are unchanged; integral_solution.py is outside scope.

## Historical v1.3.15 audit

## Historical v1.3.15 situation

v1.2 is complete; v1.3 remains open. All 137 exported theorems passed cloud run [41061408233](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/41061408233) at 9bb392e084846b7abbded6f25aea0f989fc65cf4. The previous 129 printed types are unchanged. Source/map/audit coverage is exact; only propext, Classical.choice and Quot.sound occur in transitive axiom reports. Final proof sources and dependency pins match the successful artifact and all five build/audit exit codes are zero.

The analytic trace–Laplacian bridge is proved for every symmetric input rank m at least two: the Laplacian of the diagonal polynomial equals m(m−1) times the diagonal of its metric trace. The Laplacian is defined independently by a finite sum of actual iterated Frechet derivatives in an orthonormal basis. The second-directional-derivative formula and basis independence are proved. Metric trace vanishes exactly when this analytic Laplacian vanishes at every vector.

Symmetric tensors and their metric traces are unchanged by slot permutations; the evaluation theorem transports the remaining tuple with the permuted contracted pair. Every homogeneous coordinate polynomial of degree at least two whose analytic Laplacian vanishes has a unique symmetric trace-free representative in the chosen orthonormal basis. The zero polynomial and zero-dimensional space are included.

These are analytic tensor-polynomial results. Identification with the formal MvPolynomial partial-derivative Laplacian, explicit low-degree analytic cases, general PSTF projection, sphere analysis and physical transformations remain separate obligations. All eight full claims and 21 complete groups remain uncertified.

## Historical v1.3.15 next step

Connect formal coordinate-polynomial partial derivatives to the analytic Laplacian and record the degree-zero/one harmonic cases. Then independently construct the arbitrary-rank PSTF projection and prove its contraction identities, followed by intrinsic sphere differentiation and normalization integrals. Physical transport and observer/threading transformations retain their separate contracts. The six-milestone forecast remains provisional.

## Historical v1.3.15 review

1. Statement fidelity: eight results establish symmetric slot-permutation invariance, the analytic second-derivative contraction, trace invariance under slot permutation and its evaluation with transported remaining slots, analytic trace–Laplacian equality, basis independence, trace-free iff analytically harmonic, and unique trace-free representation of homogeneous analytically harmonic polynomials. These support T01 and the derivative infrastructure of T02; full PSTF and sphere identities remain open.
2. Explicit hypotheses: continuous real-valued multilinear tensors on real normed spaces, with full slot symmetry. Second-derivative and trace results use input rank n+2 for natural n. Metric statements require an actual finite orthonormal basis in a real inner-product space. The trace-free equivalence requires Laplacian vanishing at every vector. Polynomial existence additionally requires homogeneity of degree n+2 and analytic harmonicity of the evaluated coordinate polynomial. Zero dimension and zero polynomial are allowed. No sphere/unit-vector, physical transport or assumed PSTF identity enters.
3. Axioms and holes: all 137 declarations match both theorem maps and Audit.lean. Only propext, Classical.choice and Quot.sound occur; all previous 129 printed types are unchanged. Proof sources and pinned dependencies match the passing artifact; all five exit codes are zero. Source scans exclude sorry, admit, added axiom and native_decide. The baseline archive, its manifest, workspace files and committed Git blobs were checked. Initial run 41060180425 failed because an independent NormedSpace instance conflicted with the structure supplied by InnerProductSpace. The corrected source scopes the independent instance to the non-metric section. The second run 41060801565 required an explicit constant vector codomain on a permuted Fin.cons tuple. Both failed runs retain original logs, source and artifacts without certification credit.
4. Definitional fidelity: basisLaplacian is a sum of actual iterated Frechet derivatives along basis vectors. It is not defined by tensor trace. The first-derivative recurrence is differentiated using actual differentiability of a lower-rank tensor diagonal, giving the nonzero rank factor. Summing the diagonal second derivatives gives the existing independently constructed metric trace. Basis independence follows from the proved trace basis independence. Injectivity on symmetric tensors turns global diagonal vanishing into trace-tensor vanishing; the rank factor is proved nonzero. Polynomial representation uses the earlier unique tensor representative and the exact coordinate evaluation identity.
5. Eight-claim coverage: C1/T01 gains an analytic trace/harmonic correspondence and a unique trace-free representative for homogeneous analytic-harmonic polynomial functions of degree at least two. The mathematical contracted-pair result is expressed by every slot permutation, with remaining slots transported accordingly. All eight primary claims and 21 complete groups remain open. The formal polynomial derivative interface, arbitrary-rank PSTF, sphere and physical obligations remain.
6. Scope limitations: fderiv is a total Lean operator, so the new generic basisLaplacian definition alone is not a harmonicity criterion for arbitrary nonsmooth functions. All harmonicity theorems here concern smooth tensor-polynomial functions. Formal MvPolynomial partial derivatives are not yet identified with this analytic operator. Explicit degree-zero/one Laplacian results remain to be recorded. No arbitrary-rank PSTF projection, sphere Laplacian/integral or Lorentz/observer transformation is certified. The immutable manuscript and strict self-contained 1+3 formulation remain unchanged; integral_solution.py is outside scope.

## Historical v1.3.14 audit

## Historical v1.3.14 situation

v1.2 is complete; v1.3 remains open. All 129 exported theorems passed cloud run [41058875301](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/41058875301) at ad956bf47e53f6d65b98d0e70d66ab21b3d27ded. The previous 122 printed types are unchanged. Source/map/audit coverage is exact; only propext, Classical.choice and Quot.sound occur in transitive axiom reports. Final proof sources and dependency pins match the successful artifact and all five build/audit exit codes are zero.

General-rank metric trace is now constructed as a continuous multilinear tensor by summing contractions of the first two slots over an actual finite orthonormal basis. Basis independence is proved without requiring slot symmetry. A symmetric input has a symmetric trace; evaluation, diagonal evaluation, additivity and real scalar linearity are proved. For input rank n+2 the output has rank n, including a scalar-valued zero-slot tensor at input rank two. The finite dimension may be zero.

The basis-independence proof uses actual orthonormal expansions for a continuous bilinear map into a real normed space. Applying it to the first two curried tensor slots proves equality of the resulting tensors, rather than only equality of selected components. The trace–Laplacian bridge, arbitrary slot-pair identification, general PSTF projection and sphere/physical obligations remain open. All eight full claims and 21 complete groups remain uncertified.

## Historical v1.3.14 next step

Prove agreement of contractions in arbitrary slot pairs for symmetric tensors and the general trace–Laplacian relation, then use injectivity to establish trace-free iff harmonic. Independently characterize PSTF projection and its contractions, followed by intrinsic sphere differentiation, normalization integrals and physical transport/observer bridges. The six-milestone forecast remains provisional.

## Historical v1.3.14 review

1. Statement fidelity: seven statements establish orthonormal-basis independence for continuous bilinear contraction, actual tensor metric-trace evaluation, symmetry preservation, basis independence, diagonal evaluation and real linearity. These support the trace portion of T01. The general trace–Laplacian and PSTF identities are not certified.
2. Explicit hypotheses: V has a real inner product and an actual finite orthonormal basis. Tensor input rank is n+2, output rank n; n and basis dimension may be zero. All tensors are continuous and real-valued. Only symmetry preservation requires SlotSymmetric T. The bilinear basis-independence lemma allows any real normed codomain and does not require a symmetric bilinear map. Supplying a finite basis entails finite dimensionality; it is not an unrecorded assumption.
3. Axioms and holes: all 129 exported declarations match both maps and Audit.lean. Only propext, Classical.choice and Quot.sound occur; all previous 122 printed types are unchanged. Sources and pins match the passing artifact and all five exit codes are zero. The source scan excludes sorry, admit, added axiom and native_decide. The v1.3.13 recovery archive, every manifest entry and all baseline Git blobs were verified. Initial run 41058271518 failed because field notation selected a finite-dimensional conversion of the currying equivalence. The correction uses the existing continuous linear isometry; theorem statements are unchanged. Its original logs, source and artifact are retained without proof credit.
4. Definitional fidelity: tensorMetricTrace is the finite sum of actual double curryLeft contractions. Its codomain is the space of continuous multilinear maps in the remaining n slots. Basis independence follows by expanding one slot in the second orthonormal basis, interchanging finite sums and reconstructing the other vector in the first basis. Real inner-product symmetry is used explicitly. The continuous currying equivalence supplies the tensor-valued bilinear map; no desired trace equality is assumed. Symmetry follows by two proved fixed-slot symmetry reductions and finite-sum closure.
5. Eight-claim coverage: C1/T01 gains basis-independent first-pair metric trace for every input rank at least two. General polynomial representation remains available from v1.3.13. All eight primary claims and 21 full groups remain open. Harmonic/STF identification, arbitrary-rank PSTF, sphere and physical obligations remain.
6. Scope limitations: the metric is the positive-definite spatial inner product, not the spacetime Lorentzian metric. Independence of the contracted slot pair for symmetric tensors remains to be stated and proved. No general trace–Laplacian identity, trace-free/harmonic equivalence, arbitrary-rank PSTF projection, sphere integral or observer/threading transformation is asserted. The frozen manuscript and strict self-contained 1+3 formulation remain unchanged; integral_solution.py remains outside proof scope.

## Historical v1.3.13 audit

## Historical v1.3.13 situation

v1.2 is complete; v1.3 remains open. All 122 exported theorems passed cloud run [41014592300](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/41014592300) at 15a3027023f6f0c8eddeb2f8f307d4910449c1f8. The previous 116 printed types are unchanged. Source/map/audit coverage is exact; only propext, Classical.choice and Quot.sound occur in transitive axiom reports. Final proof sources and dependency pins match the successful artifact and all five build/audit exit codes are zero.

Homogeneous polynomial representation now extends to any real normed vector space supplied with a finite basis. Every homogeneous polynomial of degree n in that basis has a unique symmetric continuous n-linear representative, both by diagonal evaluation and by tensorPolynomial equality. The dimension and rank may be zero, and the zero polynomial is included. Orthonormality is not required.

The construction pulls the coordinate tensor back through the basis's continuous coordinate equivalence. Pullback evaluation and preservation of symmetry are proved. Two symmetric tensors agree exactly when their polynomial representations in two chosen finite bases evaluate equally at every vector. This is algebraic basis compatibility; physical observer/threading transformations retain their separate contracts. All eight full claims and 21 complete groups remain uncertified.

## Historical v1.3.13 next step

Establish general-rank metric trace by orthonormal-basis contraction, prove basis independence and the trace–Laplacian relation, then independently characterize PSTF projection and its contractions. Intrinsic sphere derivatives, normalization integrals and physical transport/observer bridges follow under their recorded contracts. The six-milestone forecast remains provisional.

## Historical v1.3.13 review

1. Statement fidelity: six results prove slotwise pullback evaluation, diagonal evaluation and symmetry preservation, unique symmetric tensor representation of homogeneous polynomials in any chosen finite basis, and equality of symmetric tensors from evaluations in two bases. They support T01/equation (23) representation infrastructure. Full PSTF contraction remains unproved.
2. Explicit hypotheses: real normed spaces, continuous real-valued multilinear tensors and natural rank including zero. Pullback requires a continuous linear map; symmetry preservation requires a symmetric input. Reconstruction requires an actual finite basis and a homogeneous real polynomial. The finite basis supplies finite dimensionality. The two-basis agreement theorem compares symmetric tensors on the same space at every vector. No orthonormality, inner product, positive dimension, nonzero polynomial, unit vector or trace-free premise is required.
3. Axioms and holes: all 122 exported declarations match maps and Audit.lean. Only propext, Classical.choice and Quot.sound occur; all previous 116 printed types are unchanged. Sources and pins match the passing artifact; all five exit codes are zero. The source scan excludes sorry, admit, added axiom and native_decide. The restored v1.3.12 archive and every manifest entry were verified; the restored source repository matches every blob in the source commit's Git tree. No failed v1.3.13 run occurred; historical failed-run evidence remains in the unchanged previous bundle.
4. Definitional fidelity: tensorPullback is mathlib's actual compContinuousLinearMap applied to every slot. The coordinate tensor from v1.3.12 is pulled back through Basis.equivFunL. The diagonal identity follows from the proved pullback evaluation law. Polynomial equality uses actual basis coordinates, polynomial extensionality and the inverse coordinate equivalence. Existing arbitrary-rank diagonal/polynomial injectivity gives uniqueness. Two-basis agreement reduces both evaluations to the same intrinsic diagonal. Classical noncomputable existence is retained; no executable coefficient algorithm or metric identity is claimed.
5. Eight-claim coverage: C1/T01 gains general homogeneous polynomial representation on any real normed space with a finite basis. All eight primary claims and 21 full certificate groups remain open. General metric trace, trace/harmonic correspondence, PSTF, sphere and physical obligations remain.
6. Scope limitations: changing a mathematical basis is distinct from a physical observer/threading transformation. This checkpoint supplies no Lorentz transformation, metric trace, trace-removal projection, sphere integral or transport solution. The frozen manuscript and strict self-contained 1+3 formulation are unchanged; integral_solution.py is outside proof scope.

## Historical v1.3.12 audit

## Historical v1.3.12 situation

v1.2 is complete; v1.3 remains open. All 116 exported theorems passed cloud run [41012646943](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/41012646943) at `31bf3bbc41c2958189f1b32ac7d76e538a72cebd`. The previous 110 printed types are unchanged. Source/map/audit coverage is exact; only propext, Classical.choice and Quot.sound occur in transitive axiom reports. Final sources match the successful artifact and all five build/audit exit codes are zero.

The general homogeneous coordinate-polynomial existence bridge is now proved. For every real homogeneous polynomial of degree n in Fin d coordinates, a unique symmetric continuous n-linear tensor is constructed on the coordinate space Fin d → ℝ. Both its diagonal evaluation and its tensorPolynomial in the standard coordinate basis recover the input polynomial. Dimension d and degree n may be zero; the zero polynomial is included.

The construction uses one slot per coordinate occurrence, proves the slot count and product identity, reindexes by Fin n, and applies the verified finite product-sum construction. This establishes symmetric polynomial representation, not trace-freeness or a full PSTF identity. All eight full claims and 21 complete groups remain uncertified.

## Historical v1.3.12 next step

Transport the coordinate construction to arbitrary finite-dimensional normed rest spaces and chosen bases, then establish general-rank basis-independent trace/Laplacian, independently characterized PSTF, contractions and sphere/physical bridges. The six-milestone forecast remains provisional.

## Historical v1.3.12 review

1. Statement fidelity: six results establish monomial slot cardinality, slot product evaluation, reindexing to Fin n, finite homogeneous coordinate products and unique symmetric tensor existence for both diagonal and polynomial equality. They support T01/equation (23) infrastructure; the full PSTF contraction is not certified.
2. Explicit hypotheses: real coefficients, finite coordinate dimension d, natural rank n; both may be zero. Homogeneity is required for the three polynomial construction statements; monomial_fin_factors requires degree n. The tensor domain is Fin d → ℝ with its normed-space structure and the standard coordinate basis. No nonzero polynomial or positive-dimension assumption.
3. Axioms and holes: all 116 declarations match the maps and audit, foundational axioms only; previous 110 types unchanged. Sources and pins match the successful artifact, all five exit codes zero. Source scan rejects sorry, admit, added axiom and native_decide. Failed attempts, if any, are retained without certification credit.
4. Definitional fidelity: MonomialSlots m is the dependent pair type Σ i : Fin d, Fin (m i). Its cardinality and product are proved, not assumed. A finite equivalence supplies Fin n labels. Coordinate projections are continuous linear forms. The earlier explicitly constructed symmetric product sum supplies existence; earlier arbitrary-rank diagonal injectivity supplies uniqueness. Polynomial equality follows from evaluation, the standard basis and polynomial extensionality. The construction is noncomputable, using Classical.choice; no executable coefficient algorithm is claimed.
5. Eight-claim coverage: C1/T01 gains general homogeneous coordinate-polynomial representation. Arbitrary-space transport, general trace/PSTF, sphere and physical obligations remain open. No complete claim or group closes.
6. Scope limitations: symmetry is distinct from trace-freeness. This checkpoint proves polynomial representation in a real finite coordinate space, not an intrinsic rest-space metric/PSTF identification, sphere integral, transport equation or observer transformation. Manuscript and strict self-contained 1+3 formulation remain unchanged.

## Historical v1.3.11 audit

## Historical v1.3.11 situation

v1.2 is complete; v1.3 remains open. All 110 exported theorems passed cloud run [40868646201](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/40868646201) at `5997b7e98df174226aee5e52b859ee738c6b4acc`. The prior 106 printed types are unchanged. Every transitive axiom report contains only propext, Classical.choice and Quot.sound; all build/audit exit codes are zero and final proof sources match the successful artifact.

Four new statements establish exact coefficient and evaluation expansions and show that every supported monomial of a homogeneous polynomial has degree n. The finite support supplies the family explicitly, including the zero polynomial. Coordinate dimension and degree may be zero. These are applications of pinned mathlib results, not new mathematical claims.

The next obligation is to turn each monomial's powers into exactly n continuous linear factors and assemble the verified symmetric representatives. General polynomial-to-tensor existence, trace/PSTF and sphere/physical bridges remain open. All eight full claims and 21 complete groups remain uncertified.

## Historical v1.3.11 next step

For each supported exponent m, use the finite slot type Σ i : Fin d, Fin (m i), prove its cardinality is n, and reindex its coordinate factors by Fin n. Prove the product equals ∏ i, x i ^ m i. This will allow the support-indexed weighted sum to use the verified symmetricProductSum construction. Convert degree-n monomial powers into n continuous linear slots, then assemble the general homogeneous polynomial representative. Continue with general trace/Laplacian, independently characterized PSTF and sphere/physical bridges. The six-milestone forecast remains provisional.

## Historical v1.3.11 review

1. Statement fidelity: four coordinate-polynomial support and expansion results support T01/equation (23). They do not prove the PSTF contraction or full polynomial-to-tensor surjectivity.
2. Explicit hypotheses: real coefficients and finite coordinate type Fin d, with d possibly zero. Degree n may be zero. Homogeneity is required only for supported-degree and the combined finite-family theorem. No nonzero-polynomial assumption; the zero polynomial has empty support.
3. Axioms and holes: all 110 exports match maps and Audit.lean; allowed foundational axioms only. All 106 earlier types are unchanged. The audit gate now derives the export set from source and requires exact agreement with the map and Audit.lean. Local checks accept the complete 110-entry set and reject missing map entries, duplicate map entries and missing audit reports. The initial run 40867888592 compiled all statements but its legacy checker covered only 106; its raw evidence is retained in initial-run and superseded by the final full-coverage run. Source scan rejects sorry, admit, added axiom and native_decide. Final proof sources and dependency pins match the successful artifact; all five exit codes are zero.
4. Definitional fidelity: the witness is p.support with coefficient function coeff m p. Polynomial reconstruction uses support_sum_monomial_coeff; evaluation uses eval_eq'; supported degree follows by contradicting coefficient vanishing away from degree n. These pinned mathlib applications are recorded explicitly. No tensor representation or PSTF property is assumed.
5. Eight-claim coverage: C1/T01 gains finite homogeneous monomial expansion. No full claim or group closes; all eight claims and 21 contracts remain open.
6. Scope limitations: powers are not yet enumerated into n linear slots. Full general-rank tensor existence, trace/PSTF, sphere integration and physical transport remain open. Frozen manuscript and self-contained 1+3 formulation are unchanged.

## Historical v1.3.10 audit

## Historical v1.3.10 situation

All 106 exported statements passed run 40865713920, printed-type inspection and axiom review. Unique symmetric representatives of weighted finite product sums are constructed for arbitrary natural rank. No complete primary claim or group is certified.

## Historical v1.3.10 next step

Prove the coefficient/monomial bridge for arbitrary homogeneous coordinate polynomials, then general-rank basis-independent trace/Laplacian, independently characterized PSTF and sphere/physical bridges. The six-milestone provisional forecast remains in history/PROJECT-FORECAST.md; it is not a certification or deadline.

## Historical v1.3.10 review

1. Statement fidelity: nine results prove closure of symmetry under scalars/finite sums, linearity of diagonal evaluation and symmetrisation, and symmetry/evaluation/unique existence for the constructed finite product sum. They support T01/equation (23) infrastructure; they do not prove the full PSTF contraction identity or general coordinate-polynomial surjectivity.
2. Explicit hypotheses: real normed V, continuous real-valued multilinear tensors, natural rank n including zero. All terms in a sum have the same n. The summation type is finite and may be empty; coefficients are arbitrary reals and factors are continuous linear forms. Symmetry premises occur only in closure statements. Exact types and hypotheses are retained in the map.
3. Axioms and holes: 106 reports contain only propext, Classical.choice and Quot.sound, with no sorryAx or added axioms. Source scans reject sorry, admit, axiom and native_decide. Export, map and audit sets agree; prior 97 printed types are unchanged; final sources and pins match the successful artifact; all build/audit exit codes are zero. Any failed iterations are retained without proof credit.
4. Definitional fidelity: symmetricProductSum is the actual finite sum of real scalar multiples of the previously constructed symmetrised product tensors. Its diagonal is proved by the actual sum/scalar evaluation laws. Symmetry follows from the proved closure results. Existence uses this constructed witness; uniqueness uses the already proved arbitrary-rank diagonal injectivity. Symmetrisation linearity is derived, not built into an assumed projection. No desired PSTF identity is assumed.
5. Eight-claim coverage: C1/T01 gains finite-product-sum existence and symmetrisation linearity. The bridge from arbitrary homogeneous polynomial coefficients/monomials remains open, as do general trace/PSTF, sphere and physical transport obligations. All eight claims and 21 full groups remain open; maps are retained.
6. Scope limitations: a representation theorem for explicitly specified finite products/sums of linear forms. No equivalence with every MvPolynomial.IsHomogeneous input is claimed. No trace removal, sphere integral, Lorentz/frame transformation or physical solution validation is asserted. The manuscript baseline and self-contained 1+3 formulation remain unchanged.

## Historical v1.3.9 audit

## Historical v1.3.9 situation

All 97 exported statements passed cloud run 40830253493; all printed types and transitive axiom reports were inspected. General-rank symmetrisation and unique symmetric representations of products of continuous linear forms are proved. No full primary claim or certificate group is certified.

## Historical v1.3.9 next step

Complete finite-sum/coordinate reconstruction for arbitrary homogeneous polynomials, then general-rank basis-independent trace, the trace–Laplacian identity, PSTF projection and contractions, intrinsic sphere derivatives and normalization integrals. Physical transport and observer/threading transformations retain their separate contracts. See history/PROJECT-FORECAST.md for the provisional hours estimate; it has no proof status.

## Historical v1.3.9 review

1. Statement fidelity: nine new statements cover the permutation-average evaluation, symmetry, unchanged diagonal, fixed-point and idempotence identities, uniqueness, equality iff diagonal equality, the product-tensor diagonal and unique symmetric product representation. These support T01/equation (23) infrastructure, not its complete PSTF contraction formula.
2. Explicit hypotheses: arbitrary real normed V and natural rank including zero. Input tensors are continuous real-valued multilinear maps; symmetry is required only in the fixed-point/unique-representative premises. Product factors are continuous linear forms. No finite dimension, unit direction or trace-free premise is introduced. The exact printed types and per-theorem hypotheses are retained.
3. Axioms and holes: all 97 axiom reports are within propext, Classical.choice and Quot.sound. No sorryAx or added axioms; supplementary project-source scan rejects sorry, admit, axiom and native_decide. Map/declaration/audit sets match; prior 88 printed types are unchanged; final sources and pins match the successful artifact; all build/audit exit codes are zero. Failed iterations, if any, are retained.
4. Definitional fidelity: tensorSymmetrize averages the actual tensor over the full finite permutation group, whose cardinal is nonzero even at rank zero. Symmetry is proved by reindexing that sum, not assumed. Diagonal preservation follows because all permutations of a constant tuple agree. Prior general-rank injectivity gives uniqueness and the fixed-point identities. productTensor is a genuine continuous multilinear map formed from multiplication and the given continuous linear forms; symmetrising it constructs the desired unique symmetric representative. No trace removal or PSTF identity is used in these definitions.
5. Eight-claim coverage: C1/T01 gains general-rank existence for products of linear forms and an explicit symmetrisation operator. Existence for every homogeneous coordinate polynomial, general trace/PSTF and sphere/physical bridges remain open. All eight complete claims and 21 complete groups remain uncertified; coverage tables are retained.
6. Scope limitations: symmetrisation is not trace removal, and no orthogonal PSTF projection is asserted. Product representatives alone do not establish arbitrary homogeneous-polynomial surjectivity. No sphere integral, photon transport or observer/threading transformation is certified. The frozen manuscript and self-contained 1+3 formulation are unchanged; integral_solution.py is not validated. Forecast hours are planning judgements, not formal results or guaranteed completion times.

## Historical v1.3.8 audit

## Historical v1.3.8 situation

All 88 exported statements passed cloud run 40828605111; every printed type and transitive axiom report was inspected. General-rank symmetric tensor uniqueness from diagonal functions and coordinate polynomials is proved. All eight complete claims and 21 complete groups remain open.

## Historical v1.3.8 next step

Continue v1.3 with existence/reconstruction for arbitrary homogeneous polynomials, general-rank basis-independent trace and the trace–Laplacian identity, independently characterized PSTF projection, intrinsic sphere differentiation and normalization integrals. General-rank injectivity is now proved; it supplies uniqueness for later constructions. Physical observer/threading transformations remain separate obligations. Preserve each exact version and DR ZIP.

## Historical v1.3.8 review

1. Statement fidelity: six new statements establish symmetry after fixing the first slot, the analytic derivative recurrence for positive rank, explicit zero/one-slot diagonal identities, injectivity of the diagonal on symmetric tensors for every natural rank, and injectivity of tensorPolynomial in any finite basis. These support T01 and equation (23); they do not prove its complete PSTF contraction identity.
2. Explicit hypotheses: V is a real normed vector space; tensors are continuous multilinear real-valued maps. Slot symmetry means invariance under every permutation. Diagonal equality is required at every vector. The polynomial result also requires an actual finite Basis. No finite-dimensional assumption enters diagonal injectivity. No unit-direction, trace-free or PSTF identity is assumed. Exact hypotheses are in the theorem map and printed types.
3. Axioms and holes: all 88 reports use only propext, Classical.choice and Quot.sound; no sorryAx or other added axioms. Supplementary source scan rejects sorry, admit, axiom and native_decide. The map, exported declarations and Audit.lean agree. Prior 82 printed types are unchanged; sources and pinned dependencies match the successful artifact. Build/audit exit codes are zero. Any failed iterations are retained without proof credit.
4. Definitional fidelity: curryLeft is mathlib's actual continuous multilinear contraction. A permutation of the remaining slots is explicitly lifted to fix the first slot, proving symmetry inheritance. The existing analytic Frechet derivative formula gives (n+1) times the lower-rank diagonal. Over the reals that nonzero rank factor cancels. Induction, with an explicit empty-tuple base, proves equality of all tensor values. The coordinate result uses the previously proved evaluation identity for an actual basis. No desired uniqueness or reconstruction identity is introduced as an assumption.
5. Eight-claim coverage: C1 gains arbitrary-rank injectivity under T01. General-rank surjectivity, trace/PSTF and sphere/physical bridges remain open. C6 retains its earlier algebraic support. No complete primary claim or complete certificate group is certified; README retains all coverage tables.
6. Scope limitations: uniqueness of existing symmetric continuous tensors. There is no newly constructed tensor for an arbitrary homogeneous polynomial, no explicit all-rank polarization formula, no arbitrary-rank trace/PSTF theorem, no sphere integration, and no physical observer/threading transformation. The self-contained 1+3 formulation and immutable manuscript are unchanged. These proofs do not validate integral_solution.py.

## Historical v1.3.7 audit

## Historical v1.3.7 situation

All 82 exported statements passed the full cloud build and printed-type/axiom inspection. Rank-two tensor components, trace and the constructed PSTF projection now have a proved arbitrary-orthonormal-basis bridge. All eight complete claims and 21 complete groups remain open.

## Historical v1.3.7 next step

Prove general-rank polynomial equivalence, trace/PSTF and sphere/physical bridges. No integral_solution.py validation is implied.

## Historical v1.3.7 review

1. Statement fidelity: 11 new printed types establish the standard coordinate/inner-product identity, both orthogonality identities for actual basis-change matrices, tensor component transformation and reconstruction, trace invariance, symmetry/STF equivalences, reconstruction as a tensor, component compatibility of tensorPSTF2 and basis independence of that projection. These support rank-two T01 and equations (23)/(32), not the complete numbered equations or arbitrary rank.
2. Explicit hypotheses: vectors lie in EuclideanSpace ℝ (Fin 3); tensors are continuous real bilinear forms; b is an actual OrthonormalBasis (Fin 3) ℝ RestVector. No orientation restriction or tensor symmetry is imposed on the transformation, trace or projection results. The symmetry and STF theorems state equivalences rather than assuming the conclusion. Exact hypotheses are listed in CSV/JSON.
3. Axioms and holes: run 40657318974 passed the full build and all 82 transitive axiom checks. Reports contain only propext, Classical.choice and Quot.sound. No sorryAx, added axiom, sorry, admit or native_decide occurs in project proof sources. Declarations, Audit.lean entries and map rows agree. Final sources and pins match the successful artifact; all 71 prior printed types are unchanged. Failed iterations, if any, are retained without proof credit.
4. Definitional fidelity: basisChange consists of the actual coordinates of b; orthogonality is derived from the orthonormal basis, not assumed for a free matrix. tensorComponentsIn evaluates the tensor on pairs of basis vectors. Its UᵀAU transformation law is proved using the existing full component reconstruction. Trace invariance follows from that law and orthogonality. tensorFromBasis constructs an actual continuous bilinear tensor. tensorPSTF2 transports the previously independent matrix projection through the proved matrix–tensor equivalence. Its compatibility with arbitrary orthonormal components and reconstruction is proved, closing the rank-two representation gap left by matrix-conjugation equivariance alone.
5. Eight-claim coverage: C1 gains the rank-two basis-independence part of T01; arbitrary-rank equivalence, trace identities, PSTF and sphere integrals remain open. C6 retains finite algebraic support. All eight primary claims and 21 complete groups remain open. README retains all claim, group and theorem rows.
6. Scope limitations: orthonormal basis changes inside one Euclidean rest space, in the self-contained 1+3 formulation. This is not a Lorentz boost, changed observer congruence, geodesic/Liouville theorem, arbitrary-rank PSTF theorem or sphere integral. The harmonic correspondence retained from v1.3.6 concerns the formal polynomial Laplacian. The immutable manuscript is unchanged. These proofs do not validate integral_solution.py.

## Historical v1.3.6 audit

## Historical v1.3.6 situation

All 71 exported statements passed the full cloud build and printed-type/axiom inspection. The rank-two symmetric matrix/tensor correspondence now covers every homogeneous quadratic in three real coordinates. Homogeneous harmonic quadratics have unique STF matrix representatives. All eight complete claims and 21 complete groups remain open.

## Historical v1.3.6 next step

Prove general-rank polarization and polynomial equivalence, basis-independent trace, arbitrary-rank PSTF and sphere/physical bridges. No integral_solution.py validation is implied.

## Historical v1.3.6 six-part review

1. Statement fidelity: nine new printed types establish homogeneity of matrix quadratics, reconstruction by constant second-derivative coefficients, invariance under symmetrization, symmetry of the evaluation recovery map, its right-inverse property on homogeneous quadratics, unique symmetric matrix and bilinear tensor representatives, harmonicity/trace equivalence and unique STF matrix representation. They support the rank-two part of T01 and equations (23)/(32); they do not certify complete numbered equations or arbitrary rank.
2. Explicit hypotheses: all coordinate polynomials have real coefficients in three variables. Recovery and existence require IsHomogeneous 2, allowing zero. Uniqueness is among symmetric matrices or continuous slot-symmetric bilinear tensors on EuclideanSpace ℝ (Fin 3). The harmonic result uses the explicitly defined formal coordinate Laplacian; no sphere eigenvalue or analytic Laplacian identity is asserted. STF means transpose symmetry and zero trace. Every premise is listed in CSV/JSON.
3. Axioms and holes: run 40553950188 passed the full build and all 71 transitive axiom checks. Reports contain only propext, Classical.choice and Quot.sound. No sorryAx, added axiom, sorry, admit or native_decide occurs in project proof sources. Export declarations, Audit.lean entries and map rows agree. Final sources and pins match the successful artifact. All prior 62 printed types are unchanged. Any failed build iterations are retained without proof credit.
4. Definitional fidelity: the auxiliary coefficient matrix is half the constant coefficient of each ordered second formal derivative; its definition assumes no reconstruction or symmetry. Two applications of Euler's homogeneous identity prove reconstruction, using the derived degree-zero status of second derivatives. Symmetrization is proved to preserve the quadratic polynomial. The existing concrete evaluation recovery map then yields the canonical symmetric representative. Matrix–tensor equivalence uses actual continuous coordinate projections. Harmonicity uses the previously proved formal-Laplacian/trace identity and the independent IsSTF2 predicate. A full arbitrary-rank PSTF projection or observer-frame covariance is not smuggled into these definitions.
5. Eight-claim coverage: C1 gains the complete rank-two polynomial bijection and harmonic/STF matrix slice of T01. T01 still requires arbitrary rank, basis independence, general trace identities and sphere normalization/integration. C6 retains finite algebraic support. All eight primary claims and 21 complete groups remain open; README contains the full maps.
6. Scope limitations: pointwise Euclidean rest-space algebra in the self-contained 1+3 formulation. No global gauge substitution, spacetime/threading transformation, geodesic/Liouville, arbitrary-rank harmonic/PSTF, sphere integration or infinite-series claim is certified. The manuscript and archived baseline are unchanged. These proofs do not validate integral_solution.py.

## Historical v1.3.5 audit

## Historical v1.3.5 situation

All 62 exported statements passed the full cloud build and printed-type/axiom inspection. Rank-two symmetric tensors can now be reconstructed from their own diagonal coordinate polynomials. All eight complete claims and 21 complete groups remain open.

## Historical v1.3.5 next step

Prove surjectivity onto every homogeneous degree-two polynomial, then general-rank polarization, trace/PSTF and sphere/physical bridges. No integral_solution.py validation is implied.

## Historical v1.3.5 six-part review

1. Statement fidelity: eight new printed types establish bilinear polarization, injectivity from diagonals, finite-basis polynomial injectivity, symmetric matrix coefficient recovery, matrix quadratic injectivity, recovery of tensor components, tensor reconstruction from its polynomial, and an explicit counterexample without symmetry. They support T01 and equation (23), not the complete numbered equation. The new inverse is a left inverse on symmetric tensor images; no right inverse for arbitrary homogeneous polynomials is claimed.
2. Explicit hypotheses: the abstract polarization and diagonal injectivity statements use any real normed space, continuous bilinear maps and ordinary slot symmetry. Polynomial injectivity additionally uses an actual finite basis. Concrete recovery uses EuclideanSpace ℝ (Fin 3) and its standard orthonormal basis. No trace-free or unit-vector premise is needed for this checkpoint. The negative example deliberately omits symmetry. All hypotheses are recorded per theorem in CSV/JSON.
3. Axioms and holes: run 40550048323 passed the full build and all 62 transitive axiom checks; reports contain only propext, Classical.choice and Quot.sound. No sorryAx, added axiom, sorry, admit or native_decide occurs in the project proof path. Export declarations, Audit.lean entries and map rows agree. Final proof sources and dependency pins match the successful artifact; earlier 54 printed types are unchanged. Failed proof-script iterations, if any, are retained without being credited.
4. Definitional fidelity: polarization is derived from actual multilinearity and permutation symmetry. matrixFromPolynomial is the explicit evaluation formula (p(eᵢ+eⱼ)−p(eᵢ)−p(eⱼ))/2, defined for every polynomial; recovery is proved only on symmetric quadratic images. It does not assume the target equality. The fixed Euclidean matrix–tensor bridge connects this formula to continuous bilinear tensors. The counterexample is an explicitly exhibited nonzero skew matrix. General homogeneous-polynomial surjectivity and arbitrary-rank reconstruction remain separate obligations.
5. Eight-claim coverage: C1 gains rank-two T01 reconstruction evidence; C6 retains finite algebraic support. All C1–C8 and all 21 complete certificate groups remain open. README contains all current claim, group and exported-theorem rows. Arbitrary dimension for rank-two polarization is not arbitrary tensor rank.
6. Scope limitations: pointwise real normed-space algebra with a concrete Euclidean rest-space realization, within the self-contained 1+3 formulation. No observer-frame transformation, global gauge substitution, geodesic/Liouville, general harmonic/PSTF, sphere integration, infinite-series or manuscript-level physical claim is certified. The manuscript is unchanged. These proofs do not validate integral_solution.py.

## Historical v1.3.4 audit

## Historical v1.3.4 situation

All 54 exported statements passed the full cloud build and type/axiom inspection. The explicit rank-two matrix–multilinear model link is proved. All eight complete claims and 21 complete groups remain open.

## Historical v1.3.4 next step

Prove symmetric-tensor reconstruction from diagonal polynomials, arbitrary-rank trace/PSTF and sphere/physical bridges. Extend basis-change compatibility to tensor traces. No integral_solution.py validation is implied.

## Historical v1.3.4 six-part review

1. Statement fidelity: the 12 new printed types prove the continuous bilinear matrix construction, both matrix/component reconstruction directions, injectivity of the construction, diagonal and polynomial equality, symmetry equivalence, standard-basis trace, STF contraction and analytic derivative/screen compatibility. These support T01/T02 and (23), (25), (26), (32), but do not certify the full numbered equations. Component reconstruction is distinct from the still-unproved symmetric-tensor reconstruction from a diagonal polynomial.
2. Explicit hypotheses: all matrices are real 3×3; tensors are continuous real bilinear maps on EuclideanSpace ℝ (Fin 3). Symmetry and trace-freeness are used only where stated. The trace and component definitions use the standard orthonormal basis. Unit direction is unnecessary for the algebraic screen formula but remains necessary for physical projector interpretation. Exact per-theorem hypotheses are recorded in CSV/JSON.
3. Axioms and holes: full build, printed-type inspection and all 54 transitive axiom checks passed in run 40499004876. Reports contain exactly propext, Classical.choice and Quot.sound. No sorryAx, additional axioms, sorry, admit or native_decide occurs in the current project proof path. All exported declarations, audit entries and map rows agree. Final Lean sources and dependency pins match the successful artifact byte-for-byte; proof-script failures, if any, are preserved rather than credited.
4. Definitional fidelity: matrixTensor is a finite sum of products of actual continuous coordinate projections, not a placeholder with assumed bilinearity. Its underlying space carries the Euclidean inner product and compatible norm. Recovery of components and reconstruction of arbitrary continuous bilinear tensors are proved using basis extensionality. Equality of the two coordinate polynomials is proved using evaluation over the reals. Slot symmetry is derived from matrix symmetry and the converse is proved. tensorTrace2 is an explicit orthonormal-basis contraction. The existing independent PSTF construction is used through proved contraction identities. Arbitrary-basis tensor trace invariance and observer-frame transformations are not asserted.
5. Eight-claim coverage: C1 gains rank-two T01/T02 evidence; C6 retains finite algebraic support. C1–C8 and all 21 complete certificate groups remain open. README contains the full current claim, group and theorem tables. No rank-two theorem is promoted to arbitrary-rank coverage.
6. Scope limitations: pointwise Euclidean rest-space algebra and ambient derivatives, within the self-contained 1+3 formulation. No global gauge reformulation is introduced. No geodesic/Liouville, general-rank harmonic/PSTF, sphere integration, infinite-series or physical-observer transformation claim is certified. The manuscript is unchanged. These proofs do not validate integral_solution.py.

## Historical v1.3.3 audit

## Historical v1.3.3 situation

All 42 exported statements passed the full cloud build and type/axiom inspection. The forward tensor-polynomial bridge is arbitrary rank; the PSTF projection, contraction, norm and trace/formal-Laplacian bridge is rank two. All eight complete claims and 21 complete groups remain open.

## Historical v1.3.3 next step

Prove tensor-polynomial reconstruction, link the matrix and multilinear models explicitly, extend trace/PSTF to arbitrary rank, and establish sphere and physical bridges. No integral_solution.py validation is implied.

## v1.3.3 tensor-polynomial and rank-two PSTF extension — current six-part audit

1. Statement fidelity: all 42 printed types were inspected. The arbitrary-rank forward construction evaluates to the multilinear diagonal and is homogeneous; its basis-compatibility statement concerns evaluated values. Rank-two matrix projection, contraction, orthogonal equivariance, squared norm and trace/formal-Laplacian statements support T01. They are not certificates for its arbitrary-rank targets or the full numbered equations. The frozen v1.1.6 anchors and manuscript hashes remain unchanged.
2. Explicit hypotheses: continuous real n-linear T on real normed V; natural rank/dimension including zero; a coordinate family is arbitrary until a theorem explicitly requires an actual basis. No symmetry is required for the forward polynomial map. Rank-two statements use all real 3×3 matrices, with ordinary transpose symmetry and zero trace explicit when required. Equivariance assumes both orthogonality matrix equations. Unit input is required only to specialize the norm to 2/3. The uniqueness theorem assumes the independent defining projection property and the existence theorem proves it for the implementation. Every exact hypothesis is recorded per theorem in CSV/JSON.
3. Axioms and holes: full build, all printed types and all transitive axiom reports passed in run 40494529919. Every exported theorem is covered by Audit.lean and the machine-readable map. Only propext, Classical.choice and Quot.sound are allowed; no sorryAx or added axioms occur. Source scans found no sorry, admit, axiom declaration or native_decide. Both failed attempts (a noncomputable annotation and a polynomial constant coercion) and their artifacts are preserved. Their repairs did not weaken statements or hypotheses. The final source is matched byte-for-byte against the successful build artifact.
4. Definitional fidelity: tensorPolynomial is an explicit finite multilinear expansion, not an asserted bijection. pstf2 is constructed from symmetrization and trace removal, then proved to be the unique matrix satisfying the independent orthogonal-projection property; its contraction identity is derived. Orthogonal conjugation equivariance prevents dependence on a selected orthonormal coordinate system within this matrix model. The general continuous multilinear representation and rank-two matrix model still require an explicit linking theorem. The quadratic harmonic equivalence is formal and does not supply an analytic Laplacian or imply symmetry of the original matrix. No full PSTF target identity is an added axiom or unproved hypothesis.
5. Eight-claim coverage: C1 gains restricted T01/T02 infrastructure; C6 retains its algebraic pilot support. C1–C8 and all 21 complete certificate groups remain open. README contains the full claim, group and exported-theorem tables. The rank-two result is never promoted to arbitrary-rank coverage.
6. Scope limitations: a pointwise Euclidean three-dimensional rest-space calculation consistent with the spatial part of the self-contained 1+3 formulation. No spacetime connection, observer-frame transformation, arbitrary-rank normalization, sphere measure, infinite-series interchange or geodesic/physical bridge is certified. No manuscript was altered. These proofs do not validate integral_solution.py.

## Historical v1.2.0 pilot review


1. Statement fidelity: inspected printed types match all four source declarations. The coefficient pilot supports Table I/(16), homogeneous-polynomial Euler supports the algebra behind (25), and the quartic pilots support part of (C4). The numbered-equation map was inherited unchanged from the v1.1.6 manuscript audit. The pilot statements are limited supporting identities, not the complete numbered equations.
2. Explicit hypotheses: natural rank l >= 4; homogeneous polynomial of natural degree in three variables over the reals; real quartic data with l nonzero; real moments explicitly assumed m2=1/2 and m4=3/8. No statement or hypothesis was weakened during repair. Nonzero denominators are discharged in the proof where required.
3. Axioms and holes: all four actual reports contain precisely propext, Classical.choice, Quot.sound. No sorryAx or additional axioms. The source scan flags sorry, admit, added axiom and native_decide; none found. Build and audit process exit codes are all zero.
4. Definitional fidelity: kernel and taylor remain the original finite polynomials. Euler is a homogeneous coordinate-polynomial theorem, not yet a PSTF/sphere-derivative bridge. Moment substitution does not establish circle integration or analytic Taylor bounds. The coefficient theorem does not derive the hierarchy.
5. Eight-claim coverage: C1–C8 remain uncertified. These four theorems provide restricted algebraic support for C1 and C6; no complete claim or 21-group coverage is asserted. The original claim/group contracts remain in the preserved earlier bundle.
6. Scope limitations: the self-contained 1+3 frame-covariant formulation is retained. No gauge formalism substitutes for it. These proofs do not validate integral_solution.py. No manuscript was altered.


## Historical pilot situation

All four algebraic pilot theorems have actual build and transitive axiom evidence. Eight primary claims and the 21 full groups remain open.

## Historical next step

Complete the general angular/PSTF bridge in v1.3; do not infer tensor normalisation from polynomial algebra alone.

## v1.3.0 extension review

Statement fidelity: screen is K−⟨e,K⟩e on the real rest space, matching the spatial part of (19). Unit e is explicit for tangency, idempotence and radial annihilation. The formal transverse theorem proves an algebraic identity for homogeneous three-variable polynomials, with arbitrary polynomial a; identifying a=K·e and the intrinsic sphere derivative remains open.

Hypotheses: real inner-product space; no spacetime curvature or gauge assumption. Linear functionals are not defined to be physical derivatives. Homogeneity is explicit, including rank zero.

Axioms and holes: all eight new declarations are included in Audit.lean and the axiom policy. Cloud run 40324609098 passed the full build. All 12 exported types were inspected; each report contains only propext, Classical.choice and Quot.sound. The source scan found no sorry, admit, added axiom or native_decide.

Definitional fidelity: no trace-free tensor is defined as a polynomial by fiat. No PSTF contraction or target table row is assumed. No analytic or tensor correspondence is claimed.

Coverage: T02 infrastructure only; all eight complete claims and 21 complete groups remain open.

Scope: pointwise screen and formal polynomial algebra. No full geodesic, sphere, PSTF or normalisation certificate; no validation of integral_solution.py.

## v1.3.1 analytic extension

Statement fidelity: the diagonal function is T(x,...,x). Its derivative is proved analytically as a sum of single-slot substitutions. The radial identity is rank times the diagonal value; screen splitting uses the previous independently defined screen. Neither the derivative formula nor homogeneity is assumed as a target hypothesis.

Hypotheses: continuous n-linear real-valued T on a real normed space; all finite n including zero. The screen theorem adds an inner-product structure. Unit e is not needed for the algebraic split, but is required to interpret screen as the physical projector. No symmetry or trace-freeness is assumed; hence the sum is not yet replaced by n times one slot.

Axioms: all five declarations are included in the build/type/axiom audit; the full build and all 17 axiom reports passed in run 40326415703. The failed initial coercion attempt is preserved in the DR bundle; no statement or hypothesis changed. Definitional fidelity: no identification with coordinate polynomials or PSTF tensors is imposed. Coverage: supporting (25),(26), full T01/T02 and all primary claims remain open. Scope: ambient derivatives; intrinsic sphere well-definedness, symmetric contraction, trace, normalisation and infinite sums remain unproved. No validation of integral_solution.py.

## v1.3.2 symmetry extension — current six-part audit

1. Statement fidelity: the three new printed types match the permutation slot-equality theorem, analytic n-times-one-contraction derivative, and its screen split. They support (25)–(26) but do not certify their PSTF or full sky-expansion interpretation. The exact arXiv v4 URL is a bibliographic link; numbered-equation anchors remain those verified against the frozen v1.1.6 source.
2. Explicit hypotheses: real normed V; continuous n-linear real-valued T; ordinary invariance under every slot permutation. The slot-equality theorem takes i,j : Fin n; the derivative and screen results take j : Fin n, hence n is positive. The screen result adds a real inner product. Unit e is not needed for the algebraic equality, but remains necessary for physical projector interpretation. Rank-zero derivative identities remain separately available from v1.3.1.
3. Axioms and holes: all 20 exported declarations are included in Audit.lean, the theorem map and the checker. Full build and all 20 printed-type/transitive-axiom inspections passed in cloud run 40460901181. Every dependency list is exactly propext, Classical.choice, Quot.sound. The supplementary source scan found no sorry, admit, added axiom or native_decide.
4. Definitional fidelity: SlotSymmetric means invariance under all permutations, not equality of the desired contractions by definition. Equality follows using a transposition; the derivative follows from the previously proved analytic slot sum. No tensor/polynomial bijection, trace operator, PSTF projection or harmonic equivalence is imposed or inferred.
5. Eight-claim coverage: C1 gains supporting T02 evidence; C6 retains its finite algebraic pilots. C1–C8 and all 21 complete groups remain uncertified. The complete current tables appear in README.md; exact theorem-to-equation mappings and limitations appear in theorem-map.csv/json.
6. Scope limitations: pointwise ambient tensor derivatives only. The three-dimensional rest-space, coordinate equivariance, sphere restriction, trace/PSTF, finite and infinite sky sums, normalisation and physical/geodesic bridges remain distinct obligations. The self-contained 1+3 formulation is retained. No manuscript change or validation of integral_solution.py occurred.
