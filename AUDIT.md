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
5. **Independent check.** Project the polynomial $(x+2y-z)^n+2(2x-3y+4z)^n$ and the angular monomial $(e\cdot X)^n$ onto harmonic polynomials, with $X=(x,y,z)$. For successive Laplacians multiplied by powers of $X\cdot X$, start at coefficient one and divide by $-2j(2n-2j+1)$ at step $j$. Pair like monomials with the reciprocal multinomial weights. Exact rational polynomial checks in three dimensions at ranks 0 through 7. For e = (2,3,6)/7 and g equal to e, (3,−2,0) or (1,−2,5), the ambient derivative and screen split agree in all 24 cases. Both terms of (60) were evaluated separately for the 18 cases at rank at least two. The longitudinal term is nonzero in all seven positive-rank parallel tests. Reversing the transpose spoils all 14 nonparallel positive-rank tests. Direct enumeration of all tensor components and slot replacements also agrees in the 18 cases through rank five, with equal paired contributions from each occupied slot.
6. **Evidence and scope.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49100073636) checked 437 exports at `bf019683af97a1e7bc028495a5387675714a6131`. The 425 previous printed types and transitive axiom sets match v1.5.0. T11 is certified. T12 must establish the cancellation in (70) after lowering indices and combining temporal and spatial transport. T13 and T15 also remain open for C3. [Verification](evidence/conformal-connection/verification.json)

# Fixed-endpoint frame covariance at v1.5.0

1. **Statement.** For a fixed physical emitter and receiver, every intermediate observer recovers the same null momentum from the measured energy and direction. The scalar arrival value is the emitted value plus the integral of the prescribed source along the selected ray. Brightness, temperature and all well-defined multipoles therefore agree in the receiver’s basis. [Endpoint proof](CMBLean/FixedEndpoint.lean) The exact comparison in §VI B follows the same photon through each change of direction label. The retained-order expansions (73)–(75) have their separate T09 hypotheses.
2. **Physical endpoints.** For a null momentum, a symmetric pairing, a unit observer and positive measured energy, the reconstructed momentum is the input and the direction is unit and spatial. Induction gives exact composition for any finite list. The list may vary along the ray. The physical emitter and receiver can have different velocities. Their measured energies and directions enter at their respective events.
3. **Scalar transport.** Each solution supplies its own distribution, emitter condition and derivative along the selected characteristic. Momentum reconstruction removes the intermediate observers from the derivative. The fundamental theorem of calculus gives the same terminal value for a common prescribed integrable scalar source, including collisionless propagation. Existence of the solutions and selection of the same ray at a caustic are inputs. A collision law coupled to an unknown sky requires its own well-posedness argument.
4. **Observables.** At each unit direction and positive energy the arrival result identifies the receiver distributions. The third moments agree by integral congruence. Nonnegative temperatures follow by injectivity of the fourth power for a common positive radiation constant. A common sphere test gives every multipole, including the mean. Physical use requires convergent integrals. Changing the physical receiver changes the label and Doppler factor as in T06–T07.
5. **Transport and hierarchy.** A local phase curve represents the incoming scalar history near reception after a shift of affine parameter. Differentiation supplies the microscopic input of T00. The chart restriction represents the first distribution, whose brightness equals the second on the sphere. For a finite expansion of the second sky, the T01 pairing and T02 derivative convert the first chart’s angular term into a finite sum. T03 reduces the acceleration, shear and rotation terms at rank two and above. Antisymmetry removes the longitudinal rotation contraction. The transverse rotation term preserves rank. The monopole derivative vanishes and the dipole uses (26) directly. An infinite derivative series requires T02’s convergence hypotheses. [Hierarchy proof](CMBLean/ReceiverHierarchy.lean)
6. **Checks and scope.** In a time-dependent frame, 120 exact photon reconstructions and 48 third energy moments with zero or nonzero source agreed. At ranks 2 through 7 the angular reductions agreed with the direct screened derivative as polynomials modulo the unit-sphere relation. Both frozen hashes, 146 labels and 101 equations passed the intake check. The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49071857433) reproduced 408 prior theorem types and axiom sets and checked 17 new theorems. The recorded commits for T06–T09 and T16 matched their successful builds. T06–T10 and T16 cover C2 under their respective hypotheses. C8 still needs T20. [Verification](evidence/fixed-endpoint/verification.json)

# Multipole relabelling at v1.4.3

