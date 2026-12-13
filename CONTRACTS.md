# CMB Lean theorem contracts — specifications frozen at v1.1.1; status updated v1.5.2

Baseline: TG-FrameCovariantCMBR-v1.1.6-arxiv, unchanged. The specifications below are linked to compiled evidence as each group is certified. T00–T12 and T16 are certified. The other 7 groups are open. See the [current handoff](V1.3-NEXT.md) and the [group index](certificate-groups.csv) for manuscript labels, source lines and evidence. Dated progress notes record the state at their own checkpoints.

## Definitions shared by the contracts

The spacetime metric has signature (-,+,+,+). A threading is a future unit timelike field u, not a gauge choice. Set h=g+u⊗u, p=E(u+e), E>0, g(u,e)=0, g(e,e)=1, and P=h-e⊗e. The spatial derivative projects the derivative and all tensor slots. Set A=∇ᵤu, Θ=div u, H=Θ/3, and use precisely the shear/vorticity orientation in (1). K=A+σ(e)+ε(e,ω); K⊥=PK. No scalar-mode or vorticity restriction is made in the general angular contracts.

At one event let V be the three-dimensional real inner-product rest space. Symmetric tensors are symmetric multilinear forms Vⁿ→ℝ; trace means contraction of any pair with an orthonormal basis. PSTF is the orthogonal projection onto symmetric trace-free tensors, not an assumed contraction rule. Define Oₙ(e)=PSTF(e⊗ⁿ), P_T(x)=T(x,…,x). Polynomial degree n is a natural number; lower ranks are used only with n≥1 or n≥2 as appropriate. The zero polynomial is allowed. Coordinate polynomial calculations use Fin 3 and require an isometry-equivariance bridge before receiving tensor credit.

On the unit sphere βₙ=n!/(2n−1)!! with β₀=1, Δₙ=4πβₙ/(2n+1). No αₙ convention is imported: v1.1.6 mentions αₙ only in its external normalisation comparison, without an internal normative definition. Establish that comparison's bridge before using αₙ. In particular, harmonic derivatives (2)–(5) and algebraic contractions (7) are separate interfaces. Physical k obeys k̇=−Hk; a nonzero mode means k≠0. The scalar expansion sign is X=−ΣX(k)Q as stipulated in Table III.

Order statements retain the paper's almost-FLRW magnitude interpretation. They are not exact equalities of unrestricted fields. Exact finite boosts, derivatives of a one-parameter family at zero tilt, and selected products of physical small quantities must be separate theorems. A finite Taylor coefficient does not supply a uniform remainder bound. No global second-order gauge construction is introduced.

## T00 — photon rates and brightness Liouville

Anchors: (1), (17)–(20). For a Lorentzian metric-compatible connection, a C¹ unit field u, and an affinely parametrised future null geodesic p with ∇ₚp=0, define E=−g(p,u) and e=p/E−u. Prove E′=−E²(H+A·e+σ(e,e)) and h∇ₚe=−EK⊥, with K as (19). These are exact kinematic statements. For a differentiable distribution f on the future null cone obeying its transport equation, prove the energy-integrated equation (20). Require integrability of E³f and E⁴∂Ef, vanishing E⁴f at both energy endpoints, and dominated differentiation for spacetime/direction derivatives through the integral. First prove the integration-by-parts identity ∫₀∞E⁴∂Ef=−4∫₀∞E³f. The collision functional is an explicit input; no exact Thomson theorem is implied by the truncated RHS of (16).

**Energy integration proved at v1.3.44.** At fixed event and photon direction, integration by parts on a finite energy band retains both endpoint values of $E^4 f$. On positive energies, integrability of $E^3 f$ and $E^4\partial_E f$ and vanishing $E^4 f$ at both ends give $\int_0^\infty E^4\partial_E f\,dE=-4\int_0^\infty E^3 f\,dE$. The lower limit is taken from positive energies. T00 remains open for the geodesic rates and transport equation. [Evidence](evidence/bolometric-energy/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45939882446)

**Photon energy rate proved at v1.3.45.** Equation (17) is proved along an affinely parametrised photon ray. Differentiating the measured energy $E=-g(p,u)$ in a varying local frame and contracting the threading gradient (1) gives $dE/d\lambda=-E^2(\Theta/3+A_a e^a+\sigma_{ab}e^a e^b)$. Antisymmetry cancels the vorticity contribution for arbitrary rotation. The measured energy is positive and the constructed direction is spatial and unit. The theorem assumes metric compatibility and the threading decomposition on arbitrary slots. The projected direction rate and brightness transport remain open. [Evidence](evidence/photon-energy-rate/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45952555782)

