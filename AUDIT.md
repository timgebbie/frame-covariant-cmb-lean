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