1. **Statement.** At the order retained in (73), the common label shifts the dipole by $-v_a$ and preserves all higher multipoles. Undoing the change of argument adds $v_\perp^a\partial_{e^a}\tau$. For a finite PSTF sky, the lower and upper neighbours in (75) have coefficients $-(\ell-1)$ and $(\ell+1)(\ell+2)/(2\ell+3)$ for $\ell\ge2$. At rank one the quadrupole contraction has coefficient $6/5$. [Relabelling proof](CMBLean/MultipoleRelabelling.lean)
2. **Temperature and direction.** Write $d=v_a e^a$ and let $\rho$ be the derivative of the original to boosted reference-temperature ratio at zero tilt. T06 gives the direction tangent $-v_\perp$ in the original rest components. T07 gives the common-label derivative $-d-d\tau+\rho(1+\tau)$ from the bolometric integral for corresponding directions. The reference derivative is an input. The modulation and reference correction carry no angular derivative and are omitted only at the order of (73).
3. **Sign.** For a jointly differentiable sky evaluated along the moving label, the derivative of the argument contributes $-v_\perp^a\partial_{e^a}\tau$. Solving for the derivative at fixed argument gives the positive angular term in (75). This is a local derivative at zero tilt.
4. **Ranks and normalisation.** The vector reduction from T03 enters through the [acceleration tests](CMBLean/AccelerationHierarchy.lean) with radial weight zero and derivative weight one. For a source of rank $n$ the two targets have ranks $n+1$ and $n-1$. Orthogonality eliminates all other terms before summation. Testing with an arbitrary PSTF tensor and dividing by the target sphere normalisation gives the tensor pairing. The constant monopole differentiates to zero. Missing neighbours contribute zero, including at finite cutoffs.
5. **Independent checks.** Exact sphere moments reproduced 396 angular projections and 396 Doppler projections for four skies at target ranks 1–9. Sixteen separate inverse-boost examples reproduced the common-label and fixed-label derivatives with a varying reference ratio. The projection checks used harmonic projections of Cartesian monomials, including a sparse sky, an isolated quadrupole and a constant sky. The expected pairings came from polynomial coefficients and the integrals from isotropic monomial moments.
6. **Evidence and limits.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49016927040) checked seven new theorems and reproduced all 401 prior printed types and transitive axiom sets. The frozen intake passed both hash checks and the checks of 146 labels and 101 equations. Infinite skies require T02’s convergence hypotheses. T10 remains open. [Verification](evidence/multipole-relabelling/verification.json)

# Moving-screen rate at v1.4.2

1. **Statement.** At first order about FLRW, differentiating the two direction equations (D3) on the original screen gives $P(\nabla_u v+\nabla_e v+Hv)$. The variation of the observer projector contributes $-EH\,Pv$ before division by $-E$. The acceleration, shear and vorticity terms in (8) give the same rate independently. [Lean proof](CMBLean/MovingScreen.lean)
2. **Ray and observers.** First variation in a common frame through FLRW, with one differentiable photon family, a common base observer gradient and the direction equations (D3). The independent kinematic calculation takes the three variations in (8) as inputs. In the identified frame, the differences of the first observer and gradient variations represent the spatial tilt and its covariant gradient. The algebra allows arbitrary differences, so it applies in particular to a spatial tilt. Existence of a congruence realising the data is an input.
3. **Projector.** The derivative of inverse energy along the affine ray is H at the FLRW member. Hence the background direction derivative is Hp − EH e = EH u and its contraction with u is −EH, as in (D4). In the variation of the observer projector the term proportional to u vanishes on the original screen. The free observer slot supplies −EH Pv. Equation (76), differentiated at fixed screen, supplies the projected tilt derivative alone.
4. **Subtraction and order.** The common variation of momentum cancels. The derivative of the inverse-energy rate multiplies the original photon and the energy variation multiplies the zero background screen rate. This leaves (9) and (D5) after division by −E. Products of the tilt with first-order acceleration, shear or expansion perturbations are beyond this derivative. Retaining them requires the finite family.
5. **Independent calculation.** With L the spatial gradient of v, the shear contributes the symmetric part of L applied to e, less the trace term. The signed curl contributes the antisymmetric part. The trace is longitudinal, so projection leaves L e on the screen. The acceleration variation adds the time derivative and Hv. Rest components intertwine the two screen representations. Sixteen exact rational examples with varying null momentum and normalized observers, including longitudinal, transverse, mixed and zero relative tilts. Both the projector term and the kinematic reduction agree with the direct derivative.
6. **Evidence.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49012485402) checked 401 exports, including eight new theorems. The previous 393 printed types and axiom sets agree with v1.4.1. The frozen intake passed both hash checks and the checks of 146 labels and 101 equations. T09 and T10 remain open. [Verification](evidence/moving-screen/verification.json)

# Bolometric boost at v1.4.1

1. **Statement.** For a fixed event and corresponding photon directions, the Doppler factor $\mathcal D=\gamma(1-v_a e^a)$ is positive and independent of energy. The scalar distribution gives $\widetilde\Pi(\widetilde e)=\mathcal D^4\Pi(e)$ and hence $\widetilde T(\widetilde e)=\mathcal D T(e)$ for nonnegative bolometric temperatures. The ratio in (14) also carries the factor $T_R/\widetilde T_R$. [Lean proof](CMBLean/BrightnessBoost.lean)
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