**Projected photon direction rate proved at v1.3.46.** Differentiating $e=p/E-u$ along the affine ray, adding the connection and projecting into the observer rest space gives $h\nabla_p e=-E K_\perp$ in (18). The vector $K$ in (19) is the sum of acceleration, raised shear on $e$, and the rotation vector with pairing $\varepsilon(y,e,\omega)$ against a test vector $y$. In a positive orthonormal frame with $e=b_1$ and $\omega=b_2$, the rotation contribution to the rate has $b_0$-component $-E$. The event's rest frame and lower-index component identifications are explicit hypotheses. T00 remains open for (20). [Evidence](evidence/photon-direction-rate/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45957878491)

**Accepted at v1.3.47.** The local brightness equation (20) follows from the microscopic collision law along affine photon rays at every positive energy through one event and direction. With $Q=\Theta/3+A_a e^a+\sigma_{ab}e^a e^b$, the right-hand side is $-4Q\Pi+K_\perp^a\partial_{e^a}\Pi+C[\Pi]$. The proof identifies both derivatives of the bolometric brightness and carries the energy moment of the supplied affine collision source. The local chart velocities, ray data and collision law are supplied; the differential identity and passage under the integral are proved. [Verification](evidence/brightness-liouville/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45990995454)

## T01 — PSTF/polynomial equivalence

Anchors: (6), (7), (23), (24), (32), Table III C5–C6, Appendix B. For every n, prove the map T↦P_T is injective on symmetric tensors and maps them bijectively to homogeneous degree-n polynomials; trace-free tensors correspond to harmonic polynomials. For n≥2 prove ΔP_T=n(n−1)P_trace(T). Prove T·Oₙ=T·e⊗ⁿ for trace-free T, basis independence, the raising and contraction identities, Oₙ·Oₙ=βₙ on the sphere, and the angular orthogonality integral with Δₙ. For (32) require m≥2 and a symmetric T whose single trace is itself trace-free. Do not apply that one-trace formula to arbitrary tensors with nonzero repeated trace. Full PSTF must be defined independently.

**Table III C5.5 proved at v1.3.35.** The free-index sky integral vanishes for unequal ranks. At equal rank it is the independent STF projector times $\Delta_n$, including at rank zero. [Full theorem](CMBLean/AngularNormalization.lean) · [Pinned evidence](evidence/angular-normalization/verification.json)

**Equation (32) proved at v1.3.36.** For symmetric inputs with STF single trace, the one-trace correction equals the independent STF projection. The rank-two and rank-three cases require only symmetry. The high-rank theorem takes vanishing double trace explicitly. [Proof](CMBLean/SingleTrace.lean) · [Pinned evidence](evidence/single-trace/verification.json)

**Equation (7) proved at v1.3.37.** The unit-direction single and double contractions are tensor equalities for every natural output rank. The proof includes the scalar output in both cases and the two coefficient limits. [Proof](CMBLean/AngularContractions.lean) · [Pinned evidence](evidence/angular-contractions/verification.json)

**Table III C5.7 proved at v1.3.38.** The fully contracted STF kernel equals the trace of the independent projection, $2\ell+1$ in three spatial dimensions, including rank zero. [Proof](CMBLean/ProjectorTrace.lean) · [Pinned evidence](evidence/projector-trace/verification.json)

**Equation (24) proved at v1.3.39.** For positive input rank the product of a unit direction with the angular tensor satisfies the full free-index identity with coefficient $\ell/(2\ell+1)$. STF acts only on the trailing slots of the metric term. At scalar rank the product equals the dipole. [Proof](CMBLean/AngularRaising.lean) · [Pinned evidence](evidence/angular-raising/verification.json)

**Equation (6) proved at v1.3.40.** The positive unit-direction norm satisfies the two quotients of Table III C5.3. The predecessor quotient starts at $\ell=1$, and the successor quotient includes $\ell=0$. [Proof](CMBLean/AngularNorm.lean) · [Pinned evidence](evidence/angular-norm-ratios/verification.json)

**Spatial isometry proved at v1.3.41.** At every rank, STF projection commutes with tensor pullback by a spatial linear isometry equivalence, with independently chosen orthonormal bases. The angular tensor corollary holds for arbitrary direction vectors and includes rank zero. [Proof](CMBLean/SpatialIsometry.lean) · [Pinned evidence](evidence/spatial-isometry/verification.json)

**Accepted at v1.3.42.** The [contract-to-theorem index](evidence/harmonic-fixed-points/verification.json) identifies the compiled statement for every obligation. [Printed types](evidence/harmonic-fixed-points/exported-types.json) give all rank, unit-vector and trace hypotheses. Scalar and dipole reconstruction follow from low-degree harmonicity and the low-rank identity projector. The spatial gradient divergence referenced in C6.7 belongs to the separate spatial-harmonic calculus.

