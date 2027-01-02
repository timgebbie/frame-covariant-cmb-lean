# Frame-covariant CMB Lean certification bundle

## Formal verification code and evidence for Programme I

> Tim Gebbie, **Frame covariance of CMBR lensing in the exact 1+3 covariant radiation hierarchy.**
>
> [arXiv:astro-ph/9912072v4](https://arxiv.org/abs/astro-ph/9912072v4) · **Lean v1.8.0 · Released** · manuscript v1.1.6 · [Zenodo DOI](https://doi.org/10.5281/zenodo.25182502)
>
> Frozen manuscript baseline: [`TG-FrameCovariantCMBR-v1.1.6-arxiv.zip`](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source/source-v1.1.6/TG-FrameCovariantCMBR-v1.1.6-arxiv.zip).

[Resume on main](NEXT.md) · [Physics and proofs](#from-the-physics-to-the-formal-proofs) · [Contracts](CONTRACTS.md) · [Fidelity audit](AUDIT.md) · [Frozen intake](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source/source-v1.1.6) · [Version policy](VERSION_POLICY.md) · [Reproduce](#reproduce)

## Formal verification code and evidence for Programme II

> Tim Gebbie, **Frame covariance of CMBR lensing in the exact 1+3 covariant radiation hierarchy.**
>
> [arXiv:astro-ph/9912072v5](https://arxiv.org/abs/astro-ph/9912072v5) · **Lean v2.4.3 · Development** · manuscript v1.2.5
>
> Frozen manuscript baseline: [`TG-FrameCovariantCMBR-v1.2.5-arxiv.zip`](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source/source-v1.2.5/TG-FrameCovariantCMBR-v1.2.5-arxiv.zip).

[Resume on main](NEXT.md) · [Physics and proofs](#programme-ii--physics-and-proofs) · [Primary claims](#programme-ii--primary-claims) · [Contracts](CONTRACTS.md#programme-ii-requirements) · [Fidelity audit](AUDIT.md#programme-ii-source-review) · [Frozen intake](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source/source-v1.2.5) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Reproduce](#reproduce)

**Paper 1 editions.** Programme I uses **arXiv v4 (manuscript v1.1.6)**. Programme II uses **arXiv v5 (manuscript v1.2.5)**. Equation, section, table, figure and appendix numbers follow the edition named in the heading or column. Comparisons identify both editions. [Reference convention](VERSION_POLICY.md#paper-1-references)

## Current situation

**Programme II remains in development.** All ten primary claims (C1–C10) are certified under their stated hypotheses. The claim diagram reports those ten results. The [wider review of Paper 1 v5](PROOF-ORDER.md#contract-review-at-v240) still includes aligned source estimates, finite-path bending and checks on the scalar, tensor and statistical arguments.

The [v2.4.3 proof build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/53319124146) checks **921 Lean declarations**. Programme I retains its 563 released results. The [358 Programme II results](#programme-ii--primary-claims) cover finite velocity projection in T21, unpolarised Thomson scattering in T22, the observation map in T23, the distance dependence of the lensing potential in T24, distributed remapping and mode power in T25, collisionless transport to a fixed receiver in T26, relative redshift and brightness transport in T27, and the first variation of transport and fixed-rank angular and bolometric projections in T28. T29 gives the two low CDM rows in Fig. 3. T30 gives the trace count in App. B and the common-axis products in App. J. [Edition comparison](AUDIT.md#step-4-reconciliation) · [Proof order](PROOF-ORDER.md)

The table below summarises the [review of the v4 evidence](AUDIT.md#reconciliation-of-exports-and-claim-links).

| Observations | Physical target | Claims | Current evidence |
|---|---|---|---|
| [V4-001–026](AUDIT.md#threading-and-weyl-projections) | Frame covariance | C2 | A tilt changes the direction assigned to a photon. For the same ray, emission and source data, a fixed receiver measures the same sky. |
| [V4-027–076](AUDIT.md#hierarchy-evidence-for-v116) | Multipole couplings | C1 | Acceleration, shear and vorticity act through a single angular derivative. Its coefficients can grow linearly with $\ell$, while the redshift coefficients stay bounded. |
| [V4-077–105](AUDIT.md#newtonian-pair-and-source-distance) | Lensing and source distance | C3 C4 | In the scalar Born approximation, acceleration and spatial curvature contribute equally when $\Phi_H=-\Phi_A$. A lens at distance $r$ contributes with weight $(s-r)/s$ for a source at $s>r$. |
| [V4-106–123](AUDIT.md#fig-3-and-the-cdm-shear-triple) | Newtonian and CDM frames | C1 C2 | For aligned scalar modes at $\ell\geq4$, Newtonian acceleration couples $\ell$ to $\ell\pm1$, while CDM shear couples it to $\ell$ and $\ell\pm2$. |
| [V4-124–137](AUDIT.md#remapping-and-fourth-order-power) | Lensed power spectrum | C6 C7 | Lensing can redistribute power among multipoles. If the deflection is independent of the source and the source has common finite first and second moments, the ensemble variance is preserved. |
| [V4-138–164](AUDIT.md#table-iv-and-the-nine-components) | Tensor shear and large $\ell$ | C5 C8 | Tensor shear has the same angular weights as scalar shear. Under the stated bounds, only the contributions from transverse displacement and observer aberration can grow linearly with $\ell$. |

The [review index](AUDIT.md#v4-review-index) gives the checkpoints and counts for each range. The [observations](evidence/programme-ii/v1.1.6-evidence.csv), [evidence links](evidence/programme-ii/v1.1.6-links.csv) and [compiled references](evidence/programme-ii/v1.1.6-dependencies.csv) record the scope of each result.

[Source recovery](SOURCE-RECOVERY.md#public-manuscript-intakes) · [Equation correspondence](evidence/programme-ii/equations.csv) · [Label index](evidence/programme-ii/labels.csv) · [Live handoff](NEXT.md) · [Earlier history](history/HANDOFF.md)

**Programme I** is complete for the [released v1.8.0 source](https://github.com/timgebbie/frame-covariant-cmb-lean/releases/tag/v1.8.0). [Closing audit](AUDIT.md#scientific-scope) · [Reproduction and recovery](#reproduce) · [Eight primary claims](#programme-i--eight-primary-claims). The following results through the eight-claim table refer to **Paper 1 v4 · manuscript v1.1.6**.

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

**Paper 1 · arXiv v4 · manuscript v1.1.6.**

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

### Programme II — Primary claims

**Paper 1 · arXiv v5 · manuscript v1.2.5.** [T21](CONTRACTS.md#t21) is certified for a finite sky. [T22](CONTRACTS.md#t22) is certified under the stated kernel, frame and expansion hypotheses. [T23](CONTRACTS.md#t23) is certified under the stated response bounds. T24 is CERTIFIED for the flat scalar Born calculation with a common observer prescription. T25 is CERTIFIED for the source and mode comparisons below. T26 is CERTIFIED on the common domain of the selected rays. T27 is CERTIFIED for the positive energies and integrable spectra specified below. T28 is CERTIFIED at fixed rank under the differentiability and mode hypotheses below. T29 is CERTIFIED for the aligned angular response at ranks two and three. T30 is CERTIFIED for the labelled contractions and local common-axis products. The following results use the v5 equation numbers. [Proof details](#programme-ii--physics-and-proofs) · [Group map](#programme-ii--certificate-groups)

For a finite sky, multiplication by the radial velocity couples rank $\ell$ to its two neighbours. In Eq. (40) the lower weight is one and the upper weight is $(\ell+1)/(2\ell+3)$. At rank four this gives $5/11$. The limiting value $1/2$ used in Paper 1 v4 Eq. (40) would overstate that contribution by $1/22$ times the contracted input. [Finite projection](CMBLean/FiniteVelocity.lean) · [Rank-four proof](CMBLean/FiniteVelocity.lean#L31)

The monopole has zero angular derivative. At rank one, the angular term is $6/5$ times the contraction of the quadrupole with the velocity. Eq. (64) uses the Newtonian input dipole. Substituting the CDM dipole adds $v_{\langle a}v_{b\rangle}$ to the angular quadrupole. The full second-order boost also contains terms without a growing factor of rank. [Low-rank proofs](CMBLean/LowVelocity.lean) · [Change of input](CMBLean/LowVelocity.lean#L161)

In Eq. (16), identify the directions on a common sphere in a transported frame. At fixed output rank the projected sum can be differentiated term by term when the modes and their first variations are continuous in direction and have summable uniform bounds. The test tensor and sphere measure are held fixed. [Sky series](CMBLean/SkyTails.lean) · [Projection proof](CMBLean/SkyTails.lean#L86) · [Audit](AUDIT.md#sky-tails-and-projection)

The mean temperature of the sky and the temperature inferred from its mean brightness agree to first order. Their difference is quadratic in the brightness contrast. This gives the conversion in Eq. (15). With a vanishing linear collision monopole, subtracting the mean leaves **plus one third of the dipole divergence** in Eq. (37). [Brightness and temperature](CMBLean/BrightnessMean.lean) · [Mean subtraction](CMBLean/BrightnessMean.lean#L222) · [Audit](AUDIT.md#brightness-and-the-temperature-mean)

The unpolarised Thomson kernel preserves the monopole, so the linear collision integral in the mean equation vanishes. In Eq. (38) the dipole relaxes towards the baryon velocity. Scattering returns one tenth of the incident quadrupole, leaving a damping rate of nine tenths of the mean scattering rate. [Thomson gain](CMBLean/ThomsonGain.lean) · [Collision mean](CMBLean/ThomsonGain.lean#L183) · [Quadrupole damping](CMBLean/ThomsonGain.lean#L232)

Replacing the mean electron density in Eq. (38) by the local density modulates both gain and loss. The velocity part of this correction is the Ostriker–Vishniac source. It and the remaining modulation each have zero angular mean at the scattering event. [Density modulation](CMBLean/DensitySource.lean) · [Reconstruction](CMBLean/DensitySource.lean#L99) · [Audit](AUDIT.md#electron-density-modulation)

Above rank three the retained gain vanishes. The Doppler factor in the loss term of Eq. (16) gives both velocity products in Eq. (40) a positive sign. Their weights are one and (ℓ + 1)/(2ℓ + 3). For bounded inputs neither product grows with rank. [High-rank scattering](CMBLean/CollisionRanks.lean) · [Projection](CMBLean/CollisionRanks.lean#L192) · [Audit](AUDIT.md#high-rank-thomson-scattering)

At fixed emission time and photon energy the isotropic background has no transverse or angular gradient. The two shifts can contribute a mixed term at second order. This term is separate from the nine couplings to the first-order anisotropy in App. G, Tab. IV. [Time and energy](CMBLean/TimeEnergy.lean) · [Map expansion](CMBLean/TimeEnergy.lean#L174) · [Audit](AUDIT.md#time-and-energy-at-observation)

Which terms can resolve fine angular structure? In v5 Tab. IV the two transverse source displacements and the two receiver aberrations can differentiate the sky pattern. For a fixed shift, the other five contributions have a common bound independent of angular rank under the radial, tight-coupling, spectral and modulation hypotheses. The energy derivative acts on the spectrum before integration. [Observation bounds](CMBLean/ObservationBounds.lean) · [C5](#v5-c5) · [Audit](AUDIT.md#bounds-on-the-observation-map)

How can the potential have a finite deflection when its kernel diverges at the observer? In v5 App. H, Eqs. (H1)–(H2), subtracting one reference ray removes the common offset. With an integrable bound on the transverse gradient across a common angular neighbourhood, the angular derivative gives the source efficiency of T14. [Observer kernel](CMBLean/ObserverKernel.lean) · [C10](#v5-c10) · [Audit](AUDIT.md#the-observer-endpoint-in-the-lensing-potential)

For a source at half the last-scattering distance, assigning the last-scattering weight increases the area under the foreground efficiency by a factor of 3/2 and its first distance moment by a factor of 2. Both curves are integrated to the nearer source. Paper 1 v5 App. H, Eq. (H3) and its footnote give the comparison for any two ordered source distances. [Foreground weights](CMBLean/ForegroundWeights.lean) · [C10](#v5-c10) · [Audit](AUDIT.md#foreground-efficiencies-and-distance-moments)

What changes when a source is placed farther away? The lenses in front of the nearer source acquire a different weight, and lenses between the two sources now contribute. At a fixed angle the singular observer terms cancel before the common cutoff is removed. Both contributions vanish at equal distances. Paper 1 v5 App. H, Eq. (H4). [PotentialSplit](CMBLean/PotentialSplit.lean) · [C10](#v5-c10) · [Audit](AUDIT.md#the-signed-difference-of-lensing-potentials)

Can the whole sky be remapped at last scattering? This works for a thin primary shell. More generally, the shifts need only agree at almost every contributing distance. For a distributed source the two operations can give different skies, even with a smooth potential. Paper 1 v5 App. H, Eq. (H5). [DistributedSky](CMBLean/DistributedSky.lean) · [C10](#v5-c10) · [Audit](AUDIT.md#remapping-a-distributed-source)

Does a larger lensing weight mean more power? Two source planes viewed through the same lens can give either sign. Reversing one coherent amplitude leaves each plane’s power unchanged and reverses the bias of their sum. This completes C10 under the stated hypotheses of Paper 1 v5 App. H and Sec. VII. [CoherentPower](CMBLean/CoherentPower.lean) · [C10](#v5-c10) · [Audit](AUDIT.md#coherent-power-at-fixed-geometry)

Does a change of threading preserve transport for a field that varies along the ray? On the overlap of two differentiable charts of the same future null shell, the affine derivative agrees for every differentiable scalar field. Both descriptions must follow the same physical momentum. Paper 1 v5 App. I, Eq. (I1). [ShellCharts](CMBLean/ShellCharts.lean) · [C9](#v5-c9) · [Audit](AUDIT.md#affine-transport-on-one-null-shell)

What changes when the two observers divide by their own photon energies? A zero transport residual stays zero. A nonzero source acquires the inverse energy ratio. For example, the same affine derivative of 12 gives rates of 4 and 2 at energies of 3 and 6. Paper 1 v5 App. I, Eq. (I2). [NormalisedFlow](CMBLean/NormalisedFlow.lean) · [C9](#v5-c9) · [Audit](AUDIT.md#energy-normalisation-and-the-source)

Can two collisionless solutions with the same incoming data give different skies? If each selected ray meets the emission surface transversely at a unique point, both solutions carry the same value to reception. Their brightness and multipoles agree when evaluated by the same observer and the moments exist. Paper 1 v5 App. I, between Eqs. (I1) and (I2). [IncomingSky](CMBLean/IncomingSky.lean) · [C9](#v5-c9) · [Audit](AUDIT.md#common-incoming-data-at-one-receiver)

Why can the derivative of a spatial direction have a time component? The observer defining the rest space changes along the ray. Differentiating the orthogonality condition gives the redshift coefficient before projection. In the FLRW background this coefficient is $-EH$ along the affine ray and $-H$ along its energy-normalised tangent. Paper 1 v5 Sec. II A and Eqs. (17), (D4). [SpatialSlots](CMBLean/SpatialSlots.lean) · [C9](#v5-c9) · [Audit](AUDIT.md#spatial-projection-and-the-redshift-coefficient)

How does the Doppler factor change along a photon path? The two observers can measure different energies and use different parameters along the same ray. Expressing both redshift rates in the CDM parameter gives the inverse Doppler factor in Eq. (I3). [EnergyRatio](CMBLean/EnergyRatio.lean) · [C9](#v5-c9) · [Audit](AUDIT.md#the-logarithmic-energy-ratio)

Why does brightness transform with four powers of the Doppler factor while its transport equation carries only three? The change of energy variable gives four powers. Changing the parameter along the ray removes one. With vanishing energy boundary terms, Eq. (I4) then carries a collisionless solution into a collisionless solution. [TransportMoment](CMBLean/TransportMoment.lean) · [C9](#v5-c9) · [Audit](AUDIT.md#transport-of-the-brightness-moment)

Why does the first variation contain a term outside the commutator? A change of frame acts with four Doppler powers on the brightness and three on its transport residual. Their difference leaves one term proportional to the Newtonian residual in Eq. (I5). It vanishes on a collisionless solution. [TiltDerivative](CMBLean/TiltDerivative.lean) · [C9](#v5-c9) · [Audit](AUDIT.md#first-variation-of-the-brightness-operator)

Why does expansion matter even when the transverse tilt is constant along the ray? A direction carried horizontally in the Newtonian frame has a time component in its covariant derivative. Changing the observer changes the rest space onto which that derivative is projected. This gives the expansion term in Paper 1 v5 App. I, Eqs. (I6)–(I7). [HorizontalLift](CMBLean/HorizontalLift.lean) · [C9](#v5-c9) · [Audit](AUDIT.md#horizontal-transport-and-the-moving-screen)

Does changing the threading deflect the photon twice? The change of horizontal transport cancels the change of angular rate once. The longitudinal tilt still changes the measured redshift, even when its component along the ray is constant. This comparison uses a common FLRW background and differentiable direction charts at fixed rank. Paper 1 v5 App. I, Eqs. (I8)–(I9). [LiftCancellation](CMBLean/LiftCancellation.lean) · [C9](#v5-c9) · [Audit](AUDIT.md#angular-cancellation-and-the-redshift-shift)

Can one truncate the sky before changing the threading? A pure fourth Legendre mode contributes 4/9 to the bolometric octupole per unit axial tilt. Cutting at rank three first removes the entire contribution. Paper 1 v5 App. I, Eq. (I10) and the following paragraph, use the Newtonian input multipoles. [BoostProjection](CMBLean/BoostProjection.lean) · [C9](#v5-c9) · [Audit](AUDIT.md#fixed-rank-projection-and-the-cutoff-at-three)

How does the dipole affect the first point of Fig. 3? The CDM octupole receives a negative dipole contribution. Including it gives the first inset value 28/495. Omitting it gives 226/495. Paper 1 v5, Sec. VI, Eqs. (69)–(70) and (72)–(74). [SmallRanks](CMBLean/SmallRanks.lean) · [C1](#v5-c1) · [Audit](AUDIT.md#the-cdm-quadrupole-and-octupole)

Which terms survive the trace in App. B? The traced metric contributes three. Each mixed pair contributes one. Internal pairs vanish because the input is trace-free. The same count recovers the mixed shear coefficient in Eq. (28) from Eq. (33). [TracePairs](CMBLean/TracePairs.lean) · [C1](#v5-c1) · [Audit](AUDIT.md#labelled-traces-and-the-mixed-shear-coefficient)

How do the upper weights arise in the aligned source? Each hierarchy weight multiplies a contraction of the common unit axis. Dividing the resulting weights by the target rank gives limits of 1/4 for acceleration and 1/16 for shear. At finite rank the CDM row retains a diagonal contribution. Paper 1 v5, Eqs. (68)–(69), (74) and (J1)–(J6). [AxisProducts](CMBLean/AxisProducts.lean) · [C1](#v5-c1) · [Audit](AUDIT.md#common-axis-products-at-finite-rank)

The [identifiers are project-wide](VERSION_POLICY.md#universal-claim-and-certificate-identifiers). The groups listed for C1–C8 retain their released hypotheses. The final column records the additional v5 evidence and open questions.

| Claim | Target | Groups | Current evidence |
|---|---|---|---|
| [C1](#v5-c1) | General angular operator and rank couplings | T00 T01 T02 T03 T04 T05 T16 | **CERTIFIED** under the original hypotheses. T21 gives the finite projection. T22 gives the fixed-rank limit, brightness conversion, mean subtraction and Thomson source with density modulation and both velocity products in Eq. (40). T29 gives the two low CDM rows. T30 gives the trace count and the common-axis radial products. Bounds for the large-rank approximation remain open. |
| [C2](#v5-c2) | Threading change and fixed-endpoint sky | T06 T07 T08 T09 T10 T16 | **CERTIFIED** under the original hypotheses. T21 fixes the sign of the quadrupole correction. T26 gives the same collisionless sky at one receiver under its common-data hypotheses. T28 gives the angular cancellation, relative redshift and fixed-rank projection. T29 compares the two angular responses at rank three. |
| [C3](#v5-c3) | Scalar acceleration plus spatial connection bending | T11 T12 T13 T15 | **CERTIFIED** under the original hypotheses. The finite-path primitive and field inputs require separate checks. |
| [C4](#v5-c4) | Source-distance efficiency | T14 T15 | **CERTIFIED** under the original hypotheses. T24 recovers the T14 weight and compares two source planes on their common foreground. |
| [C5](#v5-c5) | Conditional exhaustion of angularly enhanced terms | T20 | **CERTIFIED** under the original hypotheses. T23 separates the background response and bounds the five residual map components under uniform hypotheses. |
| [C6](#v5-c6) | Quartic power and squeezed cancellation | T17 T18 | **CERTIFIED** under the original hypotheses. Joint sign symmetry and Taylor bounds require further proofs. |
| [C7](#v5-c7) | Independent homogeneous-remapping ensemble variance | T19 | **CERTIFIED** under the original hypotheses. Check integrability for the v5 spectral application. |
| [C8](#v5-c8) | General operator reuse for tensor shear; scalar connection excluded | T03 T10 T20 | **CERTIFIED** under the original hypotheses. The nonzero-mode divergence argument remains open. |
| [C9](#v5-c9) | Covariance of collisionless transport | T26 T27 T28 | **CERTIFIED** · T26 gives the common flow and fixed-receiver agreement. T27 transports the brightness moment. T28 gives the first variation and projection at fixed rank with the required neighbours. A rank cutoff can break the equivalence. |
| [C10](#v5-c10) | Source-distance bias | T24 T25 | **CERTIFIED** · T24 gives the signed potential difference. T25 establishes when a common remapping suffices, how it can fail and why geometry alone cannot fix the sign of the power bias. |

## Future situation

The [aligned estimates](PROOF-ORDER.md#v24--aligned-estimates) next require error bounds for the centred differences in Eq. (71). A separate bound is needed to pass the approximation through the radial and time integrals in Eqs. (J7)–(J8). [Reproduction checks](NEXT.md#resume-from-a-fresh-checkout)

The [remaining questions](evidence/programme-ii/gap-routing.csv) include the signed finite-path bend, the validity of the large-rank estimates and the statistical assumptions needed for spectral predictions. The [cumulative figure](#from-the-physics-to-the-formal-proofs) connects C2 to the transport question in C9 and C4 to the distance comparison in C10.

The [release policy](VERSION_POLICY.md#12-reproducibility-release-integrity-and-tagging) requires maintainer acceptance of the exact source revision and separate authorisation to tag and publish.

## From the physics to the formal proofs

The inner frame and C1–C8 below describe **Programme I · Paper 1 v4 · manuscript v1.1.6**. Their references follow the [v4 equation inventory](numbered-equations.json). The outer frame adds C9 and C10. The [Programme II entries](#programme-ii--physics-and-proofs) use **Paper 1 v5 · manuscript v1.2.5** and follow the [v5 reading](evidence/programme-ii/v1.2.5-claims.csv).

The [current proof status](#current-situation) gives the checked export count. **Certified** means the group contract holds under its recorded hypotheses, or that all mapped groups cover the claim in its stated domain. [Verification](#verification-evidence) · [Certificate groups](#full-certificate-group-map)

![Programme I contains the eight certified claims. Programme II adds C9, collisionless transport, from C2 (certified) and C10, source-distance bias, from C4 (certified).](figures/claims.svg)

*Arrows connect physical questions. Heavy solid outlines mark all eight claims as certified within their stated hypotheses. Each heading repeats the status in words. Formal dependencies and assumptions are recorded in the [group contracts](CONTRACTS.md).*

*Programme II includes Programme I. The solid inner and long-dashed outer frames mark the two programmes. Dashed grey boxes denote open claims, thin blue boxes partial claims and heavy green boxes certified claims within their stated hypotheses.*

[Cumulative figure](figures/claims.svg) · [Original Programme I diagram](history/Programme-I-figure.md)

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

**Paper 1 v4** (1), (6)–(7), (16)–(20), (22)–(32), Table I, (78)–(85). **Lean** [`brightness_liouville`](CMBLean/BrightnessLiouville.lean#L101), [`tensor_pstf_fixed_iff_harmonic`](CMBLean/HarmonicFixedPoints.lean#L10), [`infinite_pstf_sky_screen_split`](CMBLean/InfiniteAngularSky.lean#L71), [`t03_angular_reductions`](CMBLean/AngularReductions.lean#L11), [`hierarchy_coefficient_table`](CMBLean/HierarchyTable.lean#L59), [`hierarchy_signed_limits`](CMBLean/HierarchyTable.lean#L114), [`shear_top_hierarchy_sign`](CMBLean/ShearHierarchy.lean#L126). [T16 contract](CONTRACTS.md#t16--aligned-coefficients-and-residual).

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

**Paper 1 v4** (9), (14), (53), §VI B, (73)–(85), Appendix D. **Lean** [`aligned_lambda_recurrence`](CMBLean/AlignedRecurrence.lean#L22), [`aligned_newtonian_beta_coefficient`](CMBLean/AlignedBeta.lean#L16), [`aligned_cdm_beta_coefficient`](CMBLean/AlignedBeta.lean#L37), [`aligned_cdm_preserving_identity`](CMBLean/AlignedCDM.lean#L160). [`aligned_stencil_split`](CMBLean/AlignedStencil.lean#L15) · [`aligned_stencil_width_limits`](CMBLean/AlignedStencil.lean#L29) · [T06–T10 contracts](CONTRACTS.md#t06--exact-photon-frame-map).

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

**Paper 1 v4** (52), (57)–(67), (70), Appendix F. **Contracts** [T11](CONTRACTS.md#t11--conformal-spatial-connection), [T12](CONTRACTS.md#t12--conformal-normalisation-cancellation), [T13](CONTRACTS.md#t13--scalar-curvature-potential), [T15](CONTRACTS.md#t15--point-mass-normalisation).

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

**Paper 1 v4** (54)–(56), (68)–(69), (87), Appendix F. **Contracts** [T14](CONTRACTS.md#t14--line-of-sight-efficiency), [T15](CONTRACTS.md#t15--point-mass-normalisation).

### C5 — Which terms are angularly enhanced? · CERTIFIED

**Physics.** At retained almost-FLRW order, high angular rank can enhance lensing and receiver aberration. The classification is conditional on the observation map and scale assumptions, rather than an unrestricted statement about all radiation processes.

```math
\delta\tau_{\mathrm{enhanced}}\sim
\delta x_\perp\cdot\nabla_\perp\tau+
\delta e_{R,\perp}\cdot\partial_e\tau
\quad\text{(schematic; signed shifts).}
```

**Proved — T20 certified.** The mixed coefficient is the first derivative of the field applied to the signed shift. Its nine entries comprise two transverse position shifts, one radial shift, two intrinsic angles, fractional energy, two transverse receiver velocities and one longitudinal velocity. Only the two screen pairs can carry a term linear in observed rank. For a fixed shift, the other five contributions are uniformly bounded when the radial, energy and longitudinal derivatives are bounded and the intrinsic pattern has frequencies at most two with bounded sine coefficients. The intrinsic cutoff is in the baryon frame. Collisions and second-order emission enter separately.

**Paper 1 v4** Tables II and IV, §V H, Appendices E and G. **Lean** [Nine components and rank bound](CMBLean/SkyObservation.lean) · [T20](CONTRACTS.md#t20--conditional-enhanced-term-classification).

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

**Paper 1 v4** (88)–(91), §VII, (C1)–(C4) of Appendix C (not claim IDs). **Lean** [`quartic_coefficient`](CMBLean/Quartic.lean#L15), [`quartic_moment_substitution`](CMBLean/Quartic.lean#L28), [circle_retained and circle_quartic_power_law](CMBLean/CircleMoments.lean). [T17](CONTRACTS.md#t17--cubic-cancellation-and-quartic-scaling) · [T18](CONTRACTS.md#t18--quartic-kernel-and-remainder).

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

**Paper 1 v4** §VII, unnumbered *Power is conserved* passage and (89)–(90). **Lean** [T19](CONTRACTS.md#t19--ensemble-variance) · [Verification](evidence/sky-ensemble/verification.json).

### C8 — Reuse of the general angular operator for tensor shear · CERTIFIED

**Physics.** The shear contribution to the angular operator does not require scalar alignment. A general STF shear, including a tensor contribution, can enter it. The scalar conformal spatial-connection calculation does not supply the tensor lensing amplitude.

```math
\mathcal A_\sigma[\Pi]=
(h^a{}_b-e^ae_b)\sigma^b{}_ce^c\,\partial_{e^a}\Pi
\quad\text{(shear part of (19)–(20)).}
```

**Proved — shared T03 and T10 certified.** For arbitrary STF shear in a three-dimensional rest space, derive the rank-raising, mixed and double-contraction angular identities without selecting a scalar wavevector. Scalar and dipole boundaries have separate proofs.

**Proved — T20 certified.** Combining the projected derivative with the two shear rows gives the same rank weights for any STF shear. T10 preserves the variation of the arrival trace along a family of common selected rays. The conformal metric identity forces equal diagonal rates on all unit directions, excluding a nonzero polarisation contrast. The Newtonian threading is shear-free for scalar modes only. No tensor lensing amplitude is inferred.

**Paper 1 v4** (19)–(20), (27)–(30), §VI B, Tables II and IV, Appendix E. **Lean** [`t03_angular_reductions`](CMBLean/AngularReductions.lean#L11) · [boundary evidence](evidence/angular-reductions/verification.json) · [T10](CONTRACTS.md#t10--fixed-endpoint-frame-covariance) · [Tensor boundary](CMBLean/SkyShear.lean) · [T20](CONTRACTS.md#t20--conditional-enhanced-term-classification).

---

### Programme II — Physics and proofs

**Paper 1 · arXiv v5 · manuscript v1.2.5.** The [comparison ledger](evidence/programme-ii/coverage.csv) links both readings to the printed Lean statements. For C1–C8, certification applies only to the statements given above. Each paragraph distinguishes the additional v5 obligation. The [new groups](CONTRACTS.md#programme-ii-certificate-groups) T21–T30 are CERTIFIED under their stated hypotheses.

#### v5 C1

**CERTIFIED within the original scope.**

**T21 · CERTIFIED · Which terms grow with rank?** At target rank ℓ > 3 the two explicit velocity products illustrate why the edition matters. **v4 Eq. (40)** uses the limiting upper weight 1/2. **v5 Eq. (40)** retains $(\ell+1)/(2\ell+3)$, which is 5/11 at rank four. The deficit from 1/2 is $1/(4\ell+6)$. Both velocity weights are bounded.

For any finite three-dimensional PSTF sky, the [joint projection](CMBLean/FiniteVelocity.lean#L93) combines multiplication by the radial velocity and differentiation along its screen projection. At ℓ ≥ 2 only inputs of ranks ℓ−1 and ℓ+1 survive. Either can be absent. The [product theorem](CMBLean/FiniteVelocity.lean#L128) specialises this result to ℓ ≥ 4. [Printed statements](evidence/finite-velocity/exported-types.json) · [Axioms](evidence/finite-velocity/axioms.json) · [Checks and limits](AUDIT.md#finite-velocity-projection)

**T22 · CERTIFIED · When may the hierarchy be differentiated term by term?** For v5 Eq. (16), let $P_U$ denote the normalised sphere integral against a fixed test tensor $U$ of rank $\ell$. Write $f_n(t,e)$ for a mode in a transported frame and use a dot for differentiation in the frame parameter $t$. Then

```math
\frac{d}{dt} P_U\!\left(\sum_n f_n\right)
= P_U\!\left(\sum_n \dot f_n\right)
= \sum_n P_U(\dot f_n).
```

**Proved — SkyTails.** Each mode and its derivative are continuous in direction. On a parameter neighbourhood the two series have separate summable bounds uniform in direction and parameter. The [sphere projection](CMBLean/SkyTails.lean#L58) and [derivative](CMBLean/SkyTails.lean#L86) then pass through the limit. The [screen derivative](CMBLean/SkyTails.lean#L28) uses the Programme I chart theorem with summable centre values. Amplitude control alone fails. For $k>0$, the mode $\sin(kt)/k$ is bounded by $1/k$ and its derivative at zero is one. [Failure test](CMBLean/SkyTails.lean#L142) · [Printed statements](evidence/sky-tails/exported-types.json) · [Axioms](evidence/sky-tails/axioms.json) · [Audit](AUDIT.md#sky-tails-and-projection)

**T22 · CERTIFIED · Which temperature enters the linear hierarchy?** Let $T$ be the angular mean of the directional temperature and $T_R$ the bolometric temperature. Its fourth power is the angular mean of the fourth power of the directional temperature. For a small uniform brightness contrast bounded by $\varepsilon$, v5 Eqs. (14)–(15) give, at each fixed positive rank,

```math
\frac{T(e)^4}{T_R^4}=\frac{4\pi\,\Pi(e)}{\rho_R},
\qquad
\tau_{A_\ell}=\frac{\pi}{\rho_R}\Pi_{A_\ell}+O(\varepsilon^2).
```

**Proved — BrightnessMean.** For positive mean brightness the [fourth-root remainder](CMBLean/BrightnessMean.lean#L27) bounds the [difference of the means](CMBLean/BrightnessMean.lean#L47). The [projected error](CMBLean/BrightnessMean.lean#L97) is quadratic, so its product with a first-order kinematic quantity is cubic. The first two factors are $3/(4\rho_R)$ for flux and $15/(8\rho_R)$ for anisotropic stress. Two equally sized regions at temperatures $1+s$ and $1-s$ have mean one, yet their mean fourth power is $1+6s^2+s^4$. [Low ranks](CMBLean/BrightnessMean.lean#L138) · [Two regions](CMBLean/BrightnessMean.lean#L153)

The [streaming average](CMBLean/BrightnessMean.lean#L172) selects the dipole. When the remaining anisotropies and the linear collision term have zero mean, the [mean equation](CMBLean/BrightnessMean.lean#L196) and [subtraction](CMBLean/BrightnessMean.lean#L222) in v5 Eqs. (36)–(37) give, to first order,

```math
\frac{\dot T}{T}=-\frac{\Theta}{3}-\frac{1}{3}\mathrm{D}^a\tau_a,
\qquad
\mathcal{B}=\frac{1}{3}\mathrm{D}^a\tau_a
-(\mathrm{D}_a\ln T+A_a)e^a-\sigma_{ab}e^ae^b .
```

[Printed statements](evidence/brightness-mean/exported-types.json) · [Axioms](evidence/brightness-mean/axioms.json) · [Audit](AUDIT.md#brightness-and-the-temperature-mean)

**T22 · CERTIFIED · Why does the quadrupole damp more slowly?** In the baryon rest frame let $\mu$ be the cosine of the angle between the incoming and outgoing rays. With solid angle normalised to one, the supplied unpolarised kernel and its gain on an incident temperature sky $f$ are

```math
K(\mu)=\frac{3}{4}(1+\mu^2)
=1+\frac{3}{4}\left(\mu^2-\frac{1}{3}\right),
\qquad
G[f]\!(e)=\langle f\rangle+\frac{1}{10} f_{ab}e^ae^b .
```

**Proved — ThomsonGain.** The [angular integral](CMBLean/ThomsonGain.lean#L89) selects the monopole and the trace-free quadrupole. The gain cancels the entire monopole loss, one tenth of the quadrupole loss and none of the loss at other ranks. In common background temperature units the [first variation](CMBLean/ThomsonGain.lean#L50) of the incident sky in the baryon frame is $\tau-e^av^B_a$. Subtracting this sky from its gain gives Paper 1 v5 Eq. (38) for zero-mean anisotropy,

```math
C[\tau]\!(e)=\sigma_T\bar n_E
\left(e^av^B_a+\frac{1}{10}\tau_{ab}e^ae^b-\tau(e)\right).
```

The [collision mean](CMBLean/ThomsonGain.lean#L183) supplies the zero integral used in Eq. (37). The [dipole](CMBLean/ThomsonGain.lean#L224) relaxes towards the baryon velocity. The [quadrupole](CMBLean/ThomsonGain.lean#L232) damps at $9/10$ of the rate and [higher ranks](CMBLean/ThomsonGain.lean#L240) at the full rate. [Source proof](CMBLean/ThomsonGain.lean#L160) · [Printed statements](evidence/thomson-gain/exported-types.json) · [Axioms](evidence/thomson-gain/axioms.json) · [Audit](AUDIT.md#thomson-gain-and-loss)

**T22 · CERTIFIED · Where does the Ostriker–Vishniac term enter?** The paragraph following v5 Eq. (38) writes $`n_E=\bar n_E(1+\delta_E)`$. With $`r=\sigma_T\bar n_E`$, the density correction to the linear collision term splits as

```math
\delta_E C[\tau]
= \underbrace{r\,\delta_E\,e^av^B_a}_{\mathrm{OV}}
+ r\,\delta_E\left(\frac{1}{10}\tau_{ab}e^ae^b-\tau\right).
```

**Proved — DensitySource.** Adding both terms to the [mean-density source](CMBLean/DensitySource.lean#L29) recovers gain minus loss at the [physical electron density](CMBLean/DensitySource.lean#L99). The first term is a [local dipole](CMBLean/DensitySource.lean#L152). The second supplies the remaining density modulation in the nonlinear collision term of v5 Eq. (36). Their dipoles cancel when the incident dipole equals the baryon velocity. Adding the velocity term to the full density correction would [count it twice](CMBLean/DensitySource.lean#L47) wherever the velocity product is nonzero. [Dipole tests](CMBLean/DensitySource.lean#L134) · [Order estimate](CMBLean/DensitySource.lean#L73) · [Statements](evidence/density-source/exported-types.json) · [Axioms](evidence/density-source/axioms.json) · [Audit](AUDIT.md#electron-density-modulation)

**T22 · CERTIFIED · Why is there no rank enhancement from scattering?** For a positive forward scattering rate, the ordinary loss in v5 Eq. (16) has a minus sign. Multiplication by the Doppler factor gives a positive velocity correction. In first-order temperature multipoles the explicit products in v5 Eq. (40) are

```math
\left.\delta\dot C^{A_\ell}\right|_{v_B\tau}
\simeq \sigma_T\bar n_E\left[
\tau^{\langle A_{\ell-1}}v_B^{a_\ell\rangle}
+\frac{\ell+1}{2\ell+3}\,\tau^{A_\ell a}v^B_a
\right],\qquad \ell>3.
```

**Proved — CollisionRanks.** Under the supplied boosted intensity law the [retained gain](CMBLean/CollisionRanks.lean#L140) reaches at most rank three. The [finite PSTF projection](CMBLean/CollisionRanks.lean#L192) selects the two neighbours. Both products [vanish to first order](CMBLean/CollisionRanks.lean#L66) about isotropy. If the two rate-weighted contractions have absolute bounds $M$ and $N$, their sum with the displayed weights is [bounded](CMBLean/CollisionRanks.lean#L42) by $M+N/2$. Dividing by rank gives zero in the limit. Compare the [signed gravitational coefficients](CMBLean/CollisionRanks.lean#L74) in v5 Tab. I. The [temperature substitution](CMBLean/CollisionRanks.lean#L52) assumes quadratic conversion errors at fixed rank. A full quadratic temperature collision law and polarisation lie outside T22. [Statements](evidence/collision-ranks/exported-types.json) · [Axioms](evidence/collision-ranks/axioms.json) · [Audit](AUDIT.md#high-rank-thomson-scattering)

**Certified — T29 · Low CDM ranks.** For a common unit axis, the angular shear response at rank two receives no contribution from the [constant input](CMBLean/SmallRanks.lean#L14). At rank three the [dipole](CMBLean/SmallRanks.lean#L24) contributes with coefficient −1. Per unit shear, the [quadrupole](CMBLean/SmallRanks.lean#L68) and [octupole](CMBLean/SmallRanks.lean#L86) in the PSTF basis of Paper 1 v5, Eqs. (69) and (74), are

```math
S_2=\frac{2}{7}\tau_2+\frac{16}{49}\tau_4,\qquad
S_3=-\tau_1+\frac{4}{15}\tau_3+\frac{800}{2079}\tau_5 .
```

After [conversion to Legendre amplitudes](CMBLean/SmallRanks.lean#L105), the [Fig. 3 inset](CMBLean/SmallRanks.lean#L125) gives 28/495 at rank three and 226/495 if the dipole is omitted. The inset subtracts Newtonian from CDM. The text after Eq. (74) takes the opposite order. [Contract](CONTRACTS.md#t29) · [Statements](evidence/small-ranks/exported-types.json) · [Axioms](evidence/small-ranks/axioms.json) · [Audit](AUDIT.md#the-cdm-quadrupole-and-octupole)

**Proved — T30 · TracePairs.** In Paper 1 v5, App. B, [averaging over unordered pairs](CMBLean/TracePairs.lean#L17) gives the trace of a symmetrised metric insertion of rank m ≥ 2. The [two mixed rows](CMBLean/TracePairs.lean#L38) each contain m − 2 entries. With a PSTF input the [average agrees with T01](CMBLean/TracePairs.lean#L50). Its reciprocal is the subtraction factor in Eq. (32).

```math
\frac{3+2(m-2)}{\binom{m}{2}}=\frac{2(2m-1)}{m(m-1)} .
```

In Eq. (33) the [shear trace](CMBLean/TracePairs.lean#L68) and [internal brightness traces](CMBLean/TracePairs.lean#L76) vanish. Each term retains n mixed contractions. With their different normalisations, the two branches give the [coefficient](CMBLean/TracePairs.lean#L85) $2n/(2n+3)$ in Eq. (28) for n ≥ 1. [Contract](CONTRACTS.md#t30) · [Statements](evidence/trace-pairs/exported-types.json) · [Axioms](evidence/trace-pairs/axioms.json) · [Audit](AUDIT.md#labelled-traces-and-the-mixed-shear-coefficient)

**Certified — T30 · Aligned contractions.** For one unit axis, let X denote the acceleration or shear amplitude. Paper 1 v5, App. J uses the [common-ray shift](CMBLean/AxisProducts.lean#L31) in the radial moment

```math
M_j[X]=\int_0^\infty \frac{4\pi r^2}{(2\pi)^3}
X(r)\,\tau_j\!\left(\left|k^\ast-r\right|\right)\,dr .
```

The raising weights are unity in [Eq. (J2)](CMBLean/AxisProducts.lean#L165) and [Eq. (J4)](CMBLean/AxisProducts.lean#L188). One contraction in [Eq. (J3)](CMBLean/AxisProducts.lean#L179) and two in [Eq. (J5)](CMBLean/AxisProducts.lean#L204) give the factors in Eq. (J1). Multiplying by the hierarchy weights in [Eq. (J6)](CMBLean/AxisProducts.lean#L219) gives the [Newtonian](CMBLean/AxisProducts.lean#L250) and [CDM](CMBLean/AxisProducts.lean#L263) rows of Eqs. (68)–(69) for target rank two and above. The CDM row retains the diagonal of Eq. (74).

```math
C_\ell=s_\ell M_{\ell+2}[\sigma]-(\ell-2)M_{\ell-2}[\sigma]
+\frac{\ell(\ell+1)}{(2\ell-1)(2\ell+3)}M_\ell[\sigma] .
```

Here the upper shear weight is $s_\ell$. Per unit target rank, the upper acceleration and shear weights [tend to 1/4 and 1/16](CMBLean/AxisProducts.lean#L289). The moments must exist at each rank. Two [perpendicular axes](CMBLean/AxisProducts.lean#L36) with equal radii give a nonzero shift, so the radial expression cannot represent a general convolution. [Contract](CONTRACTS.md#t30) · [Statements](evidence/axis-products/exported-types.json) · [Axioms](evidence/axis-products/axioms.json) · [Audit](AUDIT.md#common-axis-products-at-finite-rank)

**Open — Aligned estimates.** The common-axis calculation in v4 Eqs. (41)–(51) and (86) moves to v5 Eqs. (J1)–(J12), where the source and damping require bounds. [Hierarchy contract](PROOF-ORDER.md#v21--finite-hierarchy-and-scattering) · [Aligned estimates](PROOF-ORDER.md#v24--aligned-estimates)

#### v5 C2

**CERTIFIED within the original scope.**

**T21 · CERTIFIED · Which dipole enters the quadrupole?** Paper 1 **v5 Eq. (64)** uses the Newtonian input dipole. The text following **v4 Eq. (75)** allows either threading at the retained order. At rank two the choice matters if the quadratic correction is kept. For a finite PSTF sky the [angular dipole](CMBLean/LowVelocity.lean#L98) receives 6/5 times the contraction of the quadrupole with the velocity. The monopole has zero angular derivative. The Doppler dipole in v5 Eq. (63) is added separately.

Replacing the input dipole D by D−v [adds the positive trace-free part](CMBLean/LowVelocity.lean#L161) of the velocity square to the angular quadrupole. The isotropic part of the squared radial velocity is |v|²/3. As v5 App. I explains after Eq. (I10), the full second-order boost requires further terms. [Printed statements](evidence/low-velocity/exported-types.json) · [Axioms](evidence/low-velocity/axioms.json) · [Checks and limits](AUDIT.md#dipole-and-velocity-square)

**Further v5 work · What does a fixed receiver measure?** For common emission data, a prescribed scalar source and the same selected null ray, the [arrival value](CMBLean/FixedEndpoint.lean) is independent of intermediate observers. The [finite relabelling](CMBLean/MultipoleRelabelling.lean) applies at retained order. For collisionless radiation, [T26](CONTRACTS.md#t26) now derives equality of the two traces from the local equations and common incoming data. The [horizontal lift](CMBLean/HorizontalLift.lean#L198) in v5 App. I uses the moving screen of App. D. Its angular shift [cancels the change of direction rate](CMBLean/LiftCancellation.lean#L91) in [C9](#v5-c9) at first order. The [fixed-rank projection](CMBLean/BoostProjection.lean#L51) retains the Newtonian dipole at rank two. [Contract](PROOF-ORDER.md#v23--transport-and-change-of-threading)

#### v5 C3

**CERTIFIED within the original scope.**

**Further v5 work · When do the bending contributions add equally?** The [scalar connection](CMBLean/ConformalConnection.lean) of v4 Eq. (61) appears in v5 Eq. (50). With the stated field relations, [injectivity](CMBLean/CurvaturePotential.lean) on the restricted scalar domain and $\Phi_H=-\Phi_A$, the two gradients give equal inward bends. Check the kernel restriction in v5 Eqs. (52)–(56) and Tab. III, then derive the signed finite-path primitive in v5 App. F from the gradient. The [whole-line result](CMBLean/PointMass.lean) fixes the normalisation. [Contract](PROOF-ORDER.md#v25--joint-review)

#### v5 C4

**CERTIFIED within the original scope.**

**Proved · How much does a foreground lens contribute?** For a source at distance s > 0 the [line-of-sight proof](CMBLean/LineOfSight.lean) gives the weight $(s-r)/s$ for a deflection at r in front of the source. Compare v4 Eqs. (54)–(56) with v5 Eqs. (43)–(45). For v5 Eqs. (H1)–(H2), [ObserverKernel](CMBLean/ObserverKernel.lean) extends the efficiency by zero beyond the source and justifies differentiation with a common reference and an integrable gradient bound. The efficiency ratio and signed potential difference in v5 Eqs. (H3)–(H4) are given under [C10](#v5-c10). [Contract](PROOF-ORDER.md#v22--observation-and-distance)

#### v5 C5

**CERTIFIED within the original scope.**

**T23 · CERTIFIED · What can change an isotropic background?** Paper 1 v5 App. G allows the background distribution $B(t,E)$ to depend on emission time and photon energy. Its transverse and angular derivatives vanish at fixed $t$ and $E$. For positive photon energy the emission-time and energy shifts give

```math
\delta B=B_t\,\delta t+B_E\,\delta E,
\qquad B_E\,\delta E=\frac{\delta E}{E}\,E\,\partial_E B.
```

Write the perturbed arguments as $x+s v+s^2 w+o(s^2)$ with $x=(t,E)$ and $v=(\delta t,\delta E)$. The coefficient of $s^2$ in the background is

```math
B^{(2)}=D B(x)\,w
+\tfrac12 B_{tt}(\delta t)^2
+B_{tE}\,\delta t\,\delta E
+\tfrac12 B_{EE}(\delta E)^2.
```

**Proved — TimeEnergy.** The [first variation](CMBLean/TimeEnergy.lean#L40) and [fixed-argument derivatives](CMBLean/TimeEnergy.lean#L66) distinguish a shift in emission time from a change of direction. For twice differentiable background and path data the [quadratic expansion](CMBLean/TimeEnergy.lean#L142) retains the mixed term. For $B=tE$ this term gives the [entire quadratic response](CMBLean/TimeEnergy.lean#L164) along an affine path. A time-independent background [recovers T20](CMBLean/TimeEnergy.lean#L78) in the energy chart of v4 App. G.

The first-order anisotropy couples only to the [first map variation](CMBLean/TimeEnergy.lean#L174). Background redshift, intrinsic second-order emission and the separate collision source lie outside the nine components in v5 Tab. IV. The [fractional energy shift](CMBLean/TimeEnergy.lean#L49) acts on the spectrum before integration. The [fixed-receiver result](CMBLean/TimeEnergy.lean#L195) uses T07 and T10 and assumes a differentiable integrated brightness. [Statements](evidence/time-energy/exported-types.json) · [Axioms](evidence/time-energy/axioms.json) · [Audit](AUDIT.md#time-and-energy-at-observation)

**Proved — ObservationBounds.** Which terms can grow with angular rank? Let $`F_\ell`$ be the first-order field and $v$ the fixed map shift in the [nine coordinates of T20](CMBLean/SkyObservation.lean), numbered from zero. Write $`U_\ell`$ for the sum of the transverse displacement terms (0, 1) and the receiver aberration terms (6, 7). After the separate sources and background have been removed, the [remaining five terms](CMBLean/ObservationBounds.lean#L197) obey

```math
\left|D F_\ell(x)[v]-U_\ell\right|
\le R|v_2|+3M\bigl(|v_3|+|v_4|\bigr)+S|v_5|+KA|v_8|.
```

Here $R$ bounds the radial derivative. In each intrinsic direction the baryon-frame dipole and quadrupole sine coefficients are bounded by $M$. The longitudinal modulation is a product with factors bounded by $K$ and $A$. With these bounds and the energy bound $S$ uniform in rank, the [residual bound](CMBLean/ObservationBounds.lean#L147) implies that the [residual divided by rank tends to zero](CMBLean/ObservationBounds.lean#L217). The transverse terms can cancel. [Near-transversality alone](CMBLean/ObservationBounds.lean#L101) gives no radial bound.

At fixed positive energy, [the spectral estimate](CMBLean/ObservationBounds.lean#L158) requires $`E|\partial_E f_\ell|\le S`$. For the integrated brightness $`J_\ell=\int_0^\infty E^3 f_\ell\,dE`$, [dominated differentiation](CMBLean/ObservationBounds.lean#L45) with an integrable weighted spectral derivative and vanishing endpoint values of $`E^4 f_\ell`$ gives the response $`-4J_\ell`$. Thus [the brightness estimate](CMBLean/ObservationBounds.lean#L173) takes $S=4P$ if $`|J_\ell|\le P`$. A [finite band](CMBLean/ObservationBounds.lean#L34) retains both boundary terms. For a [common physical receiver](CMBLean/ObservationBounds.lean#L232) the total coefficient agrees, while [the comparison of transverse terms](CMBLean/ObservationBounds.lean#L250) retains the change in the other sources. [Statements](evidence/observation-bounds/exported-types.json) · [Axioms](evidence/observation-bounds/axioms.json) · [Audit](AUDIT.md#bounds-on-the-observation-map)

#### v5 C6

**CERTIFIED within the original scope.**

**Further v5 work · When does the cubic contribution vanish?** The [independent centred case](CMBLean/RemapPower.lean) and [fixed-rank concentration limit](CMBLean/SkyPlaneLimit.lean) apply under their stated moment and smoothness assumptions. For v5 Eqs. (76)–(79) and App. C, isolate cubic cancellation by joint sign symmetry and integrability. Fourth moments need separate hypotheses. Bound the Taylor remainder and retain almost-everywhere spectral identification. [Contract](PROOF-ORDER.md#v25--joint-review)

#### v5 C7

**CERTIFIED within the original scope.**

**Further v5 work · Which variance is conserved?** For independent sampling of a jointly measurable field with common finite first and second moments, the [ensemble proof](CMBLean/SkyEnsemble.lean) permits even a constant sampling map. To recover [integrated cancellation](CMBLean/SkyIntegratedPower.lean) in v5 Sec. VII, v5 Eqs. (77)–(78), check absolute integrability before exchanging the plane integrals. A correlated source or a single observed sky needs a different argument. [Contract](PROOF-ORDER.md#v25--joint-review)

#### v5 C8

**CERTIFIED within the original scope.**

**Further v5 work · What transfers to tensor shear?** The [general shear operator](CMBLean/SkyShear.lean) has the same angular weights for an arbitrary spatial STF shear. In v5 Tab. II and App. E show that a trace-free scalar Hessian cannot supply a nonzero transverse mode at nonzero flat wave number. This requires the divergence identity. No tensor amplitude or evolution follows. [Contract](PROOF-ORDER.md#v25--joint-review)

#### v5 C9

**CERTIFIED · T26–T28 · Covariance of collisionless transport**

**Physics.** A Newtonian observer and a CDM observer assign different energies and directions to the same photon. Do the two descriptions give the same transport equation before a solution is chosen? For one future null shell, let $\mathcal U_{CN}$ pull the Newtonian description back to CDM variables. The affine geodesic spray is $\mathcal X_i$ and the energy-normalised operator is $\mathcal L_i=E_i^{-1}\mathcal X_i$. Paper 1 v5 Eqs. (I1)–(I2) give

```math
\begin{aligned}
\mathcal X_C\mathcal U_{CN} &= \mathcal U_{CN}\mathcal X_N,\\
\mathcal L_C\mathcal U_{CN} &= \mathcal D^{-1}\mathcal U_{CN}\mathcal L_N,
\qquad \mathcal D=\frac{E_C}{\mathcal U_{CN}E_N}>0 .
\end{aligned}
```

Both identities hold for arbitrary differentiable scalar fields. The energy ratio compares the readings of the same photon at corresponding labels.

**Proved — T07 and T10.** At one event the bolometric brightness acquires four powers of $\mathcal D$. Along a selected ray with common emission data and prescribed scalar source, the arrival value is independent of the intermediate observers. The receiver must be the same physical observer in both descriptions. [Brightness proof](CMBLean/BrightnessBoost.lean#L62) · [Arrival proof](CMBLean/FixedEndpoint.lean#L116)

**Proved — T26 · ShellCharts.** The two energy and direction pairs [reconstruct the same momentum](CMBLean/ShellCharts.lean#L31). Let $q_i$ write the labels into one local chart of the physical shell and $r_i$ be its local inverse. For the same affine tangent $Y$, the [change of coordinates](CMBLean/ShellCharts.lean#L108) gives

```math
\phi=r_N\circ q_C,\qquad
X_i=dr_i\,Y,\qquad
d\phi\,X_C=dr_N\,dq_C\,dr_C\,Y=X_N .
```

Applying the derivative of the test field gives [Eq. (I1)](CMBLean/ShellCharts.lean#L118) before any solution is chosen. In a [coordinate example](CMBLean/ShellCharts.lean#L157), use $W=xE$ and test $f(x,W)=xW$. At $(x,E)=(2,3)$ the derivative with respect to $x$ at fixed $E$ is 12. Holding $W$ fixed instead gives 6. [Statements](evidence/shell-charts/exported-types.json) · [Axioms](evidence/shell-charts/axioms.json) · [Audit](AUDIT.md#affine-transport-on-one-null-shell)

**Proved — T26 · NormalisedFlow.** Each observer divides the same affine derivative by a positive photon energy. For a prescribed normalised source $S_N$, [Eq. (I2)](CMBLean/NormalisedFlow.lean#L68) gives the [equivalence](CMBLean/NormalisedFlow.lean#L90)

```math
\mathcal L_N f_N=S_N
\quad\Longleftrightarrow\quad
\mathcal L_C(\mathcal U_{CN}f_N)
=\mathcal D^{-1}\mathcal U_{CN}S_N .
```

In the mixed example above the [two rates](CMBLean/NormalisedFlow.lean#L162) are $12/3=4$ and $12/6=2$. Here $\mathcal D=1/2$. Omitting the factor gives 2, while reversing it gives 1. The [uncorrected rates agree](CMBLean/NormalisedFlow.lean#L124) precisely when the affine residual vanishes or the energies coincide. [Statements](evidence/normalised-flow/exported-types.json) · [Axioms](evidence/normalised-flow/axioms.json) · [Audit](AUDIT.md#energy-normalisation-and-the-source)

**Proved — T26 · IncomingSky.** In the paragraph between Eqs. (I1) and (I2), the two fields can be specified independently. Let the common ray reach the receiver at $b$ after a [unique transverse intersection](CMBLean/IncomingSky.lean#L110) with the emission surface at $s$. Write $z_C(t)$ for its CDM label. Both traces have zero derivative, so their common incoming value gives

```math
f_C(z_C(b))=f_C(z_C(s))
=(\mathcal U_{CN}f_N)(z_C(s))
=(\mathcal U_{CN}f_N)(z_C(b)).
```

The [distribution identity](CMBLean/IncomingSky.lean#L141) holds at each point reached this way. In one receiver frame, integration with weight $E^3$ gives the same [brightness](CMBLean/IncomingSky.lean#L194) and hence the same [multipoles](CMBLean/IncomingSky.lean#L202) at every rank for which the moments exist. A [missed surface](CMBLean/IncomingSky.lean#L28) leaves the arrival value undetermined. A [different receiver](CMBLean/IncomingSky.lean#L224) can measure a different brightness. [Statements](evidence/incoming-sky/exported-types.json) · [Axioms](evidence/incoming-sky/axioms.json) · [Audit](AUDIT.md#common-incoming-data-at-one-receiver)

**Proved — T27 · SpatialSlots.** In Paper 1 v5 Sec. II A the [spatial derivative](CMBLean/SpatialSlots.lean#L64) projects the derivative index and every free tensor index. Along the affine ray $p=E(u+e)$, [differentiate orthogonality](CMBLean/SpatialSlots.lean#L123) before projecting. With $\mathcal Z=\Theta/3+A_a e^a+\sigma_{ab}e^ae^b$, Eqs. (17) and (D4) give

```math
u_a\nabla_p e^a=-e_a\nabla_p u^a
=\frac{1}{E}\frac{dE}{d\lambda}=-E\mathcal Z,
\qquad X^a=\frac{p^a}{E},\qquad u_a\nabla_X X^a=-\mathcal Z .
```

The [first contraction](CMBLean/SpatialSlots.lean#L147) supplies the moving-projector term $-EH v_\perp^a$ at first order about FLRW. The [normalised derivative](CMBLean/SpatialSlots.lean#L226) removes one power of energy. [Statements](evidence/spatial-slots/exported-types.json) · [Axioms](evidence/spatial-slots/axioms.json) · [Audit](AUDIT.md#spatial-projection-and-the-redshift-coefficient)

**Proved — T27 · EnergyRatio.** The same photon has positive energies $E_C$ and $E_N$ in the CDM and Newtonian frames. Their ratio $\mathcal D=E_C/E_N$ depends on the event and direction. [Rescaling the momentum](CMBLean/EnergyRatio.lean#L41) leaves it unchanged. The two [affine energy derivatives](CMBLean/EnergyRatio.lean#L109) give Paper 1 v5 App. I, [Eq. (I3)](CMBLean/EnergyRatio.lean#L176) after division by $E_C$.

```math
\mathcal T_C\ln\mathcal D
=-\mathcal Z_C+\mathcal D^{-1}\mathcal U_0\mathcal Z_N .
```

Here $\mathcal U_0$ evaluates the Newtonian rate at the direction of that photon in the Newtonian sky. The [direction can change along the ray](CMBLean/EnergyRatio.lean#L157). For $\mathcal D=1/2$ and rates $3$ and $1$, the [logarithmic rate](CMBLean/EnergyRatio.lean#L246) is $-1$. Omitting the inverse factor gives $-2$. [Statements](evidence/energy-ratio/exported-types.json) · [Axioms](evidence/energy-ratio/axioms.json) · [Audit](AUDIT.md#the-logarithmic-energy-ratio)

**Proved — T27 · TransportMoment.** Brightness is the third energy moment of the distribution. Along a common ray the [change of energy variable](CMBLean/TransportMoment.lean#L100) contributes one power of $\mathcal D$ from the measure and three from the energy weight.

```math
\Pi_i=\int_0^\infty E_i^3 f_i\,dE_i,\qquad
\Pi_C=\mathcal D^4\mathcal U_0\Pi_N .
```

The [energy integral](CMBLean/TransportMoment.lean#L61) gives the term $+4\mathcal Z_i\Pi_i$ when $E_i^4f_i$ vanishes at both ends. Differentiation along the full directional path requires an integrable bound. Eq. (I3) cancels the CDM redshift term in the [product rule](CMBLean/TransportMoment.lean#L127), leaving Paper 1 v5 App. I, Eq. (I4).

```math
(\mathcal T_C+4\mathcal Z_C)(\mathcal D^4\mathcal U_0\Pi_N)
=\mathcal D^3\mathcal U_0(\mathcal T_N+4\mathcal Z_N)\Pi_N .
```

This [identity](CMBLean/TransportMoment.lean#L159) holds for nonzero residuals as well. At constant $\mathcal D=2$ a [unit Newtonian residual](CMBLean/TransportMoment.lean#L178) gives a CDM residual of $8$. A zero residual stays zero in either frame. [Statements](evidence/transport-moment/exported-types.json) · [Axioms](evidence/transport-moment/axioms.json) · [Audit](AUDIT.md#transport-of-the-brightness-moment)

**Proved — T28 · TiltDerivative.** At a common direction $e^a$, let $w=v_a e^a$ act by multiplication and $g=v_\perp^a\partial_{e^a}$ by angular differentiation. The [forward direction](CMBLean/TiltDerivative.lean#L30) moves by $-v_\perp^a$. Undoing this motion gives $+g$ at a [fixed label](CMBLean/TiltDerivative.lean#L80). For $\mathcal H_i=\mathcal T_i+4\mathcal Z_i$ and $[A,B]=AB-BA$, the [first variation](CMBLean/TiltDerivative.lean#L162) of Eq. (I4) gives Paper 1 v5 App. I, Eq. (I5).

```math
\mathcal H_C-\mathcal H_N
=[g-4w,\mathcal H_N]+w\mathcal H_N+O(v^2).
```

The brightness varies by $g-4w$ and its residual by $g-3w$. Their difference places $w$ on the output of $\mathcal H_N$. The derivative requires a differentiable input and operator at fixed rank. The [quadratic remainder](CMBLean/TiltDerivative.lean#L194) also requires a bounded continuous second variation on the tilt segment. [Statements](evidence/tilt-derivative/exported-types.json) · [Axioms](evidence/tilt-derivative/axioms.json) · [Audit](AUDIT.md#first-variation-of-the-brightness-operator)

**Proved — T28 · HorizontalLift.** Write $X=u+e$ for the Newtonian ray tangent. Projected parallel transport sets the spatial part of the direction derivative to zero. In FLRW, [orthogonality](CMBLean/HorizontalLift.lean#L29) and the [observer gradient](CMBLean/HorizontalLift.lean#L41) give $\nabla_X e=Hu$ and $\nabla_X X=HX$. For a tilt of amplitude $t$, let $P$ be the original screen and $h_C$ the changing CDM rest projector. The [first variation](CMBLean/HorizontalLift.lean#L198) in Eq. (I6) is

```math
\left.\frac{d}{dt} P h_C \nabla_X e_C\right|_{t=0}
= -P\nabla_X v-Hv_\perp,\qquad v_\perp=Pv .
```

The term proportional to $H$ comes from projecting $Hu$ into the changed rest space. At corresponding directions $X_N=\mathcal D X_C$. For a [differentiable angular probe](CMBLean/HorizontalLift.lean#L210), the transformed Newtonian streaming operator therefore differs from the rescaled CDM lift by the vertical derivative in Eq. (I7),

```math
\left.\frac{d}{dt}\left(\mathcal{F}_{*}\mathcal S_N-\mathcal D\mathcal S_C\right)\right|_{t=0}
=-\left(P\nabla_X v+Hv_\perp\right)^a\partial_{e_C^a}.
```

This local comparison uses a metric connection and an angular differential that acts through the screen at zero tilt. The [finite error bound](CMBLean/HorizontalLift.lean#L224) requires a bounded continuous second variation for the chosen component. [Statements](evidence/horizontal-lift/exported-types.json) · [Axioms](evidence/horizontal-lift/axioms.json) · [Audit](AUDIT.md#horizontal-transport-and-the-moving-screen)

**Proved — T28 · LiftCancellation.** The direction rate vanishes in FLRW. To first order, the [change of the angular differential](CMBLean/LiftCancellation.lean#L42) therefore multiplies zero. The new horizontal lift contributes the negative of the [rate shift](CMBLean/LiftCancellation.lean#L74) from T08. The minus sign in the definition of directional transport then gives [Eq. (I8)](CMBLean/LiftCancellation.lean#L91),

```math
\mathcal T_i=\mathcal S_i-K_{i\perp}^a\partial_{e_i^a},
\qquad \mathcal{F}_{*}\mathcal T_N
=\mathcal D\mathcal T_C+O(\epsilon^2).
```

For a [spatial tilt](CMBLean/LiftCancellation.lean#L192) with longitudinal component $w=v_a e^a$, the redshift change survives. Comparing the two derivatives of the logarithmic energy ratio along the same ray gives [Eq. (I9)](CMBLean/LiftCancellation.lean#L223),

```math
\Delta\mathcal Z
=e^a\dot v_a+Hw+e^ae^b\mathrm D_a v_b
=X(w)+Hw .
```

The first variations use differentiable observer and direction data on the same FLRW background. The [quadratic estimate](CMBLean/LiftCancellation.lean#L129) requires a bounded continuous second variation of the chosen coefficient at fixed rank. This leaves the full second-order evolution of the monopole and low ranks open. [Statements](evidence/lift-cancellation/exported-types.json) · [Axioms](evidence/lift-cancellation/axioms.json) · [Audit](AUDIT.md#angular-cancellation-and-the-redshift-shift)

**Certified — T28 · BoostProjection.** Which multipoles feed the observed rank? For a fixed output rank $\ell\ge 2$, only the two adjacent Newtonian input ranks enter. The [angular term](CMBLean/BoostProjection.lean#L51) of Paper 1 v5 Eq. (I10) is

```math
(g\tau)_{A_\ell}
=-(\ell-1)v_{\langle a_\ell}\tau_{A_{\ell-1}\rangle}
+\frac{(\ell+1)(\ell+2)}{2\ell+3}v^b\tau_{bA_\ell}.
```

For [bolometric brightness](CMBLean/BoostProjection.lean#L74), the fourth Doppler power adds the radial modulation before any normalisation by the mean. The paragraph following Eq. (I10) gives

```math
\bigl[(g-4w)\Pi\bigr]_{A_\ell}
=-(\ell+3)v_{\langle a_\ell}\Pi_{A_{\ell-1}\rangle}
+\frac{(\ell+1)(\ell-2)}{2\ell+3}v^b\Pi_{bA_\ell}.
```

At rank two, using the changed dipole in the angular term adds the [trace-free velocity square](CMBLean/BoostProjection.lean#L106). The upper bolometric coefficient [vanishes](CMBLean/BoostProjection.lean#L114) there. At rank three it is 4/9. A [pure fourth mode](CMBLean/BoostProjection.lean#L216) therefore gives different octupoles according to whether one cuts the input or the output at rank three. The [dipole](CMBLean/BoostProjection.lean#L89) is treated separately. [Statements](evidence/boost-projection/exported-types.json) · [Axioms](evidence/boost-projection/axioms.json) · [Audit](AUDIT.md#fixed-rank-projection-and-the-cutoff-at-three)

**Scope.** The common-shell identity applies to differentiable fields. Equality at a fixed receiver requires common incoming data on the selected rays and the stated moment hypotheses. The angular result tests a finite sky or a [summably bounded series of response modes](CMBLean/BoostProjection.lean#L125) at fixed rank. The required neighbours must be retained. This gives neither a uniform large-rank limit nor the complete second-order low-rank evolution.

**Paper 1 v5 · manuscript v1.2.5** · App. I, Eqs. (I1)–(I10). [T26](CONTRACTS.md#t26) · [T27](CONTRACTS.md#t27) · [T28](CONTRACTS.md#t28) · [Projection in C2](#v5-c2) · [Audit](AUDIT.md#collisionless-transport-across-editions)

#### v5 C10

**CERTIFIED · T24–T25 · Source-distance bias**

**Physics.** Can every source be remapped at the last-scattering distance? A secondary anisotropy generated at distance $s>0$ encounters only the deflectors between that source and the observer. Assigning it the last-scattering distance $b>s$ changes the weight of those deflectors and admits others behind the source. In the flat scalar Born approximation, let $F(\chi)$ be the value of $\Phi_A-\Phi_H$ on the chosen ray minus its value on one fixed reference ray at the same distance and time. Use that reference for both potentials. With this prescription v5 Eq. (H4) reads

```math
\begin{aligned}
\psi(\boldsymbol\theta;b)-\psi(\boldsymbol\theta;s)
&=-\left(\frac{1}{s}-\frac{1}{b}\right)\int_0^s F(\chi)\,d\chi\\
&\quad-\int_s^b\left(\frac{1}{\chi}-\frac{1}{b}\right)F(\chi)\,d\chi .
\end{aligned}
```

Both terms vanish at equal distances. The first weight is constant along the foreground interval, although its contribution can vary across the sky. The deflection is the angular gradient $\boldsymbol\alpha_s=\nabla_{\theta}\psi(\boldsymbol\theta;s)$.

**Proved — T14.** For a continuous transverse force, the angular efficiency of a source at $s$ is $1-\chi/s$ in the foreground. The order of the two distance integrals can be exchanged when the weighted integrand is integrable on the source triangle. [Efficiency proof](CMBLean/LineOfSight.lean#L157) · [Integral exchange](CMBLean/LineOfSight.lean#L181)

**Proved — T24 · ObserverKernel.** The potential kernel in v5 Eq. (H1) is singular at the observer. A [nonzero constant field](CMBLean/ObserverKernel.lean#L65) already gives a divergent integral. Subtract the value along one fixed reference direction before integrating. Write $`U_\chi`$ for the spatial potential difference at time $`\eta_0-\chi`$. For a source at $s>0$, v5 Eqs. (H1)–(H2) then give

```math
\begin{aligned}
\widehat\psi_s(\boldsymbol\theta)
&=-\int_0^s\left(\frac1\chi-\frac1s\right)
  [U_\chi(\chi\boldsymbol\theta)-U_\chi(\chi\boldsymbol\theta_0)]\,d\chi,\\
\nabla_{\boldsymbol\theta}\widehat\psi_s(\boldsymbol\theta)
&=-\int_0^s W_s(\chi)\,\nabla_\perp U_\chi(\chi\boldsymbol\theta)\,d\chi,\\
W_s(\chi)&=\max\{1-\chi/s,0\},\qquad \chi\ge0.
\end{aligned}
```

The [efficiency](CMBLean/ObserverKernel.lean#L28) is one at the observer and zero from the source onwards. The angular derivative supplies a factor of $\chi$ that [cancels the singularity](CMBLean/ObserverKernel.lean#L54). On a common angular ball containing the reference, measurability and an integrable bound on the transverse gradient justify [differentiation under the integral](CMBLean/ObserverKernel.lean#L156). The deflection is [independent of the reference](CMBLean/ObserverKernel.lean#L168). For a continuous projected force it equals the [T14 displacement divided by distance](CMBLean/ObserverKernel.lean#L186). [Statements](evidence/observer-kernel/exported-types.json) · [Axioms](evidence/observer-kernel/axioms.json) · [Audit](AUDIT.md#the-observer-endpoint-in-the-lensing-potential)

**Proved — T24 · ForegroundWeights.** How much does the last-scattering weight overestimate the efficiency of a nearer source? Put $x=s/b$ with $0<s<b$. For a lens at $0\leq\chi<s$, v5 Eq. (H3) and its footnote give

```math
\begin{aligned}
\frac{W_b(\chi)}{W_s(\chi)}
  &=\frac{s(b-\chi)}{b(s-\chi)},\\
\frac{\int_0^s W_b(\chi)\,d\chi}{\int_0^s W_s(\chi)\,d\chi}
  &=\frac{W_b(s/2)}{W_s(s/2)}=2-x,\\
\frac{\int_0^s \chi W_b(\chi)\,d\chi}{\int_0^s \chi W_s(\chi)\,d\chi}
  &=3-2x.
\end{aligned}
```

The [pointwise ratio](CMBLean/ForegroundWeights.lean#L14) starts at one and [diverges](CMBLean/ForegroundWeights.lean#L72) as the lens approaches the nearer source from below. Both integrals stop at that source. The [area ratio](CMBLean/ForegroundWeights.lean#L172) in the Fig. 2 inset equals the pointwise ratio at the [peak](CMBLean/ForegroundWeights.lean#L98) of the nearer distance-weighted efficiency. For [half the last-scattering distance](CMBLean/ForegroundWeights.lean#L187) both give $3/2$, while the [first moments](CMBLean/ForegroundWeights.lean#L179) give $2$. These are geometrical comparisons. A power spectrum also depends on the sources and their correlations. [Statements](evidence/foreground-weights/exported-types.json) · [Axioms](evidence/foreground-weights/axioms.json) · [Audit](AUDIT.md#foreground-efficiencies-and-distance-moments)

**Proved — T24 · PotentialSplit.** Subtract the nearer potential from the more distant one at the same angle. For an integrable radial profile the two inverse-distance singularities [cancel](CMBLean/PotentialSplit.lean#L21) on the common foreground. The [common-cutoff limit](CMBLean/PotentialSplit.lean#L75) gives both minus signs in v5 Eq. (H4). Even a constant profile $C$ gives a finite difference $-C\log(b/s)$ although each absolute potential diverges for $C\ne 0$. With the observer bounds on both screens, the [fixed-reference identity](CMBLean/PotentialSplit.lean#L155) applies directly to the profile above. For integrable individual profiles this subtracts the [same expression at the reference angle](CMBLean/PotentialSplit.lean#L168). [Statements](evidence/potential-split/exported-types.json) · [Axioms](evidence/potential-split/axioms.json) · [Audit](AUDIT.md#the-signed-difference-of-lensing-potentials)

**Proved — T25 · DistributedSky.** Let $S_s$ be the weighted source per unit distance and $\mathcal R_s$ its angular remapping. Paper 1 v5 Eq. (H5) states that in general

```math
\int_0^b \mathcal R_s S_s\,ds
\;\ne\;
\mathcal R_b\!\left(\int_0^b S_s\,ds\right).
```

There is [equality](CMBLean/DistributedSky.lean#L28) if the shifts agree almost everywhere on the source support and the individual evaluation is integrable. A [single shell at b](CMBLean/DistributedSky.lean#L42) satisfies this condition. Write $\Delta$ for the left side minus the right side. If both evaluations are integrable and the angular source has a [Lipschitz bound](CMBLean/DistributedSky.lean#L49) $L(s)$ between them, then for an integrable right-hand side

```math
|\Delta|\leq\int_0^b L(s)\,\lVert\boldsymbol\alpha_s-\boldsymbol\alpha_b\rVert\,ds .
```

A [uniform bound](CMBLean/DistributedSky.lean#L63) on the shift mismatch therefore controls the error when $L$ is integrable. For a continuous example take one angular coordinate, $`F(r,\theta)=u r^2\theta^2/2`$ and $`S_s(\theta)=\theta`$. The kernel in v5 Eq. (H1) gives the [angular shift](CMBLean/DistributedSky.lean#L119) and hence the [signed discrepancy](CMBLean/DistributedSky.lean#L160)

```math
\alpha_s=-\frac{u\theta s^2}{6},
\qquad
\Delta=\int_0^b(\theta+\alpha_s)\,ds-b(\theta+\alpha_b)
=\frac{u\theta b^3}{9}.
```

For $b>0$ this [vanishes exactly](CMBLean/DistributedSky.lean#L166) when $u=0$ or $\theta=0$. [Statements](evidence/distributed-sky/exported-types.json) · [Axioms](evidence/distributed-sky/axioms.json) · [Audit](AUDIT.md#remapping-a-distributed-source)

**Proved — T25 · CoherentPower.** Does the excess geometrical weight force the power upwards? Let $z$ be a complex mode of the individually remapped sky and $w$ the corresponding mode of the common-screen sky. Define $e=w-z$. This is the negative of the [projected difference](CMBLean/CoherentPower.lean#L62) used above. The [power bias](CMBLean/CoherentPower.lean#L28) is

```math
|w|^2-|z|^2=2\,\mathrm{Re}(z\overline e)+|e|^2 .
```

The [cross term](CMBLean/CoherentPower.lean#L22) uses the algebra of T17, Paper 1 v4 Eq. (88), corresponding to v5 Eq. (76). The independence assumption used for the primary sky in v5 Sec. VII need not hold for secondary sources. Even for a unit mode, [opposite real errors](CMBLean/CoherentPower.lean#L51) of the same magnitude between zero and two give opposite power changes.

For an explicit lens take $`F(r,\theta)=u r\theta`$. The [deflection](CMBLean/CoherentPower.lean#L112) at distance $s$ is $-us/2$. For two coherent real amplitudes $A,B$ at $s,b$ the [unit Fourier mode](CMBLean/CoherentPower.lean#L141) gives

```math
|w|^2-|z|^2
=2AB\left[1-\cos\left(\frac{u(b-s)}{2}\right)\right].
```

At $s=1$, $b=2$, $u=2\pi$ and $A=1$, changing $B$ from $1$ to $-1$ changes the [bias](CMBLean/CoherentPower.lean#L156) from $+4$ to $-4$. The lens is identical in both cases. [Statements](evidence/coherent-power/exported-types.json) · [Axioms](evidence/coherent-power/axioms.json) · [Audit](AUDIT.md#coherent-power-at-fixed-geometry)

**Scope.** T24 and T25 certify C10 for the stated scalar Born geometry, source integrability and mode comparisons. A numerical CMB power correction requires the joint statistics of the sources and lenses.

**Paper 1 v5 · manuscript v1.2.5** · App. H, Eqs. (H1)–(H5). [T24](CONTRACTS.md#t24) · [T25](CONTRACTS.md#t25) · [Source efficiency in C4](#v5-c4) · [Audit](AUDIT.md#source-distance-and-remapping-across-editions)

---

### Verification evidence

**Programme I.** The released [printed types](evidence/sky-observation/exported-types.json) and [transitive axioms](evidence/sky-observation/axioms.json) cover all 563 original declarations.

**Programme II.** The [declaration register](evidence/programme-ii/v1.2.5-links.csv) links each extension to its group and primary claim. Each module has its own record of the tested source, printed types and transitive axioms. [FiniteVelocity](evidence/finite-velocity/verification.json) · [LowVelocity](evidence/low-velocity/verification.json) · [SkyTails](evidence/sky-tails/verification.json) · [BrightnessMean](evidence/brightness-mean/verification.json) · [ThomsonGain](evidence/thomson-gain/verification.json) · [DensitySource](evidence/density-source/verification.json) · [CollisionRanks](evidence/collision-ranks/verification.json) · [TimeEnergy](evidence/time-energy/verification.json) · [ObservationBounds](evidence/observation-bounds/verification.json) · [ObserverKernel](evidence/observer-kernel/verification.json) · [ForegroundWeights](evidence/foreground-weights/verification.json) · [PotentialSplit](evidence/potential-split/verification.json) · [DistributedSky](evidence/distributed-sky/verification.json) · [CoherentPower](evidence/coherent-power/verification.json) · [ShellCharts](evidence/shell-charts/verification.json) · [NormalisedFlow](evidence/normalised-flow/verification.json) · [IncomingSky](evidence/incoming-sky/verification.json) · [SpatialSlots](evidence/spatial-slots/verification.json) · [EnergyRatio](evidence/energy-ratio/verification.json) · [TransportMoment](evidence/transport-moment/verification.json) · [TiltDerivative](evidence/tilt-derivative/verification.json) · [HorizontalLift](evidence/horizontal-lift/verification.json) · [LiftCancellation](evidence/lift-cancellation/verification.json) · [BoostProjection](evidence/boost-projection/verification.json) · [SmallRanks](evidence/small-ranks/verification.json) · [TracePairs](evidence/trace-pairs/verification.json) · [AxisProducts](evidence/axis-products/verification.json) · [Fidelity audit](AUDIT.md)

## Full certificate-group map

**Programme I · manuscript v1.1.6.** All anchors in this table refer to Paper 1, arXiv v4.

T00–T20 are certified within their stated domains. This table gives principal anchors. The [group index](certificate-groups.csv) includes supporting equations and sections, source lines, contract links and available evidence.

| Group | Claims | v4 Equations / tables | Current status |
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

### Programme II — Certificate groups

**Programme II · manuscript v1.2.5.** The following table places the unchanged T00–T20 beside their v5 anchors. Each link points to the original contract. The certification applies under exactly those hypotheses. The [comparison ledger](evidence/programme-ii/coverage.csv) records where an application still needs justification.

| Group | Claims | v5 Equations / tables | Current status |
|---|---|---|---|
| T00 | C1 | 1, 17–20 | **CERTIFIED** · [Local brightness transport](CONTRACTS.md#t00--photon-rates-and-brightness-liouville) |
| T01 | C1 | 6–7, 23–24, 32, Tab. III | **CERTIFIED** · [PSTF basis and normalisation](CONTRACTS.md#t01--pstfpolynomial-equivalence) |
| T02 | C1 | 25–26 | **CERTIFIED** · [Angular differentiation](CONTRACTS.md#t02--angular-derivative-and-rank) |
| T03 | C1 C8 | 27–30 | **CERTIFIED** · [Four angular reductions](CONTRACTS.md#t03--acceleration-shear-and-rotation-reductions) |
| T04 | C1 | 16, Tab. I | **CERTIFIED** · [Six high-rank projections](CONTRACTS.md#t04--hierarchy-coefficient-table) |
| T05 | C1 | 16, 22, Tab. I | **CERTIFIED** · [Upper shear sign](CONTRACTS.md#t05--top-rank-shear-sign) |
| T06 | C2 | Sec. VI B, D1–D2 | **CERTIFIED** · [Event boost](CONTRACTS.md#t06--exact-photon-frame-map) |
| T07 | C2 | Sec. VI B, 14 | **CERTIFIED** · [Directional brightness and temperature](CONTRACTS.md#t07--fourth-power-brightness-boost) |
| T08 | C2 | 8–9, 65, D3–D5 | **CERTIFIED** · [First-order screen rate](CONTRACTS.md#t08--moving-screen-rate-shift) |
| T09 | C2 | 42, 62–64 | **CERTIFIED** · [Finite angular relabelling](CONTRACTS.md#t09--multipole-relabelling) |
| T10 | C2 C8 | Sec. VI B | **CERTIFIED** · [Selected-ray agreement](CONTRACTS.md#t10--fixed-endpoint-frame-covariance) |
| T11 | C3 | 46–50 | **CERTIFIED** · [Scalar conformal connection](CONTRACTS.md#t11--conformal-spatial-connection) |
| T12 | C3 | 59 | **CERTIFIED** · [Longitudinal cancellation](CONTRACTS.md#t12--conformal-normalisation-cancellation) |
| T13 | C3 | 52–56, E1 | **CERTIFIED** · [Restricted scalar potential identification](CONTRACTS.md#t13--scalar-curvature-potential) |
| T14 | C4 | 43–45, 57–58, 75 | **CERTIFIED** · [Individual source efficiency](CONTRACTS.md#t14--line-of-sight-efficiency) |
| T15 | C3 C4 | 41, 51, App. F | **CERTIFIED** · [Whole-line point-mass normalisation](CONTRACTS.md#t15--point-mass-normalisation) |
| T16 | C1 C2 | 67–74 | **CERTIFIED** · [Aligned finite-rank coefficients](CONTRACTS.md#t16--aligned-coefficients-and-residual) |
| T17 | C6 | 76, Sec. VII | **CERTIFIED** · [Independent centred remapping](CONTRACTS.md#t17--cubic-cancellation-and-quartic-scaling) |
| T18 | C6 | 78–79, C1–C4 | **CERTIFIED** · [Fixed-rank squeezed limit](CONTRACTS.md#t18--quartic-kernel-and-remainder) |
| T19 | C7 | 77–78, Sec. VII | **CERTIFIED** · [Independent ensemble variance](CONTRACTS.md#t19--ensemble-variance) |
| T20 | C5 C8 | Tabs. II and IV, Sec. V G, Apps. E and G | **CERTIFIED** · [Energy-only observation map and general shear](CONTRACTS.md#t20--conditional-enhanced-term-classification) |

**New certificate groups · v5.** Each description links to the group contract. The claims column identifies where the results are used. C1–C8 keep their original certification. C9 requires T26–T28, with T21 supporting T28. C10 requires T24 and T25.

| Group | Claims | v5 Equations / tables | Current status |
|---|---|---|---|
| T21 | C1 C2 C9 | 16, 40, 64, I10 | **CERTIFIED** · [Finite velocity projection](CONTRACTS.md#t21) |
| T22 | C1 | 15–16, 36–40 | **CERTIFIED** · [Thomson scattering](CONTRACTS.md#t22) |
| T23 | C5 | App. G, Tab. IV | **CERTIFIED** · [Time and energy at observation](CONTRACTS.md#t23) |
| T24 | C4 C10 | H1–H4 | **CERTIFIED** · [Distance-dependent potential](CONTRACTS.md#t24) |
| T25 | C10 | H5, Sec. VII | **CERTIFIED** · [Distributed remapping](CONTRACTS.md#t25) |
| T26 | C2 C9 | I1–I2 | **CERTIFIED** · [Common null flow](CONTRACTS.md#t26) |
| T27 | C9 | Sec. II A, 17, D4, I3–I4 | **CERTIFIED** · [Brightness transport](CONTRACTS.md#t27) |
| T28 | C2 C9 | I5–I10 | **CERTIFIED** · [Tilt and angular projection](CONTRACTS.md#t28) |
| T29 | C1 C2 | Fig. 3, 69–70, 72–74 | **CERTIFIED** · [Low CDM ranks](CONTRACTS.md#t29) |
| T30 | C1 | 28, 32–33, 68–69, 74, App. B, App. J, J1–J6 | **CERTIFIED** · [Aligned contractions](CONTRACTS.md#t30) |

The [remaining work](PROOF-ORDER.md#reading-the-order) includes the signed finite-path calculation, aligned estimates, scalar and tensor restrictions and statistical checks. The [extension contracts](CONTRACTS.md#remaining-programme-ii-contracts) distinguish each new result from the original claim.

In the equations column, C1–C4 refer to v5 App. C. In the claims column they identify physical claims. [Edition correspondence](evidence/programme-ii/equations.csv) · [Remaining implications](evidence/programme-ii/gap-routing.csv)

## Scientific boundary

The original Programme I (v4) Overleaf archive has SHA-256 `bf58004fc640f9c55f4eb2853f2124f01f300d24fe6efaf15fcabf76b929635f`. The proofs retain its strict 1+3 formulation. The [v5 intake and both archive identities](SOURCE-RECOVERY.md#public-manuscript-intakes) are recorded separately. [Historical forecasts](history/PROJECT-FORECAST.md) are planning estimates, not evidence of proof completion.

A kernel-checked theorem certifies its formal statement under its recorded hypotheses. It does not by itself establish that the definitions represent the manuscript's intended physics. The theorem map and historical six-part audits record that separate fidelity obligation. C1–C8 are certified within their respective physical and analytic hypotheses. The numerical cosmology implementation is outside scope.

## Repository structure

| Path | Contents |
|---|---|
| `CMBLean/` | Rest-space angular calculus, arbitrary-rank PSTF tensors and equation reductions |
| `Audit.lean` | Printed types and transitive axioms for every exported theorem |
| `theorem-map.csv` / `.json` | Active theorem register, retaining all 563 Programme I rows with their v4 anchors |
| `CONTRACTS.md` | Contracts for T00–T20 and T21–T30, including assumptions and failure tests |
| `PROOF-ORDER.md` | Accepted v5 scope and dependencies, with links to the v4 evidence |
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

From a clean Git checkout, `python3 scripts/check-release.py --rebuild` also packages the tracked files, restores them in an empty directory, compares every byte and runs the same build there. GitHub Actions uses this route for v1.8.x and all v2.x checkpoints. The build checks the dependency lock, printed theorem types and transitive axioms. [Recovery instructions](SOURCE-RECOVERY.md#programme-i-release-candidate) include the source ZIP checksum and the separate manuscript check. The cloud workflow requires no Windows installation.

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