$$
R_N-R_C-P_\ell = \frac{-4(2\ell^2+2\ell-3)}{(2\ell-3)(2\ell-1)(2\ell+3)(2\ell+5)}.
$$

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

The entries are the frozen left-hand coefficients for target rank $\ell\ge4$ from lines 921–940. Here $c_2=(\ell+1)(\ell+2)/[(2\ell+3)(2\ell+5)]$. The last column describes the Lean projection evidence. The table-wide projections, bounds and limits are certified in [T04](evidence/hierarchy-table/verification.json).

| Row | Source rank and channel | Redshift | Aberration | Sum on LHS | Projection at v1.3.51 |
|---|---|---|---|---|---|
| 1 | $\ell-1$, acceleration | $4$ | $\ell-1$ | $\ell+3$ | Derived. [Acceleration projection evidence](evidence/acceleration-hierarchy/verification.json) |
| 2 | $\ell+1$, acceleration contraction | $4(\ell+1)/(2\ell+3)$ | $-(\ell+1)(\ell+2)/(2\ell+3)$ | $-(\ell+1)(\ell-2)/(2\ell+3)$ | Derived. [Acceleration projection evidence](evidence/acceleration-hierarchy/verification.json) |
| 3 | $\ell-2$, shear PSTF product | $4$ | $\ell-2$ | $\ell+2$ | Derived, transposition and signed limit certified in [T05](evidence/shear-top-hierarchy/verification.json) |
| 4 | $\ell+2$, shear double contraction | $4c_2$ | $-(\ell+3)c_2$ | $-(\ell-1)c_2$ | Derived. [Shear projection evidence](evidence/shear-double-mixed/verification.json) |
| 5 | $\ell$, mixed PSTF shear | $8\ell/(2\ell+3)$ | $-3\ell/(2\ell+3)$ | $5\ell/(2\ell+3)$ | Derived. [Shear projection evidence](evidence/shear-double-mixed/verification.json) |
| 6 | $\ell$, oriented rotation | $0$ | $-\ell$ | $-\ell$ | Derived. [Rotation evidence](evidence/rotation-hierarchy/verification.json) |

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
| Does the startup sequence lead to the next proof? | The current handoff gives the two remaining shear projections, their source ranks and acceptance conditions. The v1.3.25 design history and v1.3.24 forecast are marked as historical. A contract reference to an absent recovery directory was removed. [Current handoff](V1.3-NEXT.md) |

# T05 closure review at v1.3.48

1. **Statement.** For every target rank ℓ≥4, shear acting on an arbitrary rank-(ℓ−2) PSTF brightness mode gives the coefficient +(ℓ+2) on the left of (16) and −(ℓ+2) on the right. The signed right-hand coefficient divided by ℓ tends to −1, as required by (22).
2. **Hypotheses.** The rest space admits a real orthonormal basis indexed by Fin 3. Shear, incoming mode and arbitrary test tensor are fixed by the PSTF projection. Writing ℓ=m+4 covers all ranks required by Table I.
3. **Derivation.** The source split isolates the two shear terms of (20). The normalized sphere test uses (28) and (29) and the screened derivative. Orthogonality removes the two lower ranks. Equal-rank pairing leaves the PSTF projection of the symmetric product of shear and the incoming mode.
4. **Normalisation and sign.** The integration measure is sphereArea and the divisor is skyDelta ℓ. Redshift and angular weights (4,−1) give 4+(ℓ−2) on the left. Transposing both gives its negative on the right. The leading coefficient is the limit of that signed number divided by ℓ.
5. **Reproduction.** [Verification](evidence/shear-top-hierarchy/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45998604742). All 343 exported types and axiom reports were inspected. All 339 previous entries agree with the T00 acceptance record. The only reported foundational axioms are Classical.choice, Quot.sound and propext.
6. **Scope.** T05 and T04 row 3 are accepted. T04 and C1 remain open. The sign theorem concerns the frozen manuscript and does not adjudicate historical priority or wording.

# T00 closure review at v1.3.47