## T02 — angular derivative and rank

Anchors: (25)–(26). For a symmetric rank-n tensor T and n≥1, prove DP_T(x)[v]=nT(v,x,…,x), and DP_T(x)[x]=nP_T(x). For |e|=1, prove DP_T(e)[K−(K·e)e]=DP_T(e)[K]−n(K·e)P_T(e). For PSTF T use T01 to rewrite the derivative contractions against Oₙ₋₁ and recover (26). Sum first over finitely many ranks. An infinite series version additionally requires uniform convergence of the derivative series, or a weak harmonic-testing argument. The polynomial pilot proves only the Euler identity, not T01 or the full derivative formula.

**Accepted at v1.3.43.** The infinite PSTF sky differentiates term by term on a sphere parameter patch when the mode values are summable at the centre and the derivative partial sums converge locally uniformly. With a summable radial correction, the screened derivative equals the difference of the two separately convergent sums in (26). The finite theorem includes the monopole. The infinite theorem evaluates the chart derivative on a velocity mapping to the screened direction. [Evidence](evidence/infinite-angular-sky/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/44964180784)

## T03 — acceleration, shear and rotation reductions

Anchors: (27)–(33). For arbitrary A,ω∈V, symmetric trace-free σ of rank 2, and symmetric trace-free T of rank n≥2, prove the four polynomial equalities printed in (27)–(30) on every unit e. Rank n−1 cases extend to n=1 with absent terms explicitly omitted; rank-zero cases are separate. The coefficients are n/(2n+1), 2n/(2n+3), n(n−1)/((2n+1)(2n−1)), and (n−1)/(2n−1), with the epsilon orientation of (1). Derive them from T01, including the vanishing antisymmetric contraction; do not assume the four equalities. No aligned-wavevector restriction is permitted in this group.

**Accepted at v1.3.33.** The [joint theorem](CMBLean/AngularReductions.lean) proves the four equalities with the same rest-space data. The [evidence record](evidence/angular-reductions/verification.json) names each scalar and dipole boundary theorem. Rotation preserves rank because the contraction with a symmetric pair vanishes. Its raised action has component +1 in a positive orthonormal frame. T00 carries the separate spacetime and transport obligations.

## T04 — hierarchy coefficient table

Anchors: (16), (20), (26)–(30), Table I. For each natural ℓ≥4 derive the six LHS coefficients by applying T03 to source ranks ℓ−1, ℓ+1, ℓ−2, ℓ+2, ℓ, ℓ and combining the energy factor 4 from T00. In row order the resulting coefficients must be ℓ+3, −(ℓ+1)(ℓ−2)/(2ℓ+3), ℓ+2, −(ℓ−1)(ℓ+1)(ℓ+2)/((2ℓ+3)(2ℓ+5)), 5ℓ/(2ℓ+3), −ℓ. All denominators must be proved nonzero. Separately prove boundedness of every redshift coefficient and the limits of coefficient/ℓ: 1, −1/2, 1, −1/4, 0, −1. A sum of the displayed rational coefficients is only conditional algebraic support, not a derivation of the table.

**Progress at v1.3.48.** Row 3 is derived for every ℓ≥4. Derive Table I rows 4 and 5 by testing the shear source from incoming ranks ℓ+2 and ℓ against an arbitrary rank-ℓ PSTF mode. Rows 1, 2 and 6 and the outstanding boundedness and limit obligations remain in T04. [Verification](evidence/shear-top-hierarchy/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45998604742)

**Progress at v1.3.49.** All three shear channels of Table I are derived for every target rank ℓ≥4. Incoming rank ℓ+2 gives the double contraction in row 4. Incoming rank ℓ gives the mixed PSTF contraction in row 5. Their left-hand coefficients are −(ℓ−1)c₂ and 5ℓ/(2ℓ+3), respectively, with c₂=(ℓ+1)(ℓ+2)/[(2ℓ+3)(2ℓ+5)]. The projection with independent redshift and angular weights gives the redshift term, aberration term and their signed sum for both rows. [Shear projection evidence](evidence/shear-double-mixed/verification.json)

**Progress at v1.3.50.** Both acceleration channels of Table I are derived for arbitrary acceleration and every target rank ℓ≥4. For incoming rank ℓ−1 the PSTF product has coefficient ℓ+3. For incoming rank ℓ+1 the single contraction has coefficient −(ℓ+1)(ℓ−2)/(2ℓ+3). Each coefficient follows from three normalized tests (redshift, aberration and their sum) using (20) and (26)–(27). Row 6 and the table-wide estimates remain open. [Acceleration projection evidence](evidence/acceleration-hierarchy/verification.json)

