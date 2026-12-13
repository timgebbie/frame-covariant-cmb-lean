# Historical v1.3 handoff material

Archived on 13 December 2026 from [the complete former handoff](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/b6909be0a4cce96167825c8a14b958cf6b9a2fca/V1.3-NEXT.md). These are dated historical records, not current instructions. See [NEXT.md](../NEXT.md) for continuation.

## Historical design and progress through v1.3.25

The proposed steps and checkpoint statements below retain their original chronology and scope. Current work starts with the acceptance criteria above.

### Original v1.3 angular/PSTF design

This is a work specification, not a certificate or a completed v1.3 milestone. It refines T01–T05 of CONTRACTS.md against manuscript v1.1.6. The original design below is retained. Successive v1.3.p progress records distinguish the implemented forward tensor and rank-two PSTF slices from the remaining arbitrary-rank targets.

### Representation and order

Work at one event in a three-dimensional real inner-product rest space V. General symmetric multilinear forms supply tensors. Fin 3 coordinates are an implementation choice and must be accompanied by orthonormal-basis change/isometry equivariance before tensor credit. Do not define PSTF by the desired contraction equations.

1. Define the diagonal polynomial of a symmetric n-linear form. Prove homogeneity and injectivity by polarization, then surjectivity/reconstruction over the reals. Handle n=0 and n=1 explicitly.
2. Define trace by orthonormal-basis contraction for n>=2. Prove basis independence and the Laplacian formula ΔP_T=n(n−1)P_trace(T). Establish trace-free iff harmonic using injectivity. This is the T01 bridge, not an assumption named harmonicity.
3. Define the orthogonal projection onto symmetric trace-free tensors and O_n(e)=PSTF(e^⊗n). Prove contraction against trace-free tensors agrees with the raw monomial. Establish uniqueness/reconstruction before using trace-removal formulas. Equation (32) needs the additional premise that the single trace is trace-free.
4. Prove the full derivative formula DP_T(x)[v]=nT(v,x,...,x), then use the compiled Euler pilot to obtain the transverse split for unit e. Separate formal polynomial differentiation, analytic differentiation, and restriction to the sphere. Prove that tangent differentiation depends only on the sphere restriction before identifying (26).
5. Derive the acceleration, arbitrary STF shear and rotation reductions from these constructions. Do not restrict shear to a wavevector-aligned tensor. Derive all six table rows, including the top-rank shear sign, as corollaries. Until T00's energy integration is proved, explicitly describe any use of the redshift factor 4 as conditional physical input.
6. Prove β_n=n!/(2n−1)!! with β_0=1 and Δ_n=4πβ_n/(2n+1) from the chosen sphere measure and tensor normalization. No α_n convention is imported. Separate spatial harmonics from angular algebra.

### First implementation slice

Proposed declarations: rest-space screen projection and tangency, directional derivative linearity, homogeneous transverse derivative identity, and low-rank tensor-to-polynomial examples. These are infrastructure only. Test ranks 0,1,2 and a non-aligned rank-2 shear case; a deliberately reversed sign must fail or have a proved nonzero residual. Add every exported result to Audit.lean and the theorem map before building. Do not replace arbitrary-rank proof with finite sample checks.

### Milestone acceptance

T01–T05 must satisfy the recovered contracts, with no assumed PSTF contraction/table formulas on the proof path. Explicitly separate the angular algebra from the T00 geodesic/Liouville physical bridge. If any contraction remains a hypothesis, label the result conditional and keep the milestone open. Full C1 remains incomplete until its physical bridge is proved. C8 can later reuse general angular statements, but no scalar conformal tensor amplitude follows.

### v1.3.24 situation

At a unit vector e, two real-valued functions differentiable at e and equal on the unit sphere have equal Fréchet derivatives on each v orthogonal to e. A rational curve remains on the sphere and has initial velocity v. Applying the chain rule along this curve proves extension independence, including for the screen projection of any K. This supports the intrinsic interpretation of equation (26) in T02.

All 221 supporting exports passed [cloud run 42616478390](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/42616478390) at `cd2590305b516363a6310b1470c7d2288e6a01c0`. The previous 217 printed types agree after whitespace normalization. All 221 names match across printed types, equation map and transitive axiom reports. All five exit codes are zero; the only axioms reported are propext, Classical.choice and Quot.sound.

### v1.3.24 outlook

Apply extension independence to the symmetric tensor diagonal to obtain the intrinsic angular derivative formula. Then derive the acceleration, general STF shear and rotation reductions and the normalization integrals. T00 remains a prerequisite for full physical hierarchy credit.

