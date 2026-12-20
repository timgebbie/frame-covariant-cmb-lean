# Frame-covariant CMB Lean certification bundle

## Formal verification code and evidence for Programme I

> Tim Gebbie, **Frame covariance of CMBR lensing in the exact 1+3 covariant radiation hierarchy.**
>
> [arXiv:astro-ph/9912072v4](https://arxiv.org/abs/astro-ph/9912072v4) · **Lean v1.8.0 · Released** · [Zenodo DOI](https://doi.org/10.5281/zenodo.25182502)
>
> Frozen manuscript baseline: [`TG-FrameCovariantCMBR-v1.1.6-arxiv.zip`](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source/source-v1.1.6/TG-FrameCovariantCMBR-v1.1.6-arxiv.zip).

[Resume on main](NEXT.md) · [Physics and proofs](#from-the-physics-to-the-formal-proofs) · [Contracts](CONTRACTS.md) · [Fidelity audit](AUDIT.md) · [Frozen intake](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source/source-v1.1.6) · [Version policy](VERSION_POLICY.md) · [Reproduce](#reproduce)

## Formal verification code and evidence for Programme II

> Tim Gebbie, **Frame covariance of CMBR lensing in the exact 1+3 covariant radiation hierarchy.**
>
> [arXiv:astro-ph/9912072](https://arxiv.org/abs/astro-ph/9912072) · **Lean v2.0.24 · Development** · v5 manuscript
>
> Frozen manuscript baseline: [`TG-FrameCovariantCMBR-v1.2.5-arxiv.zip`](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source/source-v1.2.5/TG-FrameCovariantCMBR-v1.2.5-arxiv.zip).

[Resume on main](NEXT.md) · [Physics and proofs](#from-the-physics-to-the-formal-proofs) · [Proposed extensions](#programme-ii-extensions-to-the-primary-claims) · [Contracts](CONTRACTS.md#programme-ii-requirements) · [Fidelity audit](AUDIT.md#programme-ii-source-review) · [Frozen intake](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source/source-v1.2.5) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Reproduce](#reproduce)

## Current situation

**Programme II** opened at v2.0.0. The [v2.0.24 review](AUDIT.md#reconciliation-of-exports-and-claim-links) completes the evidence comparison for v1.1.6. All 563 exports and 26 claim-to-group relations are accounted for. The 164 observations comprise 92 results proved within scope, 48 partial results and 24 inputs. The next step is an independent reading of v1.2.5.

The [v2.0.23 review](AUDIT.md#threading-and-weyl-projections) completes the 164 observations for v1.1.6. The local direction rate changes under a tilt. Agreement at a fixed receiver also requires common ray and source data. The angular operator admits tensor shear without fixing its amplitude. At that stage the supporting proofs and their links to the claims remained to be reconciled.

The [v2.0.22 review](AUDIT.md#order-counting-and-scalar-harmonics) checks Eqs. (2)–(5). The scalar harmonic normalisation gives a negative raising coefficient. The flat Helmholtz equation supplies the further minus sign that makes the divergence coefficient positive. The general spatial result remains open in Lean.

The [v2.0.21 review](AUDIT.md#introduction-and-metric-conventions) covers the introduction and metric conventions. Under the stated bounds only transverse displacement and receiver aberration can carry linear growth in observed rank. The scalar Born displacement gives the same primary remapping and counts once. The numerical Rees–Sciama estimate remains an external input.

The [v2.0.20 review](AUDIT.md#abstract-and-opening-claims) checks six opening claims against the detailed results. The leading rank-squared contributions to the power correction cancel in the controlled squeezed limit. Independently, sampling a field with common first and second moments preserves its ensemble variance when the sampling position is independent of that field. Individual Fourier powers can change.

The [v2.0.19 review](AUDIT.md#table-iv-and-the-nine-components) completes Apps. A–G. Table IV resolves the map into six emission and three receiver coordinates. Under the stated bounds, only transverse displacement and receiver aberration can contribute linear growth in observed rank. Near transversality alone does not imply the uniform radial bound.

The [v2.0.18 review](AUDIT.md#total-bending-and-the-point-mass-limit) checks App. F. For $\Phi_H=-\Phi_A$ the acceleration and spatial curvature contribute equally to the bending. The full straight ray gives a total magnitude $4GM/b$ for positive mass. A finite example shows how exchanging the two lens distances leaves the bending fixed while changing the angular displacement at emission.

The [v2.0.17 review](AUDIT.md#tensor-shear-and-spatial-curvature) checks App. E. Tensor shear retains the angular rank weights of Table I. The projected Gauss relation gives Eq. (E1) for a supplied linear sector map. The audit derives the flat-mode divergence obstruction separately and records the outstanding Lean step.

The [v2.0.16 review](AUDIT.md#threading-shift-along-a-ray) checks App. D. Varying the observer projector contributes $-EHv_\perp$ in Eq. (D3). Division by $-E$ gives $+Hv_\perp$ in Eq. (D5), in agreement with the kinematic calculation. The general contraction in Eq. (D4) remains partially formalised.

The [v2.0.15 review](AUDIT.md#fourier-substitution-and-angular-average) checks App. C. In Eq. (C4) the mixed kernel term contributes one to the slope coefficient and the curvature of the shifted radius contributes another $1/16$. The audit gives an independent radius bound and separates the retained angular identity from the integrated limit in Eq. (91).

The [v2.0.14 review](AUDIT.md#conventions-and-the-single-trace) compares Tab. III with the Lean definitions and checks the trace count in App. B. The single subtraction in C5.9 requires the trace-free trace specified in Eq. (32). The angular contraction in C6.1 supplies one factor in the spatial divergence of C4.4. The spatial identity at general rank remains open in Lean.

The [v2.0.13 review](AUDIT.md#interpretation-and-reproducibility) traces the discussion back to the scalar displacement, redistribution of power and fixed physical endpoints. Numerical convergence and a comparison of two independent threading evolutions remain open. The audit also records which companion files could be matched to the cited release.

The [v2.0.12 review](AUDIT.md#squeezed-residual-and-ensemble-variance) separates the fixed-radius limit in Eq. (91) from exact conservation of the ensemble variance. The retained power-law bracket vanishes at both $n=2$ and $n=8/3$. Independent sampling may select the same source position for several observed directions. The ray and branch selection remain inputs.

The [v2.0.11 review](AUDIT.md#remapping-and-fourth-order-power) follows Eqs. (87)–(90) from the angular potential to the fourth-order spectrum. For a rigid translation the primary–cubic cross term cancels the square of the quadratic field. In the general spectrum the two terms redistribute power. The proof distinguishes the independence required for cubic cancellation from the joint assumptions needed at fourth order.

The [v2.0.10 review](AUDIT.md#angular-labels-and-physical-endpoints) follows Eqs. (73)–(76) from the common direction label to the physical receiver. The exact brightness boost carries four powers of the Doppler factor. The retained common-label law shifts only the dipole. Agreement of the two skies requires common physical endpoints and transport along the same selected ray.

The [v2.0.9 review](AUDIT.md#fig-3-and-the-cdm-shear-triple) distinguishes the rank-preserving angular term of Eq. (72) from the full brightness coefficient and its aligned projection. Fig. 3(b) shows the magnitude of the residual in the inset. Subtracting the CDM preserving term from the Newtonian-minus-CDM gap gives a negative residual with leading term $-1/(2\ell^2)$.

The [v2.0.8 review](AUDIT.md#nine-components-and-distributed-emission) traces the nine variations in Sec. V H. Under uniform bounds on the other five responses, only transverse emission position and transverse receiver velocity can carry linear growth with angular rank. Each secondary uses its own source distance. Replacing all distances by the recombination distance changes both the lensing weight and, if the full path is used, the range of foreground lenses.

The [v2.0.7 review](AUDIT.md#bulk-and-endpoint-terms) follows Eqs. (68)–(70) from the intrinsic emission term to the distance weight in the bulk. A ray can have zero final rotation and a nonzero displacement at emission. The conformal factors cancel locally, while the direction measured at reception depends on the photon momentum and the physical receiver.

The [v2.0.6 review](AUDIT.md#curvature-potential-and-equal-bending) separates two consequences of Eqs. (63)–(67). For a nonzero flat mode the shear-free Gauss reduction and the supplied curvature relations identify $\Phi_C=\Phi_H$ even with anisotropic stress. Vanishing stress then gives $\Phi_H=-\Phi_A$ from the two scalar potential relations. The two bending contributions are equal under these conditions.

The [v2.0.5 review](AUDIT.md#spatial-connection-and-bending) traces Eqs. (57)–(62) through the spatial connection. The ambient angular derivative has unit coefficient. Its longitudinal part cancels against the change of normalisation in Eq. (70). The screen gradient contributes positively to the curvature deflection in the orientation of Eq. (52). The link between the local force and the integrated ray has partial formal coverage.

The [v2.0.4 review](AUDIT.md#newtonian-pair-and-source-distance) follows the Newtonian angular coefficients in Eq. (53) to the distance weight in Eqs. (54)–(56). For a source halfway to last scattering, the recombination kernel increases the foreground area in Fig. 2 by 50%. The effect on angular power depends on the source and lens distributions.

The [v2.0.3 review of Tab. II](AUDIT.md#tab-ii-and-changes-of-frame) identifies the hypotheses under which only transverse displacement and receiver aberration can carry a linear rank enhancement. For the angular part of the boost, the first-order change of ensemble power vanishes when adjacent ranks have zero cross moments. Individual skies can have a nonzero change.

The [v2.0.2 hierarchy review](AUDIT.md#hierarchy-evidence-for-v116) traces the local brightness equation and the six angular projections through T00–T05. The separate mixed-shear theorem gives the rank-two multiplier 10/7. The [T16 comparison](AUDIT.md#aligned-calculation-and-its-limits) distinguishes the coefficient residual from the action of the two stencils. The [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv) cover all 563 exports. Both frozen sources have been recovered and indexed. The [v1.1.6 source reading](AUDIT.md#programme-i-manuscript-reading) records the statements to compare with the released proofs. The [equation correspondence](evidence/programme-ii/equations.csv) and [label index](evidence/programme-ii/labels.csv) locate the statements. The applicability of these proofs to v1.2.5 remains under review. [NEXT.md](NEXT.md) is the sole live handoff. The [historical handoff](history/HANDOFF.md) preserves earlier design and progress.

**Programme I** is complete for the [released v1.8.0 source](https://github.com/timgebbie/frame-covariant-cmb-lean/releases/tag/v1.8.0). [Closing audit](AUDIT.md#scientific-scope) · [Reproduction and recovery](#reproduce) · [Eight primary claims](#programme-i--eight-primary-claims). The results and equation numbers below refer to manuscript v1.1.6 unless marked otherwise.

Both citations link to the public arXiv packages in the reproducibility repository. Programme I used `TG-FrameCovariantCMBR-v1.1.6-arxiv-overleaf.zip` for its original Lean intake. [Source recovery](SOURCE-RECOVERY.md#public-manuscript-intakes) documents the single difference in the TeX, the bibliography filename.

All eight claims and all 21 certificate groups are certified within their [stated hypotheses](CONTRACTS.md). The release retains all 563 theorem statements and their transitive axioms from [v1.7.1](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/f269a2a3727dbcf90670141ca06bc1d0455fcccb). It adds checks of the manuscript references, proof maps and historical evidence, and tests a clean build from the restored source archive. No Lean proof, physical assumption or dependency pin has changed.

For a fixed event and corresponding photon directions, the Doppler factor $\mathcal D=\gamma(1-v_a e^a)$ is positive and independent of energy. The scalar distribution gives $\widetilde\Pi(\widetilde e)=\mathcal D^4\Pi(e)$ and hence $\widetilde T(\widetilde e)=\mathcal D T(e)$ for nonnegative bolometric temperatures. The ratio in (14) also carries the factor $T_R/\widetilde T_R$. [Lean proof](CMBLean/BrightnessBoost.lean)

For a fixed physical emitter and receiver, every intermediate observer recovers the same null momentum from the measured energy and direction. The scalar arrival value is the emitted value plus the integral of the prescribed source along the selected ray. Brightness, temperature and all well-defined multipoles therefore agree in the receiver’s basis. [Endpoint proof](CMBLean/FixedEndpoint.lean)

For each PSTF brightness multipole, the scalar conformal connection in the free-streaming term gives the ambient derivative $g^a\partial\Pi/\partial e^a$ with unit coefficient, where $g_a=D_a\Phi_C$. Its longitudinal part is $\ell(g_a e^a)\Pi$ at rank $\ell$. [Connection proof](CMBLean/ConformalConnection.lean)

In (70) the upper angular basis and lower coefficients acquire reciprocal factors. Differentiating the raised coefficient along the ray cancels both the temporal normalisation term and the longitudinal spatial term of (61). The transverse derivative survives with unit coefficient at first order in the scalar geometry. [Normalisation proof](CMBLean/ConformalNormalisation.lean)

The irrotational Gauss and shear equations give (66) with the quadratic shear term retained. In the shear-free scalar sector, (63) and (64) then give $D_{\langle a}D_{b\rangle}(\Phi_C-\Phi_H)=0$. Equation (67) identifies the potentials on an injective domain, including each nonzero flat Fourier mode. [Curvature proof](CMBLean/CurvaturePotential.lean)

For a source at distance $s$, a change of direction at $r$ contributes with displacement weight $s-r$ and angular weight $(s-r)/s$. The primary signal also contains the intrinsic directional derivative at the emitter. Its coefficient is $-\Delta e_\perp(s)$ with the convention $\Delta e_\perp(0)=0$. [Line-of-sight proof](CMBLean/LineOfSight.lean)

For a straight ray with impact parameter $b>0$, the transverse point-mass gradient is absolutely integrable. Its integral is $2GM/b$. With $\Phi_H=-\Phi_A$ the signs in (52) and (62) give the same inward contribution. The signed sum is $-4GM/b$ and its magnitude is $4GM/b$ when $GM\geq0$, in units $c=1$. [Point-mass proof](CMBLean/PointMass.lean)

For the retained amplitude in (88), the cubic power coefficient is $2\mathrm{Re}(t_1\overline{t_2})$ and the quartic coefficient is $|t_2|^2+2\mathrm{Re}(t_1\overline{t_3})$. For a real temperature field the cubic expectation vanishes when the deflection is centred and independent of the joint temperature and gradient, with the stated measurability and integrability assumptions. [Remapping proof](CMBLean/RemapPower.lean)

With $\mu=\cos\theta$ and measure $d\theta/(2\pi)$ over a full turn, all odd moments vanish and the second and fourth moments are $1/2$ and $3/8$. For $\ell>0$ the angular mean of the terms through degree four in $L$ is

```math
\frac{\ell^2L^2}{2} C_\ell +
L^4\left(C_\ell+\frac{17}{16}\ell C'_\ell+\frac{3}{16}\ell^2 C''_\ell\right).
```

For $C_\ell=A\ell^{-n}$ the quartic coefficient reduces to $(n-2)(3n-8)C_\ell/16$. [Angular proof](CMBLean/CircleMoments.lean)

The [scalar covariance proof](CMBLean/SkyDerivatives.lean) gives opposite signs for the gradient pair and the temperature–Hessian pair. For a radial potential spectrum, [reflection, coordinate exchange and polar integration](CMBLean/SkyRadial.lean) give the variance in (89),

$$
R=\tfrac12\langle |\boldsymbol{\alpha}|^2\rangle=\frac{1}{4\pi}\int_0^\infty L^3 C^\psi_L\,dL.
$$

The [remapping theorem](CMBLean/SkyScalarPower.lean) now derives the Fourier synthesis of (90) at the selected separation directly from the two scalar second moments.

The scalar fields have homogeneous second moments and integrable spectral moments through order two. For each product, the derivative of the moving factor times the fixed factor has a local integrable bound. The deflection pair is independent of the joint temperature, gradient and Hessian data at both positions. Only the temperature requires second sample derivatives.

The [spectral identification theorem](CMBLean/SkyUniqueness.lean) proves that the density in (90) represents the fourth-order remapping mean at every separation. An integrable real density represents that same mean if and only if it agrees almost everywhere with (90). The change of variables gives (C1) with the same qualification. The correction may have either sign.

The [retained radial integral](CMBLean/SkyRetained.lean) cancels the quadratic contribution in (C4) against $-\ell^2 R C_\ell$ using (89). For $\ell>0$ the remaining weight is $`L^5 C^\psi_L/(2\pi)`$ multiplying $`C_\ell+17\ell C'_\ell/16+3\ell^2 C''_\ell/16`$. This is an exact identity for the retained terms.

The [radial error bound](CMBLean/SkyRadialError.lean) separates $0<L\le d<\ell$ from the tail. For fixed $\ell$ let $J_n(d)=\int_d^\infty |L^5 P_n(L)|\,dL$, with $P_n$ the lens spectrum and $J_n(0)>0$. If $d_n\to0$ and $J_n(d_n)=o(d_n^2 J_n(0))$, the [radial error in (91)](CMBLean/SkySqueezed.lean) is $o(J_n(0))$. This also covers a vanishing quartic bracket.

The radial theorem assumes integrable third and fifth moments and an integrable weighted angular mean. The temperature spectrum has a continuous extension to $\mathbb R$, is bounded on nonnegative radii, differentiable at positive arguments and twice differentiable at $\ell$. The [shifted spectrum](CMBLean/SkyLocal.lean) is $C^3$ on each $[0,d_n]$ with a common third derivative bound over all directions and cuts. [Detailed hypotheses](CONTRACTS.md#t18--quartic-kernel-and-remainder)

The [polar reduction](CMBLean/SkyPolar.lean) identifies the convolution in (C1) with the exact radial integral for every wavevector of length $\ell>0$. The angular origin is arbitrary. The polar Jacobian supplies $L$ and the full turn reduces $(2\pi)^{-2}$ to $(2\pi)^{-1}$. For a continuous temperature spectrum bounded on nonnegative radii and a measurable lens spectrum with integrable third and fifth radial moments, the proof establishes absolute integrability of both the plane slice and the weighted angular mean.

Under the [two-position covariance and independence hypotheses](CMBLean/SkyUniqueness.lean), any other representing density agrees with this radial expression almost everywhere for plane volume. A whole circle has plane measure zero, so this identification alone gives no value on a prescribed circle. The [plane error estimate and limit](CMBLean/SkyPlaneLimit.lean) now give (91) for the explicit density under the concentration and smoothness conditions above.

The [ensemble theorem](CMBLean/SkyEnsemble.lean) proves that sampling a real field at an independent measurable position preserves its mean $m_1$, second moment $m_2$ and variance $m_2-m_1^2$. The field is jointly measurable and square integrable at each position, with the same two moments everywhere. Independence is expressed by the product probability law. The position map may be many-to-one or constant.

The [integrated power theorem](CMBLean/SkyIntegratedPower.lean) gives zero integrated change when integrable spectra represent the two variances at zero separation. For the fourth-order correction in (90), the proof uses (89) to establish cancellation directly under the second spectral moment and radial potential hypotheses. Neither argument requires the squeezed approximation (91). Individual multipoles and the spatial average on a realised sky can change.

The [observation-map proof](CMBLean/SkyObservation.lean) separates transverse displacement and receiver aberration from the other five components of the map. For fixed signed shifts the remainder divided by observed rank tends to zero. This uses uniform radial, energy and longitudinal bounds and a local baryon-frame tight-coupling hypothesis through the quadrupole. The background depends only on energy. Second-order emission and collisions are accounted for separately.

The [shear proof](CMBLean/SkyShear.lean) gives the same rank weights for general STF shear, including tensor shear. A change of intermediate frames preserves the arrival variation along a common family of rays. The scalar conformal connection cannot supply a tensor polarisation contrast.

[Final v1.8.0 build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49239314136) · [Programme I pre-release verification](evidence/programme-i/verification.json) · [Printed types](evidence/sky-observation/exported-types.json) · [Transitive axioms](evidence/sky-observation/axioms.json)

### Programme I — Eight primary claims

| Claim | Target | Groups | Current evidence |
|---|---|---|---|
| C1 | General angular operator and rank couplings | T00 T01 T02 T03 T04 T05 T16 | T00 certifies local brightness transport, T01 the PSTF basis and normalisation, T02 its angular derivative and T03 the four angular reductions. T05 certifies the top-rank shear sign. T04 certifies the six simultaneous Table I projections, uniform redshift bounds and signed large-rank limits. T16 completes (78)–(85), including the finite-rank comparison. Together these groups certify C1 in their stated domains. |
| C2 | Threading change and fixed-endpoint sky | T06 T07 T08 T09 T10 T16 | T06 certifies the finite photon map and both zero-tilt derivatives. T07 certifies the fourth-power brightness law and the directional temperature factor. T08 certifies the first-order rate (9) by both routes. T09 certifies the finite-sky relabelling (73)–(75) at retained order. T16 certifies the aligned recursion (78) and the Newtonian (79) and CDM (80), (85) coefficients, their β normalisation (81), the stencil split and width limits (82), and the finite residuals (83)–(84). T10 establishes the fixed-endpoint sky for a common ray selection and prescribed scalar source. |
| C3 | Scalar acceleration plus spatial connection bending | T11 T12 T13 T15 | T11 certifies the ambient derivative in (61). T12 proves longitudinal cancellation in (70) and the first-order screen result. T13 establishes (67) on an injective domain. T15 checks the point-mass normalisation. Certified in the stated domain. |
| C4 | Source-distance efficiency | T14 T15 | T14 establishes the source weight and endpoint terms under its stated hypotheses. T15 checks the point-mass normalisation. Certified in the stated domain. |
| C5 | Conditional exhaustion of angularly enhanced terms | T20 | Certified for the nine-coordinate map under tight coupling and uniform scale bounds |
| C6 | Quartic power and squeezed cancellation | T17 T18 | Certified under the independence and moment hypotheses of T17 and the spectral, smoothness and concentration hypotheses of T18. The limit holds at fixed ℓ. |
| C7 | Independent homogeneous-remapping ensemble variance | T19 | Certified for a product law with common first and second moments and square-integrable source sections. Zero integrated change follows with the stated spectral assumptions. |
| C8 | General operator reuse for tensor shear; scalar connection excluded | T03 T10 T20 | Certified for general STF shear and fixed-endpoint variations. The scalar calculation does not determine a tensor amplitude. |

## Future situation

The [next task](NEXT.md#future-situation) is the [independent reading of v1.2.5](CONTRACTS.md#independent-claim-reviews-and-comparison). The two editions will be compared after this reading.

### Programme II extensions to the primary claims

**Under review · manuscript v1.2.5.** C9 and C10 are provisional. Once the reconciled claims and their proof contracts are accepted, [Current situation](#current-situation) will list the Programme II claims, including open ones. Each claim will carry its own [proof status](VERSION_POLICY.md#evidence-and-presentation).

| Candidate | Physical question | Prior results to examine | Extension in v1.2.5 |
|---|---|---|---|
| C9 · Exact covariance of collisionless transport | How do the streaming, angular and redshift terms transform for the same photons, and what survives at first order in the tilt? | C1, C2 | App. I, Eqs. (I1)–(I10) |
| C10 · Source-distance bias in lensing | What changes when the last-scattering deflection is applied to sources at different distances? | C3, C4 and the primary remapping in C6 | App. H, Eqs. (H1)–(H5) |

The review also covers the revised Thomson terms, emission and observer maps, tensor qualifications, aligned estimates and the statistical hypotheses of the power and variance calculations. [Proof requirements](CONTRACTS.md#programme-ii-requirements) · [Source evidence](AUDIT.md#programme-ii-source-review)

The [release policy](VERSION_POLICY.md#12-reproducibility-release-integrity-and-tagging) requires maintainer acceptance of the exact source revision and separate authorisation to tag and publish.

## From the physics to the formal proofs

Each claim below connects a physical question in Paper 1 to its manuscript anchors, Lean declarations and contract. Equation numbers follow the [frozen manuscript inventory](numbered-equations.json).

The [current proof status](#current-situation) gives the checked export count. **Certified** means the group contract holds under its recorded hypotheses, or that all mapped groups cover the claim in its stated domain. [Verification](evidence/sky-observation/verification.json) · [Certificate groups](#full-certificate-group-map)

```mermaid
flowchart TD
    C1["C1 · Angular operator"]
    C2["C2 · Frame covariance"]
    C3["C3 · Scalar bending"]
    C4["C4 · Source efficiency"]
    C5["C5 · Enhanced terms"]
    C6["C6 · Quartic power"]
    C7["C7 · Ensemble variance"]
    C8["C8 · Tensor shear"]
    C1 --> C2
    C1 --> C3
    C3 --> C4
    C2 --> C5
    C4 --> C5
    C4 --> C6
    C4 --> C7
    C1 --> C8
    C2 --> C8
    classDef certified stroke:#18713c,stroke-width:4px
    class C1,C2,C3,C4,C5,C6,C7,C8 certified
```

*Arrows connect physical questions. Heavy solid outlines mark all eight claims as certified within their stated hypotheses. Each heading repeats the status in words. Formal dependencies and assumptions are recorded in the [group contracts](CONTRACTS.md).*

### C1 — One angular operator, multiple rank couplings · CERTIFIED

**Physics.** Acceleration, shear and rotation act through the same direction-space derivative of the brightness. The redshift coefficients remain bounded; the leading angular couplings can grow with multipole rank.

```math
\begin{aligned}
K^a&=A^a+\sigma^a{}_be^b+\varepsilon^a{}_{bc}e^b\omega^c,\\
K_\perp^a&=(h^a{}_b-e^ae_b)K^b,\\
\dot\Pi+e^a D_a\Pi&=-4(\Theta/3+A_ae^a+\sigma_{ab}e^ae^b)\Pi
 +K_\perp^a\partial_{e^a}\Pi+C[\Pi].
\end{aligned}
```

| Coupling | Incoming ranks at target $\ell$ | Signed LHS coefficient / $\ell$ in the limit |
|---|---|---|
| Acceleration | $\ell-1,\ \ell+1$ | $1,\ -1/2$ |
| Shear | $\ell-2,\ \ell+2,\ \ell$ | $1,\ -1/4,\ 0$ |
| Rotation | $\ell$ | $-1$ |

**Proved — T00–T05 and T16 certified.** Differentiate the photon energy and direction along a null ray; integrate over energy with the endpoint and domination assumptions. Identify PSTF tensors with homogeneous harmonic polynomials, differentiate their sphere restriction, and project the four angular reductions against arbitrary PSTF test modes. The six Table I rows, redshift bounds and signed limits follow for $\ell\ge4$. The top-rank shear coefficient is $+(\ell+2)$ on the LHS and $-(\ell+2)$ on the RHS. The infinite-sky derivative requires the stated convergence hypotheses. For aligned data, T16 establishes (78)–(81) and (85), the exact split (82), and its width-normalized first-difference limits.

**Finite-rank comparison.** The exact residuals (83)–(85) leave a signed difference with scaled limit −1/2. Converting either centred difference to a derivative requires control of the multipole sequence across that stencil. [Lean proof](CMBLean/AlignedResidual.lean)

**Paper** (1), (6)–(7), (16)–(20), (22)–(32), Table I, (78)–(85). **Lean** [`brightness_liouville`](CMBLean/BrightnessLiouville.lean#L101), [`tensor_pstf_fixed_iff_harmonic`](CMBLean/HarmonicFixedPoints.lean#L10), [`infinite_pstf_sky_screen_split`](CMBLean/InfiniteAngularSky.lean#L71), [`t03_angular_reductions`](CMBLean/AngularReductions.lean#L11), [`hierarchy_coefficient_table`](CMBLean/HierarchyTable.lean#L59), [`hierarchy_signed_limits`](CMBLean/HierarchyTable.lean#L114), [`shear_top_hierarchy_sign`](CMBLean/ShearHierarchy.lean#L126). [T16 contract](CONTRACTS.md#t16--aligned-coefficients-and-residual).

### C2 — Different threadings, the same fixed-endpoint sky · CERTIFIED

**Physics.** Newtonian acceleration and CDM shear represent direction changes in different threadings. Equation (9) gives the retained first-order rate shift. The comparison holds the physical emitter and receiver fixed and expresses the sky in the same receiver frame.

```math
\widetilde K_\perp^a-K_\perp^a\simeq
 \left(\frac{d v^a}{dt}+Hv^a\right)_\perp \qquad (9)
```

At the level of the aligned multipoles, with $f_\ell=\beta_\ell\tau_\ell$:

```math
\begin{aligned}
N_\ell&=c^N_+f_{\ell+1}-c^N_-f_{\ell-1},\\
C_\ell&=c^C_+f_{\ell+2}-c^C_-f_{\ell-2}+P_\ell f_\ell,\\
P_\ell&=\frac{\ell(\ell+1)}{(2\ell-1)(2\ell+3)}.
\end{aligned}
```

Here $N_\ell$ and $C_\ell$ denote the projected Newtonian and CDM angular terms per unit acceleration and shear. The four $c_\pm$ come from (81), and $P_\ell$ from (85).

**Proved — T06–T10 and T16 certified.** The finite observer map reconstructs the same null momentum and its zero-tilt derivatives give (D1)–(D2). [Photon map](CMBLean/PhotonBoost.lean)

For one scalar distribution, the energy substitution $\widetilde E=\mathcal D E$ contributes three powers of $\mathcal D$ from the moment and one from the integration measure. For $\mathcal D=\gamma(1-v_a e^a)$ the exact laws are

```math
\widetilde\Pi(\widetilde e)=\mathcal D^4\Pi(e),\qquad
\widetilde T(\widetilde e)=\mathcal D T(e),\qquad
\frac{\widetilde T(\widetilde e)}{\widetilde T_R}
=\mathcal D\,\frac{T_R}{\widetilde T_R}\,\frac{T(e)}{T_R}.
```

The last identity displays both reference temperatures in (14). Equation (73) uses the retained-order approximation. [Brightness and temperature proof](CMBLean/BrightnessBoost.lean)

At first order about FLRW, differentiating the two direction equations (D3) on the original screen gives $P(\nabla_u v+\nabla_e v+Hv)$. The variation of the observer projector contributes $-EH\,Pv$ before division by $-E$. The acceleration, shear and vorticity terms in (8) give the same rate independently. [Lean proof](CMBLean/MovingScreen.lean)

At the order retained in (73), the common label shifts the dipole by $-v_a$ and preserves all higher multipoles. Undoing the change of argument adds $v_\perp^a\partial_{e^a}\tau$. For a finite PSTF sky, the lower and upper neighbours in (75) have coefficients $-(\ell-1)$ and $(\ell+1)(\ell+2)/(2\ell+3)$ for $\ell\ge2$. At rank one the quadrupole contraction has coefficient $6/5$. [Relabelling proof](CMBLean/MultipoleRelabelling.lean)

The aligned PSTF recurrence, the Newtonian and CDM projections and the exact norm ratios give (78)–(81). The off-centre and central coefficients are established for the specified ranks and arbitrary multipole amplitudes (Newtonian $\ell\ge2$, CDM $\ell\ge4$). For common targets $\ell\ge4$, (82) retains the centred second difference. Its two first-difference weights, multiplied by their stencil widths and divided by $\ell$, both tend to one.

**Fixed endpoints.** The two descriptions require solutions on the same ray, including a common branch choice at a caustic. The receiver equality holds at every rank. The explicit reduction of (20) uses the local transport hypotheses and a finite PSTF sky. [Hierarchy proof](CMBLean/ReceiverHierarchy.lean)

**Paper** (9), (14), (53), §VI B, (73)–(85), Appendix D. **Lean** [`aligned_lambda_recurrence`](CMBLean/AlignedRecurrence.lean#L22), [`aligned_newtonian_beta_coefficient`](CMBLean/AlignedBeta.lean#L16), [`aligned_cdm_beta_coefficient`](CMBLean/AlignedBeta.lean#L37), [`aligned_cdm_preserving_identity`](CMBLean/AlignedCDM.lean#L160). [`aligned_stencil_split`](CMBLean/AlignedStencil.lean#L15) · [`aligned_stencil_width_limits`](CMBLean/AlignedStencil.lean#L29) · [T06–T10 contracts](CONTRACTS.md#t06--exact-photon-frame-map).

### C3 — Two contributions to scalar gravitational bending · CERTIFIED

**Physics.** In the weak-field scalar Newtonian threading, acceleration bends the photon direction; the perturbation of the spatial connection supplies the curvature contribution. They enter the same angular operator.

```math
\Delta e_\perp\big|_K=-\int_0^{\chi_{\ast}}\nabla_\perp\Phi_A\,d\chi,
\qquad
\Delta e_\perp\big|_{\mathrm{sections}}=+\int_0^{\chi_{\ast}}\nabla_\perp\Phi_C\,d\chi.
```

**Proved — T11 certified.** Each upper index contributes once to (57). Contracting with the symmetric angular basis gives the factor $\ell$. For $\ell\ge 2$, a single contraction and a projected metric insertion give the two coefficients in (60), $\ell^2/(2\ell-1)$ and $\ell(\ell-1)/(2\ell-1)$. The radial identity at degree $\ell-1$ makes the two lower-rank pairings equal. Their combined coefficient is $\ell$, exactly the factor in the ambient derivative (61). The scalar has an empty slot sum. The dipole uses only the scalar basis.

For a single rank, the split (26) therefore gives

```math
g^a\frac{\partial\Pi}{\partial e^a}
= g_{\perp}^{a}\frac{\partial\Pi}{\partial e^a}
+ \ell(g_a e^a)\Pi .
```

[`upper_connection_slots`](CMBLean/ConformalConnection.lean#L51) · [`conformal_two_terms`](CMBLean/ConformalConnection.lean#L200) · [`conformal_streaming_split`](CMBLean/ConformalConnection.lean#L289)

**Proved — T12 certified.** At rank $\ell$, the angular basis in (70) scales by $e^{-\ell\Phi_C}$. Equality of the same brightness mode on corresponding unit skies fixes the lower coefficient factor $e^{+\ell\Phi_C}$. Raising each index contributes $e^{-2\Phi_C}$, so the raised coefficient carries $e^{-\ell\Phi_C}$.

In the nonrotating comparison, the ray derivative of $\Phi_C$ splits into $\dot\Phi_C+e^ag_a$. The following three terms multiply the same reference brightness mode. They come from differentiating the raised coefficient, transporting its indices in time and applying the spatial connection in (61), respectively.

```math
-\ell(\dot\Phi_C+e^a g_a)+\ell\dot\Phi_C+\ell e^a g_a=0 .
```

For corresponding directions and a fixed gradient covector, the screened derivative acquires the exact factor $e^{-\Phi_C}$. Since $g_a=D_a\Phi_C$ is already first order, this factor changes the screen contribution only at second order.

[`conformal_lower_coefficient`](CMBLean/ConformalNormalisation.lean#L47) · [`conformal_raised_rate`](CMBLean/ConformalNormalisation.lean#L91) · [`conformal_transport_cancellation`](CMBLean/ConformalNormalisation.lean#L126) · [`conformal_screen_first_order`](CMBLean/ConformalNormalisation.lean#L197)

**Proved — T13 certified.** The irrotational Gauss and shear equations give (66) with the quadratic shear term retained. In the shear-free scalar sector, (63) and (64) then give $D_{\langle a}D_{b\rangle}(\Phi_C-\Phi_H)=0$. Equation (67) identifies the potentials on an injective domain, including each nonzero flat Fourier mode. [Curvature proof](CMBLean/CurvaturePotential.lean)

On a flat patch $a+v_i x^i+k|x|^2$ has vanishing PSTF Hessian and ordinary Hessian trace $6k$. The PSTF equation alone therefore leaves the isotropic part undetermined. No boundary condition is imposed to remove these modes.

**Proved — T15 certified.** For a straight ray with impact parameter $b>0$, the transverse point-mass gradient is absolutely integrable. Its integral is $2GM/b$. With $\Phi_H=-\Phi_A$ the signs in (52) and (62) give the same inward contribution. The signed sum is $-4GM/b$ and its magnitude is $4GM/b$ when $GM\geq0$, in units $c=1$. [Point-mass proof](CMBLean/PointMass.lean)

**Paper** (52), (57)–(67), (70), Appendix F. **Contracts** [T11](CONTRACTS.md#t11--conformal-spatial-connection), [T12](CONTRACTS.md#t12--conformal-normalisation-cancellation), [T13](CONTRACTS.md#t13--scalar-curvature-potential), [T15](CONTRACTS.md#t15--point-mass-normalisation). 

### C4 — The source-distance lensing efficiency · CERTIFIED

**Physics.** The direction derivative contains a transverse displacement of the emitting surface as well as an intrinsic emission-direction term. The displacement weights a foreground deflection by its distance from the particular source.

```math
\psi(\boldsymbol\theta)=-\int_0^{\chi_{\ast}}d\chi\,
\frac{\chi_{\ast}-\chi}{\chi_{\ast}\chi}(\Phi_A-\Phi_H)
(\chi\boldsymbol\theta,\eta_0-\chi).
```

**Proved — T14 certified.** For a source at distance $s$, a change of direction at $r$ contributes with displacement weight $s-r$ and angular weight $(s-r)/s$. The primary signal also contains the intrinsic directional derivative at the emitter. Its coefficient is $-\Delta e_\perp(s)$ with the convention $\Delta e_\perp(0)=0$. [Line-of-sight proof](CMBLean/LineOfSight.lean)

The scalar Born force is $\nabla_\perp(\Phi_A-\Phi_H)$ on the T13 domain. In (87) the angular derivative supplies a factor $r$ at $r>0$. For distributed sources the exchange of integration order requires absolute integrability of the weighted field on $0<r\leq s\leq s_{\max}$. The proof of (68) uses the product rule for the angular covector evaluated on the accumulated deflection. Differentiating the remaining distance times the deflection yields (69) without assuming the triangular identity.

**Proved — T15 certified.** The [point-mass integral](CMBLean/PointMass.lean) checks the full-ray normalisation. The weight for each finite source follows separately from T14.

**Paper** (54)–(56), (68)–(69), (87), Appendix F. **Contracts** [T14](CONTRACTS.md#t14--line-of-sight-efficiency), [T15](CONTRACTS.md#t15--point-mass-normalisation).

### C5 — Which terms are angularly enhanced? · CERTIFIED

**Physics.** At retained almost-FLRW order, high angular rank can enhance lensing and receiver aberration. The classification is conditional on the observation map and scale assumptions, rather than an unrestricted statement about all radiation processes.

```math
\delta\tau_{\mathrm{enhanced}}\sim
\delta x_\perp\cdot\nabla_\perp\tau+
\delta e_{R,\perp}\cdot\partial_e\tau
\quad\text{(schematic; signed shifts).}
```

**Proved — T20 certified.** The mixed coefficient is the first derivative of the field applied to the signed shift. Its nine entries comprise two transverse position shifts, one radial shift, two intrinsic angles, fractional energy, two transverse receiver velocities and one longitudinal velocity. Only the two screen pairs can carry a term linear in observed rank. For a fixed shift, the other five contributions are uniformly bounded when the radial, energy and longitudinal derivatives are bounded and the intrinsic pattern has frequencies at most two with bounded sine coefficients. The intrinsic cutoff is in the baryon frame. Collisions and second-order emission enter separately.

**Paper** Tables II and IV, §V H, Appendices E and G. **Lean** [Nine components and rank bound](CMBLean/SkyObservation.lean) · [T20](CONTRACTS.md#t20--conditional-enhanced-term-classification).

### C6 — Quartic power and squeezed cancellation · CERTIFIED

**Physics.** The leading brightness perturbation due to lensing remapping is second order in perturbation amplitude, but its leading power correction is fourth order for an independent, centred deflection. In the paper the leading $\ell^2$ contributions cancel in the squeezed, smooth-spectrum regime, leaving a spectral-shape-dependent term.

```math
\Delta C_\ell\simeq\frac{1}{2\pi}\int dL\,L^5 C_L^\psi
\left(C_\ell+\frac{17}{16}\ell C'_\ell+
\frac{3}{16}\ell^2 C''_\ell\right).
```

**Proved — T17 certified.** For the retained amplitude in (88), the cubic power coefficient is $2\mathrm{Re}(t_1\overline{t_2})$ and the quartic coefficient is $|t_2|^2+2\mathrm{Re}(t_1\overline{t_3})$. For a real temperature field the cubic expectation vanishes when the deflection is centred and independent of the joint temperature and gradient, with the stated measurability and integrability assumptions. [Remapping proof](CMBLean/RemapPower.lean)

The fourth-order contraction contains both the gradient product and the temperature times the Hessian. The proof factors its expectation by assuming that the deflection is independent of the temperature, gradient and Hessian taken jointly. The vanishing of the cubic mean alone does not imply that factorisation.

**Proved — T18 certified under the stated hypotheses.** With $\mu=\cos\theta$, the full-circle integral gives zero for all odd moments and $1/2$ and $3/8$ for the second and fourth moments. Applied to the retained product in (C4), the quadratic term averages to $\ell^2L^2 C_\ell/2$, the cubic term vanishes and the quartic coefficient is the bracket above. For $C_\ell=A\ell^{-n}$ this coefficient vanishes at $n=2$ and $n=8/3$.

The mean fourth-order term at separation $r$ in the product of two copies of (88) equals the Fourier synthesis of the correction in (90) under the covariance hypotheses below. The gradient product gives the squared kernel. The two temperature–Hessian terms each supply half of $-\ell^2 R C_\ell$. The substitution $\boldsymbol{L}=\boldsymbol{\ell}-\boldsymbol{\ell}'$ gives (C1). [Two-position proof](CMBLean/SkyPairPower.lean) · [Fourier proof](CMBLean/SkySpectrum.lean)

The deflection pair is independent of the joint source data at both positions. The proof assumes the indicated products are integrable, the same-position deflection covariance is $R\delta_{ij}$, and the differentiated two-point functions have the stated spectral representations. Integrable second spectral moments justify the convolution and its synthesis with $d^2 k/(2\pi)^2$. The component identity holds almost everywhere.

The [scalar covariance proof](CMBLean/SkyDerivatives.lean) gives opposite signs for the gradient pair and the temperature–Hessian pair. For a radial potential spectrum, [reflection, coordinate exchange and polar integration](CMBLean/SkyRadial.lean) give the variance in (89),

$$
R=\tfrac12\langle |\boldsymbol{\alpha}|^2\rangle=\frac{1}{4\pi}\int_0^\infty L^3 C^\psi_L\,dL.
$$

The [remapping theorem](CMBLean/SkyScalarPower.lean) now derives the Fourier synthesis of (90) at the selected separation directly from the two scalar second moments.

The scalar fields have homogeneous second moments and integrable spectral moments through order two. For each product, the derivative of the moving factor times the fixed factor has a local integrable bound. The deflection pair is independent of the joint temperature, gradient and Hessian data at both positions. Only the temperature requires second sample derivatives.

The [spectral identification theorem](CMBLean/SkyUniqueness.lean) proves that the density in (90) represents the fourth-order remapping mean at every separation. An integrable real density represents that same mean if and only if it agrees almost everywhere with (90). The change of variables gives (C1) with the same qualification. The correction may have either sign. For this identification the independence hypothesis holds at every pair of positions.

The [retained radial integral](CMBLean/SkyRetained.lean) cancels the quadratic contribution in (C4) against $-\ell^2 R C_\ell$ using (89). For $\ell>0$ the remaining weight is $`L^5 C^\psi_L/(2\pi)`$ multiplying $`C_\ell+17\ell C'_\ell/16+3\ell^2 C''_\ell/16`$. This is an exact identity for the retained terms.

The [radial error bound](CMBLean/SkyRadialError.lean) separates $0<L\le d<\ell$ from the tail. For fixed $\ell$ let $J_n(d)=\int_d^\infty |L^5 P_n(L)|\,dL$, with $P_n$ the lens spectrum and $J_n(0)>0$. If $d_n\to0$ and $J_n(d_n)=o(d_n^2 J_n(0))$, the [radial error in (91)](CMBLean/SkySqueezed.lean) is $o(J_n(0))$. This also covers a vanishing quartic bracket. The radial theorem assumes integrable third and fifth moments and an integrable weighted angular mean. The temperature spectrum has a continuous extension to $\mathbb R$, is bounded on nonnegative radii, differentiable at positive arguments and twice differentiable at $\ell$. The [shifted spectrum](CMBLean/SkyLocal.lean) is $C^3$ on each $[0,d_n]$ with a common third derivative bound over all directions and cuts. [Detailed hypotheses](CONTRACTS.md#t18--quartic-kernel-and-remainder)

The [polar reduction](CMBLean/SkyPolar.lean) identifies the convolution in (C1) with the exact radial integral for every wavevector of length $\ell>0$. The angular origin is arbitrary. The polar Jacobian supplies $L$ and the full turn reduces $(2\pi)^{-2}$ to $(2\pi)^{-1}$. For a continuous temperature spectrum bounded on nonnegative radii and a measurable lens spectrum with integrable third and fifth radial moments, the proof establishes absolute integrability of both the plane slice and the weighted angular mean.

**Scope of (91).** The [plane theorem](CMBLean/SkyPlaneLimit.lean) transfers the bound and the fixed-multipole limit above to the explicit density. A general large-ℓ limit would require separate hypotheses. Under the [two-position covariance and independence hypotheses](CMBLean/SkyUniqueness.lean), any other representing density agrees with this radial expression almost everywhere for plane volume. A whole circle has plane measure zero, so this identification alone gives no value on a prescribed circle.

**Paper** (88)–(91), §VII, (C1)–(C4) of Appendix C (not claim IDs). **Lean** [`quartic_coefficient`](CMBLean/Quartic.lean#L15), [`quartic_moment_substitution`](CMBLean/Quartic.lean#L28), [circle_retained and circle_quartic_power_law](CMBLean/CircleMoments.lean). [T17](CONTRACTS.md#t17--cubic-cancellation-and-quartic-scaling) · [T18](CONTRACTS.md#t18--quartic-kernel-and-remainder).

### C7 — Remapping redistributes power without adding ensemble variance · CERTIFIED

**Physics.** A remapped direction samples the source at a random position. If the position is independent of the source and the first two source moments are spatially constant, averaging over positions leaves both moments unchanged.

```math
\begin{aligned}
\mathbb E[T(B)]&=m_1,\qquad \mathbb E[T(B)^2]=m_2,\\
\mathrm{Var}[T(B)]&=\mathrm{Var}[T(x)]=m_2-m_1^2 .
\end{aligned}
```

**Proof.** For each fixed position, the source has integrable square. The common second moment bounds the integral of the squared sample on the product space. Fubini then gives both moments by integrating over the source first. The position law may have atoms. The proof uses neither invertibility nor preservation of area. [One-point theorem](CMBLean/SkyEnsemble.lean)

**Integrated power.** If integrable source and remapped spectra represent the two variances at zero separation, the common Fourier weight gives $\int d^2 k\,\Delta C(k)=0$. For the fourth-order expression in (90), the [direct calculation](CMBLean/SkyIntegratedPower.lean) uses the radial deflection covariance in (89) and integrable second spectral moments. The gradient and Hessian contributions cancel at zero separation. The calculation does not use the approximation (91).

**Scope.** Individual multipoles can change. The ensemble theorem gives no conservation law for the spatial integral of a particular realisation.

**Paper** §VII, unnumbered *Power is conserved* passage and (89)–(90). **Lean** [T19](CONTRACTS.md#t19--ensemble-variance) · [Verification](evidence/sky-ensemble/verification.json).

### C8 — Reuse of the general angular operator for tensor shear · CERTIFIED

**Physics.** The shear contribution to the angular operator does not require scalar alignment. A general STF shear, including a tensor contribution, can enter it. The scalar conformal spatial-connection calculation does not supply the tensor lensing amplitude.

```math
\mathcal A_\sigma[\Pi]=
(h^a{}_b-e^ae_b)\sigma^b{}_ce^c\,\partial_{e^a}\Pi
\quad\text{(shear part of (19)–(20)).}
```

**Proved — shared T03 and T10 certified.** For arbitrary STF shear in a three-dimensional rest space, derive the rank-raising, mixed and double-contraction angular identities without selecting a scalar wavevector. Scalar and dipole boundaries have separate proofs.

**Proved — T20 certified.** Combining the projected derivative with the two shear rows gives the same rank weights for any STF shear. T10 preserves the variation of the arrival trace along a family of common selected rays. The conformal metric identity forces equal diagonal rates on all unit directions, excluding a nonzero polarisation contrast. The Newtonian threading is shear-free for scalar modes only. No tensor lensing amplitude is inferred.

**Paper** (19)–(20), (27)–(30), §VI B, Tables II and IV, Appendix E. **Lean** [`t03_angular_reductions`](CMBLean/AngularReductions.lean#L11) · [boundary evidence](evidence/angular-reductions/verification.json) · [T10](CONTRACTS.md#t10--fixed-endpoint-frame-covariance) · [Tensor boundary](CMBLean/SkyShear.lean) · [T20](CONTRACTS.md#t20--conditional-enhanced-term-classification).

---

**Verification.** The [printed types](evidence/sky-observation/exported-types.json) and [transitive axioms](evidence/sky-observation/axioms.json) cover every exported theorem. The [fidelity audit](AUDIT.md) relates the formal hypotheses to the [frozen source](SOURCE-RECOVERY.md).

## Full certificate-group map

**Programme I · manuscript v1.1.6.**

T00–T20 are certified within their stated domains. This table gives principal anchors. The [group index](certificate-groups.csv) includes supporting equations and sections, source lines, contract links and available evidence.

| Group | Claims | Equations / tables | Current status |
|---|---|---|---|
| T00 | C1 | 1; 17–20 | Certified under the local ray, chart and domination hypotheses. [Evidence](evidence/brightness-liouville/verification.json) |
| T01 | C1 | 23; 24; 7; 6; 32; III | Certified for every rank. [Contract and theorem index](CONTRACTS.md#t01--pstfpolynomial-equivalence) |
| T02 | C1 | 25; 26 | Certified for finite skies and for infinite skies under the stated convergence hypotheses. [Evidence](evidence/infinite-angular-sky/verification.json) |
| T03 | C1 C8 | 27; 28; 29; 30 | Certified for all ranks. [Joint theorem](CMBLean/AngularReductions.lean) · [Boundary theorems and evidence](evidence/angular-reductions/verification.json) |
| T04 | C1 | 16; I | Certified for ℓ≥4. [Verification](evidence/hierarchy-table/verification.json) |
| T05 | C1 | 16; 22; I | Certified for ℓ≥4. [Verification](evidence/shear-top-hierarchy/verification.json) |
| T06 | C2 | VI B; D1; D2 | Certified for a fixed photon at one event and a subluminal spatial boost. [Verification](evidence/photon-boost/verification.json) |
| T07 | C2 | VI B; 14 | Certified for an integrable third energy moment and corresponding directions. [Verification](evidence/brightness-boost/verification.json) |
| T08 | C2 | 8; 9; 76; D3; D4; D5 | Certified at first order about FLRW under the local direction and kinematic hypotheses. [Verification](evidence/moving-screen/verification.json) |
| T09 | C2 | 53; 73; 74; 75 | Certified for finite PSTF skies at retained order, including the dipole. [Verification](evidence/multipole-relabelling/verification.json) |
| T10 | C2 C8 | VI B | Certified for a common selected null flow, emission data and prescribed scalar source with fixed physical endpoints. [Verification](evidence/fixed-endpoint/verification.json) |
| T11 | C3 | 57; 58; 59; 60; 61 | Certified for each PSTF rank in the first-order scalar conformal sector. [Verification](evidence/conformal-connection/verification.json) |
| T12 | C3 | 70 | Certified for a differentiable ray and a nonrotating scalar conformal comparison at each rank. [Verification](evidence/conformal-normalisation/verification.json) |
| T13 | C3 | 63; 64; 65; 66; 67; E1 | Certified for the irrotational reduction and restricted scalar identification. [Verification](evidence/curvature-potential/verification.json) |
| T14 | C4 | 54; 55; 56; 68; 69; 87 | Certified for the primary chain rule, emitter term, individual source weight and integrable distributed sources. [Verification](evidence/line-of-sight/verification.json) |
| T15 | C3 C4 | 52; 62; F | Certified for positive impact parameter on the weak-field straight ray. [Verification](evidence/point-mass/verification.json) |
| T16 | C1 C2 | 78–85 | Certified for (78)–(85) in their stated rank ranges. [Verification](evidence/aligned-residual/verification.json) |
| T17 | C6 | 88; VII | Certified for the retained amplitude and the independent, centred deflection model. [Verification](evidence/remap-power/verification.json) |
| T18 | C6 | 90; 91; C1; C2; C3; C4 | Certified for the explicit correction with the stated covariance, integrability and regularity assumptions and a concentrating family at fixed ℓ. Other densities agree almost everywhere. [Verification](evidence/sky-polar/verification.json) |
| T19 | C7 | VII; 89; 90 | Certified for the one-point ensemble variance and, under separate spectral assumptions, zero integrated change. [Verification](evidence/sky-ensemble/verification.json) |
| T20 | C5 C8 | Tables II, IV; §V H; Apps. E, G | Certified under the map and scale hypotheses with general STF operator reuse. [Verification](evidence/sky-observation/verification.json) |

The [machine-readable theorem map](theorem-map.json) and its [CSV equivalent](theorem-map.csv) give the complete export list. Each row records the scope and outstanding work at the build linked in that row. A theorem row identifies its primary claim. The [claim index](claim-coverage.csv) and group table also record shared results, including T03 for C1 and C8. See the [printed types](evidence/sky-observation/exported-types.json) and [transitive axioms](evidence/sky-observation/axioms.json) for the accepted build.

## Scientific boundary

The immutable v1.1.6 manuscript archive has SHA-256 `bf58004fc640f9c55f4eb2853f2124f01f300d24fe6efaf15fcabf76b929635f`. The proofs retain its strict 1+3 formulation. [Historical forecasts](history/PROJECT-FORECAST.md) are planning estimates, not evidence of proof completion.

A kernel-checked theorem certifies its formal statement under its recorded hypotheses. It does not by itself establish that the definitions represent the manuscript's intended physics. The theorem map and historical six-part audits record that separate fidelity obligation. C1–C8 are certified within their respective physical and analytic hypotheses. The numerical cosmology implementation is outside scope.

## Repository structure

| Path | Contents |
|---|---|
| `CMBLean/` | Rest-space angular calculus, arbitrary-rank PSTF tensors and equation reductions |
| `Audit.lean` | Printed types and transitive axioms for every exported theorem |
| `theorem-map.csv` / `.json` | Theorem-to-equation map, hypotheses and limitations |
| `CONTRACTS.md` | Specifications for the 21 full certificate groups and Programme II review and proof requirements |
| `AUDIT.md` | Historical six-part fidelity and scope reviews and Programme II source review |
| `evidence/` | Retained build, type and axiom evidence |
| `scripts/ci-build.sh` | Pinned cloud build and axiom inspection |
| `scripts/check-editions.py` | Verify both public manuscript intakes and recover the TeX sources |
| `scripts/check-release.py` | Programme I evidence checks, source packaging and restoration |

## Reproduce

To recover both manuscripts from the pinned public repository, use Git and Python 3.10 or newer. Run `python3 scripts/check-editions.py --extract ../paper1-intakes` with a new destination. [Source recovery](SOURCE-RECOVERY.md#public-manuscript-intakes) explains the different v1.1.6 archive names.

Use Linux, Python 3.10 or newer, Git and Lean 4.19.0 via Elan. The first build needs network access for the pinned dependencies and Mathlib cache. From the repository root, check the records and rebuild the library.

```bash
python3 scripts/check-release.py
bash scripts/ci-build.sh
```

From a clean Git checkout, `python3 scripts/check-release.py --rebuild` also packages the tracked files, restores them in an empty directory, compares every byte and runs the same build there. GitHub Actions uses this route for v1.8.x and v2.0.x review checkpoints. The build checks the dependency lock, printed theorem types and transitive axioms. [Recovery instructions](SOURCE-RECOVERY.md#programme-i-release-candidate) include the source ZIP checksum and the separate manuscript check. The cloud workflow requires no Windows installation.

## Contributors

| Contributor | Role |
|---|---|
| Tim Gebbie | Manuscript author, scientific direction and project decisions |
| OpenAI Codex (AI assistant) | Assisted theorem specification, Lean implementation and debugging, audit documentation and cloud-build orchestration |

AI-assisted commits use the Git trailer below. This records tool assistance; it does not add an author to the manuscript or imply OpenAI endorsement.

```text
Co-authored-by: OpenAI Codex (AI assistant) <noreply@openai.com>
```

The README records this contribution explicitly; display in GitHub's account-based contributor interface is not guaranteed. See [CONTRIBUTING.md](CONTRIBUTING.md) for the attribution convention.

## AI disclaimer

OpenAI Codex, accessed through ChatGPT, assisted with the code, proof scripts and documentation in this repository. AI-generated statements and explanations may contain errors. Proof acceptance is recorded through Lean's kernel-checked builds and transitive axiom reports; this does not replace review of definitions, hypotheses, manuscript fidelity or physical interpretation. Scientific interpretation and release decisions remain the responsibility of the human maintainer. No AI system is credited as an author of the manuscript, and no endorsement by OpenAI is implied.