**Progress at v1.3.51.** All six Table I rows now have individual projection proofs for ℓ≥4. In row 6 the oriented vorticity term has zero radial redshift. Its angular coefficient on the left of (16) is −ℓ, and its projection onto every other rank vanishes. [Lean proof](CMBLean/RotationHierarchy.lean) The table-wide assembly, denominator, boundedness and limit obligations remain open. [Verification](evidence/rotation-hierarchy/verification.json)

**Certified at v1.3.52.** Table I is certified for every natural target rank ℓ≥4. All six projections use one rank-ℓ PSTF test tensor. Each redshift coefficient lies in [0,4]. Dividing the signed left-hand coefficients of (16) by ℓ gives limits 1, −1/2, 1, −1/4, 0 and −1 in table order. [Lean proof](CMBLean/HierarchyTable.lean) Both denominator factors and their product are positive. [Verification](evidence/hierarchy-table/verification.json)

## T05 — top-rank shear sign

Anchors: (16), (22), Table I row 3. For ℓ≥4 and arbitrary rank-(ℓ−2) PSTF T and shear σ, derive the coefficient of PSTF(σ⊗T) on the LHS as 4+(ℓ−2)=ℓ+2 from the leading harmonic component of T03. Transposition negates it. Derive the leading RHS coefficient −1 after division by ℓ and passage to the limit. Arithmetic alone receives no sign-derivation credit; orientation/sign and normalisation bridges must already be proved. Historical claims about a published misprint remain documentary, not Lean results.

**Certified at v1.3.48.** For every target rank ℓ≥4, shear acting on an arbitrary rank-(ℓ−2) PSTF brightness mode gives the coefficient +(ℓ+2) on the left of (16) and −(ℓ+2) on the right. The signed right-hand coefficient divided by ℓ tends to −1, as required by (22). The normalized sphere projection is tested against every PSTF target tensor. [Lean declarations](CMBLean/ShearHierarchy.lean) · [Verification](evidence/shear-top-hierarchy/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45998604742)

## T06 — exact photon frame map

Anchors: §VI B (around (73)); (D1)–(D2) for the first-order corollary. In one Lorentzian tangent space let u future unit timelike, e spatial unit, E>0, v spatial with |v|²<1, γ=(1−|v|²)^(−1/2). Set ũ=γ(u+v), p=E(u+e), Ẽ=−g(p,ũ), ẽ=p/Ẽ−ũ. Prove Ẽ=γE(1−v·e)>0, g(ẽ,ũ)=0, g(ẽ,ẽ)=1, and reconstruction p=Ẽ(ũ+ẽ). For v(t)=tw, take derivatives at t=0 to obtain dẼ/dt=−Ew·e and dẽ/dt=−w+(w·e)(u+e). (D1) and (D2) are first-order formulas, not the exact finite map. No geodesic assumption is needed for this pointwise group.

**Certified at v1.4.0.** At one event, a subluminal spatial tilt gives a future unit observer ũ = γ(u+v). The photon has measured energy Ẽ = γE(1−v·e) > 0 and unit spatial direction ẽ = p/Ẽ−ũ. Both observers reconstruct the same null momentum. Along v(t)=tw, the derivatives at zero tilt are −E(w·e) and −w+(w·e)(u+e), as in (D1)–(D2). [Lean proof](CMBLean/PhotonBoost.lean) The time orientation is tested by negative pairing with u. The subluminal bound and the nonnegative rest metric imply a strictly positive Doppler factor for every unit photon direction. [Verification](evidence/photon-boost/verification.json)

## T07 — fourth-power brightness boost

Anchors: §VI B following (73), (14). With T06, a measurable nonnegative scalar phase-space f and finite brightness at the event/direction, substitute Ẽ=𝒟E into ∫Ẽ³f dẼ, with 𝒟>0 independent of E at fixed direction. Prove Π̃(ẽ)=𝒟⁴Π(e). Bolometric directional temperatures transform as T̃(ẽ)=𝒟T(e) for the same positive radiation constant. The monopole-normalised τ needs the transformed directional mean; do not infer τ̃=τ−v·e exactly.

**Certified at v1.4.1.** For a fixed event and corresponding photon directions, the Doppler factor $\mathcal D=\gamma(1-v_a e^a)$ is positive and independent of energy. The scalar distribution gives $\widetilde\Pi(\widetilde e)=\mathcal D^4\Pi(e)$ and hence $\widetilde T(\widetilde e)=\mathcal D T(e)$ for nonnegative bolometric temperatures. The ratio in (14) also carries the factor $T_R/\widetilde T_R$. [Lean proof](CMBLean/BrightnessBoost.lean) The original weighted distribution is integrable over positive energies. Rescaling proves integrability in the second frame. The reference temperatures are positive inputs in the ratio identity. [Verification](evidence/brightness-boost/verification.json)