### v1.3.1 progress

Analytic derivatives of arbitrary finite-rank continuous multilinear diagonal functions now compile. The derivative slot sum, radial rank factor and screen split are proved. The immediate next obligation is permutation symmetry reducing the slot sum to n times one contraction. Coordinate-polynomial equivalence, intrinsic sphere differentiation and PSTF/normalisation remain open.

### v1.3.2 progress

Permutation symmetry now reduces the analytic slot sum to n times any chosen slot contraction, and the corresponding screen formula compiles. Positive rank is explicit through j : Fin n. The next tensor bridge must construct the coordinate polynomial and prove its evaluation, homogeneity and coordinate compatibility before injectivity/reconstruction. The PSTF bridge must independently define trace and orthogonal projection, prove trace/harmonic correspondence and contraction, and only then establish normalization. These remain open; no target contraction identities are assumptions.

### v1.3.3 progress

The forward tensor-polynomial construction, evaluation, homogeneity, arbitrary finite basis compatibility and diagonal scalar homogeneity compile. The rank-two Euclidean projection is characterized by existence and uniqueness, preserves STF contractions and is equivariant under orthogonal matrices. Its raw unit-tensor squared norm is 2/3. Quadratic formal Laplacian equals twice the matrix trace, with formal harmonicity iff zero trace. These two representations still need an explicit connecting theorem. General polarization/injectivity, reconstruction, arbitrary-rank trace/PSTF and angular integration remain open. Do not infer them from this finite-rank case.

### v1.3.4 progress

The Euclidean matrix–multilinear model link is implemented and compiled. This closes the explicit representation gap recorded at v1.3.3 for rank two. The reconstruction theorems recover tensors from all matrix components; they do not yet recover symmetric tensors from their diagonal polynomial. That distinction remains a gate for the general T01 target.

### v1.3.5 progress

Rank-two reconstruction from diagonal polynomials is now proved on symmetric tensor images. This closes the rank-two injectivity gap identified at v1.3.4. Surjectivity for arbitrary homogeneous degree-two polynomials and the full arbitrary-rank equivalence remain open.

### v1.3.6 progress

Homogeneous quadratic surjectivity is compiled, completing the rank-two polynomial correspondence. The proof derives constant second derivatives and applies Euler's identity twice. The formal harmonic/STF matrix correspondence is now proved for all homogeneous quadratics. General rank and geometric/sphere identification remain open.

### v1.3.7 progress

The rank-two arbitrary-orthonormal-basis bridge is compiled. Actual tensor components transform as UᵀAU; trace is invariant; and performing the constructed PSTF projection in any orthonormal basis recovers the same tensor. This strengthens the earlier matrix-conjugation result into a tensor/basis theorem. It does not certify observer or threading transformations.

### v1.3.8 progress

General-rank uniqueness follows by analytic derivative induction, with proved symmetry after contraction. Polynomial surjectivity and explicit general polarization remain open.

### v1.3.9 progress

Constructed permutation symmetrisation preserves diagonals and uniquely represents each finite product of continuous linear forms. Full homogeneous-polynomial existence remains open.

### v1.3.10 progress

Finite product-sum existence and symmetrisation linearity are compiled. The general coordinate-polynomial coefficient bridge remains open.

### v1.3.11 progress

Finite homogeneous monomial support and exact coefficient/evaluation expansion compile. Slot enumeration and general tensor existence remain open.

### v1.3.12 progress

General homogeneous coordinate-polynomial symmetric tensor existence and uniqueness compile, for diagonal and standard-basis polynomial equality.

### v1.3.13 progress

Finite-basis transport and unique homogeneous polynomial representation compile on arbitrary real normed spaces supplied with a finite basis. Equality of symmetric tensors is equivalent to equality of polynomial evaluations across two bases. General metric trace, Laplacian, PSTF and sphere/physical bridges remain open.

### v1.3.14 progress

General-rank first-pair metric trace, orthonormal-basis independence, symmetry preservation and linearity compile. Arbitrary slot-pair identification and the general trace–Laplacian/PSTF bridges remain open.

### v1.3.15 progress

The analytic trace–Laplacian and trace-free/harmonic correspondence compile for rank at least two. Symmetric trace contraction is invariant under every slot permutation with remaining slots transported. Formal polynomial derivative identification, low-degree harmonic cases and arbitrary-rank PSTF remain open.

### v1.3.16 progress