1. **Statement.** At one event and direction the Fréchet derivative of the bolometric moment evaluated on the observer and spatial streaming lifts gives the left-hand side of (20). The right-hand side has redshift $-4Q\Pi$, positive screened angular advection, and the collision moment. The target signs were checked against page 6 of the frozen v1.1.6 manuscript.
2. **Hypotheses.** There is an affine ray for each positive energy with the same central observer, metric and direction. A chart represents horizontal motion and angular change by the supplied lifts and path tangent. The distribution has a total phase-space derivative and obeys its scalar collision law along each path. Weighted local measurability, an integrable local Lipschitz envelope, weighted energy and collision integrability, and both endpoint limits are explicit.
3. **Derivation.** The velocity theorem uses the proved null split, energy rate (17) and projected direction rate (18) with the oriented force (19). The chain rule gives the streaming identity for each ray. Multiplication by the square of the photon energy and integration produce the brightness weights. The proved positive-energy integration by parts gives the factor −4. Dominated differentiation identifies the actual chart derivative of the same brightness integral on all three lifts.
4. **Normalisation and orientation.** The source here is the affine derivative of the distribution. Its brightness moment has weight $E^2$; equivalently the per-unit-energy-normalised source $C_{\rm aff}/E$ carries the brightness weight $E^3$. Moving the negative angular velocity to the right gives the positive aberration term. The oriented raising and signed basis check are retained in the [direction-rate evidence](evidence/photon-direction-rate/verification.json).
5. **Reproducibility.** [Verification](evidence/brightness-liouville/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45990995454). The 339 source exports match their printed types, theorem maps and axiom reports. All 336 previous printed types and transitive axiom reports were preserved.
6. **Scope and decision.** T00 is certified for the specified local, metric-compatible affine-ray and chart hypotheses. The [bolometric identity](evidence/bolometric-energy/verification.json), [energy rate](evidence/photon-energy-rate/verification.json) and [direction rate](evidence/photon-direction-rate/verification.json) discharge the preceding obligations. The collision physics is supplied. Table I, the remaining C1 groups and the global existence of a transport solution are outside this result.

# Equations (18) and (19) review at v1.3.46

1. **Statement.** Along the ray, the constructed photon direction has a component derivative. Adding the along-ray connection and projecting gives the screened rate in (18). The vector inside the screen is built from the three terms in (19).
2. **Hypotheses.** The metric-compatible affine ray and threading satisfy the hypotheses of (17). At the event a surjective linear rest-component map annihilates the observer and pulls the rest inner product back to $g+u^\flat\otimes u^\flat$. The lower shear and rotation forms agree with their spatial components on every pair of slots.
3. **Proof.** Differentiating reciprocal energy with (17) gives $d(1/E)/d\lambda=\Theta/3+A\cdot e+\sigma(e,e)$. The product rule for $p/E-u$ and affine transport give the full covariant derivative. Raising the free index of (1) gives the projected observer gradient. The isotropic expansion cancels, leaving the radial subtraction in the screen projector.
4. **Fidelity.** The existing T03 raised action pairs with $y$ as $\varepsilon(y,e,\omega)$. Its radial contraction vanishes. For $e=b_1$ and $\omega=b_2$ in a positive orthonormal frame, its contribution to (18) has $b_0$-component $-E$. This distinguishes the two index orders at positive photon energy.
5. **Reproducibility.** The [pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45957878491) checked 336 exports. All 332 previous types and transitive axiom reports were preserved. [Verification](evidence/photon-direction-rate/verification.json)
6. **Scope.** Projection is applied to the covariant derivative at the event. The rest frame and lower-index component identifications are supplied. The result establishes the two kinematic rates together with v1.3.45; the distribution-level transport and differentiation through the integral in (20) remain open.

# Equation (17) review at v1.3.45

1. **Statement.** The conclusion is the affine-parameter derivative of the function $-g(p,u)$, with the direction defined by $p/E-u$.
2. **Hypotheses.** The metric and field components have derivatives along the ray. Metric compatibility holds for every pair of frame vectors, the photon has zero covariant acceleration, and the observer gradient satisfies (1) in both free slots. The photon is null with positive measured energy and the observer is unit timelike.
3. **Proof.** Two applications of the bilinear differentiation rule produce the metric and field derivatives. Metric compatibility combines the frame terms into covariant derivatives. The photon derivative vanishes by affine transport. Nullity leaves the isotropic factor $E^2$, spatiality gives the acceleration and shear contractions, and skew symmetry annihilates the rotation diagonal.
4. **Fidelity.** The sign follows from $E=-g(p,u)$, the expansion enters as $\Theta/3$, and the general shear enters through both directional slots. Equation (17) is insensitive to the sign convention for the vorticity two-form. That orientation must be checked for (18).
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

Prove the coefficient/monomial bridge for arbitrary homogeneous coordinate polynomials, then general-rank basis-independent trace/Laplacian, independently characterized PSTF and sphere/physical bridges. The six-milestone provisional forecast remains in PROJECT-FORECAST.md; it is not a certification or deadline.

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

Complete finite-sum/coordinate reconstruction for arbitrary homogeneous polynomials, then general-rank basis-independent trace, the trace–Laplacian identity, PSTF projection and contractions, intrinsic sphere derivatives and normalization integrals. Physical transport and observer/threading transformations retain their separate contracts. See PROJECT-FORECAST.md for the provisional hours estimate; it has no proof status.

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
