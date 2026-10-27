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

## v1.3.2 symmetry extension — current six-part audit

1. Statement fidelity: the three new printed types match the permutation slot-equality theorem, analytic n-times-one-contraction derivative, and its screen split. They support (25)–(26) but do not certify their PSTF or full sky-expansion interpretation. The exact arXiv v4 URL is a bibliographic link; numbered-equation anchors remain those verified against the frozen v1.1.6 source.
2. Explicit hypotheses: real normed V; continuous n-linear real-valued T; ordinary invariance under every slot permutation. The slot-equality theorem takes i,j : Fin n; the derivative and screen results take j : Fin n, hence n is positive. The screen result adds a real inner product. Unit e is not needed for the algebraic equality, but remains necessary for physical projector interpretation. Rank-zero derivative identities remain separately available from v1.3.1.
3. Axioms and holes: all 20 exported declarations are included in Audit.lean, the theorem map and the checker. Full build and all 20 printed-type/transitive-axiom inspections passed in cloud run 40460901181. Every dependency list is exactly propext, Classical.choice, Quot.sound. The supplementary source scan found no sorry, admit, added axiom or native_decide.
4. Definitional fidelity: SlotSymmetric means invariance under all permutations, not equality of the desired contractions by definition. Equality follows using a transposition; the derivative follows from the previously proved analytic slot sum. No tensor/polynomial bijection, trace operator, PSTF projection or harmonic equivalence is imposed or inferred.
5. Eight-claim coverage: C1 gains supporting T02 evidence; C6 retains its finite algebraic pilots. C1–C8 and all 21 complete groups remain uncertified. The complete current tables appear in README.md; exact theorem-to-equation mappings and limitations appear in theorem-map.csv/json.
6. Scope limitations: pointwise ambient tensor derivatives only. The three-dimensional rest-space, coordinate equivariance, sphere restriction, trace/PSTF, finite and infinite sky sums, normalisation and physical/geodesic bridges remain distinct obligations. The self-contained 1+3 formulation is retained. No manuscript change or validation of integral_solution.py occurred.