Formal polynomial partial derivatives now agree with actual analytic derivatives and Laplacians. Formal harmonicity is equivalent to symmetric tensor trace-freeness for rank at least two. Degree-zero/one harmonicity is explicit. General PSTF and sphere/physical bridges remain open.

### v1.3.17 progress

All-rank coordinate STF projection is constructed independently from symmetry and pairwise trace constraints. Its orthogonality gives plain-product contraction preservation; low ranks are included. General tensor/basis transport and explicit raising coefficients remain open.

### v1.3.18 progress

Exact all-rank tensor reconstruction, component basis-change and symmetry equivalence are proved. The coordinate STF projection is transported to actual tensors, with symmetry, linearity, idempotence, low-rank identity and metric trace zero in every orthonormal basis. Independence of the projection from its construction basis remains open.

### v1.3.19 progress

The actual all-rank STF projection is basis-independent. Complete contraction and STF membership are basis-independent; intrinsic trace/fixed-point criteria and residual/contraction theorems are proved. Rank-two compatibility is next. Prove that the complete rank-two component pairing equals tensorPair2, relate the rank-zero output of tensorMetricTrace to tensorTrace2, then use pstf2_projection_unique to identify tensorPSTFIn with tensorPSTF2. This supplies an independent check against the earlier explicit 3-dimensional formula.

### v1.3.20 progress

The all-rank projector agrees with the earlier explicit rank-two construction. Coordinates, pairing, scalar trace and rank-zero metric trace are linked; the half-symmetrization and one-third trace-subtraction formula is proved without input symmetry or unit-length assumptions. Explicit general-rank coefficients are next.

### v1.3.21 progress

The polynomial raising coefficient 1/(2n+3), homogeneity, harmonicity, evaluation split and unique STF tensor representative are proved for degree n+1 harmonic input. Equality with the independent tensor projector and the contraction rank factor remain open; the unit-vector evaluation identity is not intrinsic sphere calculus.

### v1.3.22 progress

All 211 supporting theorems passed the pinned [cloud build and audit](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/41674624713) at `ddde6cdcb1a2744de9f9f49fd8939b00fb112560`. All 201 previous theorem types agree after whitespace normalization. The audited types, axiom reports and equation map cover the same 211 names. The transitive axiom reports contain only propext, Classical.choice and Quot.sound. All five recorded exit codes are zero.

In three orthonormal coordinates, for a homogeneous harmonic input polynomial of positive degree n+1, the harmonic-raising polynomial equals the polynomial of the independently defined STF projection of its symmetric linear-product representative. The existence theorem supplies that representative. Metric insertion is adjoint to first-pair trace, so a symmetrized metric correction pairs to zero with every symmetric trace-free tensor. Orthogonal projection uniqueness identifies the projected representative.

The eight primary claims and all 21 full certificate groups remain open. This result supports T01 and equation (24).

Derive the explicit vector-insertion contraction rank factor and handle the degree-zero raising boundary separately. Then prove intrinsic sphere differentiation and normalization integrals. The T00 transport and energy-integration obligation precedes full hierarchy/sign credit in T04/T05.

### v1.3.23 progress

In three-dimensional real rest space, a symmetric tensor T of rank l=n+1 has directional derivative l times its single-slot evaluation. For harmonic input and a symmetric representative A of the linear product, the independent STF projection satisfies
`diagonal(STF(A))(x) = inner(K,x) diagonal(T)(x) - [l/(2l+1)] inner(x,x) T(K,x,...,x)`.
The vectors K and x are arbitrary. For homogeneous degree-zero polynomial input the directional derivative vanishes and the linear product is homogeneous of degree one and harmonic.

Establish intrinsic differentiation on the unit sphere (T02): prove that the tangent derivative is independent of the ambient extension. Derive the angular reductions and normalization integrals. Keep the T00 physical energy-integration prerequisite for full hierarchy and sign credit.

### v1.3.24 progress

At a unit vector e, two real-valued functions differentiable at e and equal on the unit sphere have equal Fréchet derivatives on each v orthogonal to e. A rational curve remains on the sphere and has initial velocity v. Applying the chain rule along this curve proves extension independence, including for the screen projection of any K. This supports the intrinsic interpretation of equation (26) in T02.

### v1.3.25 progress

The independent STF raising formula now holds as a tensor equality. The screened angular derivative of a symmetric tensor diagonal agrees for any differentiable ambient extension of its sphere restriction. [Proof and hypotheses](../CMBLean/AngularTensor.lean).