## T08 — moving-screen rate shift

Anchors: (8)–(9), (76), (D3)–(D5). Let the fields and tilted congruence form differentiable families through FLRW, with ũ=u+v to first order, u·v=0 and the T00 direction equations. Compare screen vectors by the original screen projection. Prove the first retained variation of K⊥ is P(∇ᵤv+∇ₑv+Hv). In particular derive the projector contribution P(v⊗u♭+u⊗v♭)∇ₚe=−EH Pv at retained order, using the background value of (D4). Differentiate the projector as well as the direction. Record that products of v with first-order A,σ or nonbackground Θ are omitted in this rate statement; retaining them requires the exact finite-family expression. The kinematic route via (8) must reproduce the same result independently.

**Certified at v1.4.2.** At first order about FLRW, differentiating the two direction equations (D3) on the original screen gives $P(\nabla_u v+\nabla_e v+Hv)$. The variation of the observer projector contributes $-EH\,Pv$ before division by $-E$. The acceleration, shear and vorticity terms in (8) give the same rate independently. [Lean proof](CMBLean/MovingScreen.lean) The family data identify the differences of the observer and gradient variations with the tilt and its covariant gradient. The local direction law and the three kinematic variations are hypotheses. The result is the derivative at the FLRW member. [Verification](evidence/moving-screen/verification.json)

## T09 — multipole relabelling

Anchors: (53), (73)–(75). Let τ be a finite PSTF sky expansion and v spatial. The rank-ℓ coefficient (ℓ≥2) of v⊥·∂eτ is exactly −(ℓ−1)PSTF(v⊗τ_{ℓ−1})+(ℓ+1)(ℓ+2)/(2ℓ+3) v⌟τ_{ℓ+1}. Derive by T03, then identify this as the angular part of the retained-order boost using T06/T07. Doppler modulation −(v·e)τ and the mean-normalisation correction are excluded only at the specified angularly enhanced order, not identically zero. Include the dipole separately. Infinite expansions require T02's convergence bridge.

**Certified at v1.4.3.** At the order retained in (73), the common label shifts the dipole by $-v_a$ and preserves all higher multipoles. Undoing the change of argument adds $v_\perp^a\partial_{e^a}\tau$. For a finite PSTF sky, the lower and upper neighbours in (75) have coefficients $-(\ell-1)$ and $(\ell+1)(\ell+2)/(2\ell+3)$ for $\ell\ge2$. At rank one the quadrupole contraction has coefficient $6/5$. [Relabelling proof](CMBLean/MultipoleRelabelling.lean) The reference-ratio derivative and joint differentiability of the sky are inputs. The full first variation retains both modulation and the reference correction. The angular projection uses arbitrary target PSTF tests and finite support. [Verification](evidence/multipole-relabelling/verification.json)

## T10 — fixed-endpoint frame covariance

Anchors: §VI B, (73)–(75), (D1)–(D5). For a single scalar distribution transported by the same null flow (or a covariant collision transport law), prove that expressing photon data successively through intermediate future-unit observers composes to the direct expression between fixed physical emitter and receiver observers. Prove Π_R and T_R as functions of the receiver's unit direction agree for all intermediate threadings. For every well-defined multipole integral, deduce equality in that fixed receiver basis. The transport-to-hierarchy identification must use T00–T03, not an assumption that two hierarchy solutions are already equal. Raw skies in different physical receiver frames are not asserted equal. Existence/uniqueness of the transport solution and any caustic ray-selection rule must be explicit hypotheses until separately proved.

**Certified at v1.5.0.** For a fixed physical emitter and receiver, every intermediate observer recovers the same null momentum from the measured energy and direction. The scalar arrival value is the emitted value plus the integral of the prescribed source along the selected ray. Brightness, temperature and all well-defined multipoles therefore agree in the receiver’s basis. [Endpoint proof](CMBLean/FixedEndpoint.lean) The two descriptions require solutions on the same ray, including a common branch choice at a caustic. The receiver equality holds at every rank. The explicit reduction of (20) uses the local transport hypotheses and a finite PSTF sky. [Hierarchy proof](CMBLean/ReceiverHierarchy.lean) The arrival formula proves uniqueness of the terminal scalar for the given initial data and source. Existence and a common scalar source are inputs. [Verification](evidence/fixed-endpoint/verification.json)

## T11 — conformal spatial connection

