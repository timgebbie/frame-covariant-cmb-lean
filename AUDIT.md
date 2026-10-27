# Six-part audit — v1.2.0


1. Statement fidelity: inspected printed types match all four source declarations. The coefficient pilot supports Table I/(16), homogeneous-polynomial Euler supports the algebra behind (25), and the quartic pilots support part of (C4). The numbered-equation map was inherited unchanged from the v1.1.6 manuscript audit. The pilot statements are limited supporting identities, not the complete numbered equations.
2. Explicit hypotheses: natural rank l >= 4; homogeneous polynomial of natural degree in three variables over the reals; real quartic data with l nonzero; real moments explicitly assumed m2=1/2 and m4=3/8. No statement or hypothesis was weakened during repair. Nonzero denominators are discharged in the proof where required.
3. Axioms and holes: all four actual reports contain precisely propext, Classical.choice, Quot.sound. No sorryAx or additional axioms. The source scan flags sorry, admit, added axiom and native_decide; none found. Build and audit process exit codes are all zero.
4. Definitional fidelity: kernel and taylor remain the original finite polynomials. Euler is a homogeneous coordinate-polynomial theorem, not yet a PSTF/sphere-derivative bridge. Moment substitution does not establish circle integration or analytic Taylor bounds. The coefficient theorem does not derive the hierarchy.
5. Eight-claim coverage: C1–C8 remain uncertified. These four theorems provide restricted algebraic support for C1 and C6; no complete claim or 21-group coverage is asserted. The original claim/group contracts remain in the preserved earlier bundle.
6. Scope limitations: the self-contained 1+3 frame-covariant formulation is retained. No gauge formalism substitutes for it. These proofs do not validate integral_solution.py. No manuscript was altered.


## Current situation

All four algebraic pilot theorems have actual build and transitive axiom evidence. Eight primary claims and the 21 full groups remain open.

## Future situation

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