Anchors: (57)–(61). For a torsion-free spatial connection and its background connection, C=∇−∇̊, prove the tensor-slot sum (57) for contravariant tensors. In the first-order scalar conformal sector impose Cᶜ_ab=δᶜ_a g_b+δᶜ_b g_a−h_ab gᶜ, g=DΦ_C, and derive (59). For a rank-ℓ PSTF brightness tensor, track the basis and metric contractions and derive (60), then use T02 on degree ℓ−1 to obtain g·∂eΠ. Treat ℓ=0 separately and ℓ=1 without negative slots. This ambient derivative has a longitudinal component. Certification of (61) requires the tensor/basis bridge; Euler algebra alone is insufficient.

**Certified at v1.5.1.** For each PSTF brightness multipole, the scalar conformal connection in the free-streaming term gives the ambient derivative $g^a\partial\Pi/\partial e^a$ with unit coefficient, where $g_a=D_a\Phi_C$. Its longitudinal part is $\ell(g_a e^a)\Pi$ at rank $\ell$. [Connection proof](CMBLean/ConformalConnection.lean) The local proof uses a common component derivative and the metric transpose on each test slot. Torsion symmetry and first-order conformal metric compatibility give (58)–(59). The two contractions in (60) are derived for rank at least two. The scalar and dipole are treated separately. The cancellation in (70) belongs to T12. [Verification](evidence/conformal-connection/verification.json)

## T12 — conformal normalisation cancellation

Anchor: (70), §V G. For h=e^(2Φ_C)h̊ and corresponding unit vectors e=e^(−Φ_C)e̊, prove Oₙ=e^(−nΦ_C)O̊ₙ and corresponding coefficient scaling Πₙ=e^(nΦ_C)Π̊ₙ for the same brightness. Along a differentiable ray, prove d(e^(nΦ_C)Π̊ₙ)/dt=e^(nΦ_C)(dΠ̊ₙ/dt+n(dΦ_C/dt)Π̊ₙ). Substitute into the complete temporal plus spatial transport to identify cancellation of the longitudinal term isolated in T11. Do not discard that term by definition; prove the sign after index lowering and time/spatial split. The screen term's retained-order invariance is a distinct corollary. No tensor-sector conformal geometry is assumed.

**Certified at v1.5.2.** In (70) the upper angular basis and lower coefficients acquire reciprocal factors. Differentiating the raised coefficient along the ray cancels both the temporal normalisation term and the longitudinal spatial term of (61). The transverse derivative survives with unit coefficient at first order in the scalar geometry. [Normalisation proof](CMBLean/ConformalNormalisation.lean) The proof compares one common rank mode on the two unit skies. It uses the ray split into temporal and directional rates, a symmetric metric-compatible temporal comparison, and T11’s spatial hypotheses. Common connection terms are expressed in the reference triad. The first variation scales the potential and gradient together with the reference mode fixed. [Verification](evidence/conformal-normalisation/verification.json)

## T13 — scalar curvature potential

Anchors: (63)–(67), (E1). For an irrotational congruence, take the exact Gauss equation (65) and the stated shear propagation equation as named hypotheses and algebraically derive (66), including σ². At σ=0 conclude ³R_PSTF=E+π/2. Separately, under the first-order conformal scalar curvature relation (63) and potential definition (64), derive Hess_PSTF(Φ_C−Φ_H)=0. Conclude Φ_C=Φ_H only on a specified domain on which this Hessian is injective. A concrete target is a nonzero flat Fourier mode with wavevector q≠0; show q⊗q−|q|²h/3≠0. An unrestricted flat-patch assertion is false: constants, linear functions and |x|² lie in the kernel. A uniform convergence is not zero optical distortion. This qualification is a fidelity issue in the prose, not a reason to change the manuscript.

## T14 — line-of-sight efficiency

Anchors: (54)–(56), (68)–(69), (87). Let s>0, F:[0,s]→ℝ² continuous, Δe(χ)=−∫₀χF(r)dr. Prove ∫₀ˢΔe(χ)dχ=−∫₀ˢ(s−r)F(r)dr. For C¹ emitted τ_E(x,e), prove the tangent-direction chain rule for τ_E(x−(s−χ)e,e), retaining both −(s−χ)∇⊥τ_E and the intrinsic angular derivative. Prove (68) with C¹ factors (or absolutely continuous functions and integrable derivatives), including the sign and endpoint Δe(0)=0. Identify F=aK⊥ and subsequently the scalar combined gradient under T11–T13 at Born order. Dividing displacement by s gives the source's efficiency. For distributed sources require absolute integrability on 0≤r≤s≤s_max before Fubini. Do not give every source the recombination distance.

## T15 — point-mass normalisation

Anchors: (52), (62), Appendix F, Figure 1. For real G,M and b>0 prove the absolutely convergent improper integral ∫ℝ GMb/(b²+z²)^(3/2) dz=2GM/b. The scalar, weak-field, straight-ray, c=1 point-mass specialisation has Φ_H=−Φ_A (vanishing anisotropic stress) and hence total magnitude 4GM/b. This is a special-case normalisation check, not the general optical theorem or a treatment of a ray through the mass.

## T16 — aligned coefficients and residual

Anchors: (78)–(85). Under A=A k̂, σ=σ PSTF(k̂⊗k̂), τₙ=τₙPSTF(k̂⊗ⁿ), |k̂|=1, derive Λ recursion (78), coefficient formulas (79)–(81), and the rank-preserving coefficient (85) from T03/T01. For natural ℓ≥4 set R_N and R_C to the exact expressions (83),(84), Pℓ=ℓ(ℓ+1)/((2ℓ−1)(2ℓ+3)). Prove R_N−R_C−Pℓ=−4(2ℓ²+2ℓ−3)/((2ℓ−3)(2ℓ−1)(2ℓ+3)(2ℓ+5)); prove ℓ² times this tends to −1/2. A statement about the stencils acting on fℓ additionally needs bounds on its finite differences; equality of coefficients' leading limits is not equality of the two operators.

**Progress at v1.3.53.** Equation (78) holds for every positive rank m and any two unit rest-space directions. Contracting the aligned PSTF tensor with the sky tensor gives Λ₀=1 and Λ₁=μ. The coefficient of Λₘ₋₁ is m²/(4m²−1), giving Λ₂=μ²−1/3 at m=1. [Lean proof](CMBLean/AlignedRecurrence.lean) The raised term follows by adjointness of projected insertion and contraction against the rank-(m+1) sky tensor. The lowered term combines m/(2m+1) from (27) and m/(2m−1) from (7). [Verification](evidence/aligned-recurrence/verification.json)

**Progress at v1.3.54.** At every target rank ℓ≥2, Eq. (79) gives the Newtonian-threading angular term per unit acceleration. The incoming ℓ+1 amplitude has coefficient (ℓ+1)²(ℓ+2)/[(2ℓ+1)(2ℓ+3)], and the ℓ−1 amplitude has coefficient −(ℓ−1). Both multiply the same normalized pairing with an arbitrary rank-ℓ PSTF test tensor. [Lean proof](CMBLean/AlignedNewtonian.lean) [Verification](evidence/aligned-newtonian/verification.json)

**Progress at v1.3.55.** For each target rank ℓ≥4, the aligned CDM shear couples the incoming ℓ+2, ℓ−2 and ℓ amplitudes to the same normalized rank-ℓ PSTF test. Per unit shear, their coefficients are (ℓ+1)²(ℓ+2)²(ℓ+3)/[(2ℓ+1)(2ℓ+3)²(2ℓ+5)], −(ℓ−2) and ℓ(ℓ+1)/[(2ℓ−1)(2ℓ+3)], respectively. The last coefficient tends to 1/4. [Lean proof](CMBLean/AlignedCDM.lean) The scalar identity (85) holds for ℓ≥2. Equations (81)–(84) remain open. [Verification](evidence/aligned-cdm/verification.json)

**Progress at v1.3.56.** Equation (81) holds for an arbitrary multipole sequence, with fℓ = βℓ τℓ and βℓ the squared norm of the angular PSTF tensor. In the Newtonian threading the projected terms involve fℓ₊₁ and fℓ₋₁ for ℓ≥2. In the CDM threading they involve fℓ₊₂ and fℓ₋₂ for ℓ≥4, with the central coefficient (85) multiplying fℓ. [Lean proof](CMBLean/AlignedBeta.lean) Both identities retain the target-rank pairing with an arbitrary PSTF test. [Verification](evidence/aligned-beta/verification.json)

**Progress at v1.3.57.** For a common target ℓ≥4, Eq. (82) splits each aligned stencil into a centred first difference, a central amplitude and a centred second difference. The coefficient of the second difference is (c₊−c₋)/2. The CDM term (85) remains a separate multiple of fℓ. For stencil widths two and four, respectively, width times the first-difference weight divided by ℓ tends to one in both threadings. [Lean proof](CMBLean/AlignedStencil.lean) Both identities allow arbitrary normalized sequence entries. The coefficient residuals (83)–(84) remain open. [Verification](evidence/aligned-stencil/verification.json)

**Certified at v1.3.58.** For common target ranks ℓ≥4, the shifted Newtonian residual in (83) tends to 1 and the shifted CDM residual in (84) tends to 3/4. The CDM preserving term (85) supplies the remaining 1/4. At finite rank the signed coefficient difference is

$$
R_N-R_C-P_\ell = \frac{-4(2\ell^2+2\ell-3)}{(2\ell-3)(2\ell-1)(2\ell+3)(2\ell+5)}.
$$

Multiplication by ℓ² gives the limit −1/2. [Lean proof](CMBLean/AlignedResidual.lean) The two residuals are derived from the coefficients of (81). The finite identities hold for real arguments ℓ≥4 and hence throughout the common natural-rank domain. The three limits are taken through natural ranks. A derivative approximation requires additional bounds on the sequence. [Verification](evidence/aligned-residual/verification.json)

## T17 — cubic cancellation and quartic scaling

Anchor: (88), §VII. For complex t₁,t₂,t₃ and real λ, prove the coefficient of λ³ in |λt₁+λ²t₂+λ³t₃|² is 2Re(t₁ conjugate(t₂)), and of λ⁴ is |t₂|²+2Re(t₁ conjugate(t₃)). For random source T and deflection α require joint measurability, integrability of each product, independence of α from (T,∇T), and Eα=0; conclude E[T α·∇T]=0. Alternatively centred joint Gaussianity gives vanishing third moments. Gaussianity without centring is insufficient. Quartic factorisation requires independence of the fields and derivatives, not merely zero cubic expectation. No claim that every physical source-deflection pair satisfies these premises.

## T18 — quartic kernel and remainder

Anchors: (90)–(91), (C1)–(C4). Separate three levels. (i) Exact polynomial kernel (ℓLμ−L²)²=ℓ²L²μ²−2ℓL³μ+L⁴. For ℓ>0 multiply this by C+C′[−Lμ+L²(1−μ²)/(2ℓ)]+C″L²μ²/2. Its coefficient of L⁴ is C+(5ℓC′/2)μ²+(ℓ²C″/2−ℓC′/2)μ⁴. Under the linear moment functional with M(1)=1, M(μ²)=1/2, M(μ⁴)=3/8, prove its mean is C+17ℓC′/16+3ℓ²C″/16. (ii) Prove these moments for normalised circle measure and vanishing odd moments. (iii) Derive (90) for independent homogeneous isotropic fields with the stated Fourier measure, integrable covariance/spectral moments, and justified interchanges/limits. An actual asymptotic theorem for (91) needs ℓ>0, smooth C, derivative bounds near ℓ, and lens-spectrum tail estimates as L/ℓ→0. Those constants/domains are not supplied by the manuscript; the initial target is the finite coefficient identity only. Power-law substitution yields (n−2)(3n−8)C/16.

**Partial evidence.** The two exported theorems in [Quartic.lean](CMBLean/Quartic.lean) establish the finite coefficient and the substitution of specified moments. The circle moments, the statistical derivation and the analytic remainder remain open.

## T19 — ensemble variance

Anchor: §VII, Power is conserved (unnumbered). On probability spaces (Ω_T,P_T),(Ω_B,P_B), let T:Ω_T×X→ℝ jointly measurable and B:Ω_B→X measurable. Assume ∫T(ω,x)dP_T=m₁ and ∫T(ω,x)²dP_T=m₂<∞ for every x, with measurability sufficient for Tonelli/Fubini. On the product law (independence), prove E[T(ω_T,B(ω_B))]=m₁, second moment=m₂, variance=m₂−m₁². No invertibility or area preservation of B is needed. Deriving ∫ΔCℓ d²ℓ=0 additionally requires an integrable spectral representation. This is not a statement about each realised sky's area integral or each multipole separately.

## T20 — conditional enhanced-term classification

Anchors: Tables II and IV; §V H, Appendix G. Define the finite observation-map arguments as transverse position (2), radial position (1), intrinsic emission direction (2), energy (1), observer transverse velocity (2), and observer longitudinal velocity (1). For a differentiable observation map and its first variations, expand the bilinear retained terms explicitly. Under an isotropic/homogeneous background, bounded radial derivative at fixed high angular rank, a stipulated low-rank emission pattern in the baryon frame, and collision sources excluded from this map and tracked separately, show that only transverse displacement and receiver angular aberration differentiate the high-rank sky. The count is over these nine components, not a proof of physical completeness for every radiation process. Tight coupling and radial-scale bounds must remain explicit hypotheses. Tensor shear can feed the general angular operator (T03), but the scalar conformal two-potential connection cannot certify its amplitude. Thus C8 is reuse of general results with a stated scalar/tensor boundary, not a twenty-second group.

## Historical situation at v1.3.24

For current proof status, see [the short handoff](V1.3-NEXT.md).

All 21 group contracts remain open. The 221 supporting exports include T02 extension independence for an orthogonal tangent vector and for the screen projection. Full angular reductions and integration remain open.

## Historical outlook at v1.3.24

Apply extension independence to the symmetric tensor diagonal to obtain the intrinsic angular derivative formula. Then derive the acceleration, general STF shear and rotation reductions and the normalization integrals. T00 remains a prerequisite for full physical hierarchy credit.
