# Frame-covariant CMB Lean certification bundle

Version: v1.3.5 — Rank-two polarization and reconstruction (build pending)

Formal verification code and evidence for:

> Tim Gebbie, **Frame covariance of CMBR lensing in the exact 1+3 covariant radiation hierarchy.**
> [arXiv:astro-ph/9912072v4](https://arxiv.org/abs/astro-ph/9912072v4).
> Frozen manuscript baseline: `TG-FrameCovariantCMBR-v1.1.6-arxiv-overleaf.zip`.

[Current situation](#current-situation) · [Future situation](#future-situation) ·
[Scientific boundary](#scientific-boundary) · [Reproduce](#reproduce) ·
[Contributors](#contributors) · [AI disclaimer](#ai-disclaimer)

Partial angular/tensor checkpoint. Lean 4.19.0, Lake 5.0.0-6caaee8, mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; all nine dependency revisions are fixed in lake-manifest.json.

The immutable manuscript is TG-FrameCovariantCMBR-v1.1.6-arxiv-overleaf.zip, SHA-256 bf58004fc640f9c55f4eb2853f2124f01f300d24fe6efaf15fcabf76b929635f. No manuscript changes. The self-contained 1+3 formulation is retained. These proofs do not validate integral_solution.py.

## Current situation

v1.2 is complete. v1.3 remains open. All 54 exported theorems compile, including 12 new matrix–multilinear bridge statements. Full cloud run [40499004876](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/40499004876) passed at `e418e1be18f863bc9920bd1e0807a19908d4fe88`. Every printed type and transitive axiom report was inspected. Only `propext`, `Classical.choice` and `Quot.sound` occur; no `sorry`, `admit`, added `axiom` or `native_decide` occurs in project Lean source.

Real 3×3 matrices are now explicitly linked to continuous bilinear tensors on `EuclideanSpace ℝ (Fin 3)`. Both reconstruction directions are proved: taking components after constructing a tensor recovers the matrix, and reconstructing from the components of any continuous bilinear tensor recovers that tensor. Matrix symmetry is equivalent to ordinary slot symmetry. This is matrix/component reconstruction, not yet reconstruction of a symmetric tensor from its diagonal polynomial.

For these rank-two tensors, the general coordinate-polynomial construction is proved equal to the quadratic matrix polynomial. Diagonal contraction and standard-orthonormal-basis trace agree across the two representations. The STF contraction rule and analytic derivative/screen formulas are connected to the same Euclidean tensor model. Earlier rank-two projection, uniqueness, orthogonal-matrix equivariance, norm and trace/formal-Laplacian results remain verified.

The forward tensor-polynomial construction remains arbitrary rank; the reconstruction and PSTF model link here is rank two. General polarization/injectivity, homogeneous-polynomial reconstruction, arbitrary-rank trace/PSTF, intrinsic sphere differentiation and angular integration remain open. No complete primary claim or certificate group is certified.

### Eight primary claims

| Claim | Target | Groups | Current evidence |
|---|---|---|---|
| C1 | General angular operator and rank couplings | T00 T01 T02 T03 T04 T05 T16 | Coefficient/Euler pilots; symmetric derivative, forward polynomial, rank-two PSTF and matrix–tensor bridges; claim open |
| C2 | Threading change and fixed-endpoint sky | T06 T07 T08 T09 T10 T16 | Specified; proof open |
| C3 | Scalar acceleration plus spatial connection bending | T11 T12 T13 T15 | Specified; proof open |
| C4 | Source-distance efficiency | T14 T15 | Specified; proof open |
| C5 | Conditional exhaustion of angularly enhanced terms | T20 | Specified; proof open |
| C6 | Quartic power and squeezed cancellation | T17 T18 | Finite quartic algebra only; claim open |
| C7 | Independent homogeneous-remapping ensemble variance | T19 | Specified; proof open |
| C8 | General operator reuse for tensor shear; scalar connection excluded | T03 T10 T20 | Specified; proof open |

### Full certificate-group map

All 21 groups remain open. Equation and table numbers refer to the frozen v1.1.6 manuscript.

| Group | Claims | Equations / tables | Current status |
|---|---|---|---|
| T00 | C1 | 1; 17; 18; 20 | Contract specified; proof open |
| T01 | C1 | 23; 24; 7; 6; 32; III | Forward tensor-polynomial, rank-two PSTF and matrix–tensor equivalence compiled; arbitrary-rank equivalence open |
| T02 | C1 | 25; 26 | Analytic symmetric derivative linked to rank-two matrix tensors; general PSTF/sphere identification open |
| T03 | C1 C8 | 27; 28; 29; 30 | Contract specified; proof open |
| T04 | C1 | 16; I | One coefficient sum compiled; table derivation open |
| T05 | C1 | 16; 22 | Contract specified; proof open |
| T06 | C2 | VI B; D1; D2 | Contract specified; proof open |
| T07 | C2 | VI B; 14 | Contract specified; proof open |
| T08 | C2 | 9; 76; D3; D4; D5 | Contract specified; proof open |
| T09 | C2 | 53; 73; 74; 75 | Contract specified; proof open |
| T10 | C2 C8 | VI B | Contract specified; proof open |
| T11 | C3 | 57; 58; 59; 60; 61 | Contract specified; proof open |
| T12 | C3 | 70 | Contract specified; proof open |
| T13 | C3 | 63; 64; 65; 66; 67 | Contract specified; proof open |
| T14 | C4 | 54; 55; 56; 68; 69; 87 | Contract specified; proof open |
| T15 | C3 C4 | 52; 62; F | Contract specified; proof open |
| T16 | C1 C2 | 78; 79; 80; 81; 83; 84; 85 | Contract specified; proof open |
| T17 | C6 | 88; VII | Contract specified; proof open |
| T18 | C6 | 90; 91; C1; C2; C3; C4 | Finite quartic algebra compiled; circle/statistical/analytic bridges open |
| T19 | C7 | VII | Contract specified; proof open |
| T20 | C5 C8 | II; IV; E | Contract specified; proof open |

### Complete exported-theorem map

These are supporting statements, not certificates for the complete numbered equations.

| Theorem | Module | Equation support |
|---|---|---|
| `CMBLean.acceleration_sum` | CMBLean.Coefficient | (16) |
| `CMBLean.angular_euler` | CMBLean.Euler | (25) |
| `CMBLean.quartic_coefficient` | CMBLean.Quartic | (C4) |
| `CMBLean.quartic_moment_substitution` | CMBLean.Quartic | (C4) |
| `CMBLean.screen_tangent` | CMBLean.Angular | (19) |
| `CMBLean.screen_of_tangent` | CMBLean.Angular | (19) |
| `CMBLean.screen_idempotent` | CMBLean.Angular | (19) |
| `CMBLean.screen_radial_zero` | CMBLean.Angular | (19) |
| `CMBLean.linear_screen_split` | CMBLean.Angular | (26) |
| `CMBLean.formal_direction_sub` | CMBLean.Angular | (26) |
| `CMBLean.formal_direction_radial` | CMBLean.Angular | (25) |
| `CMBLean.formal_direction_transverse` | CMBLean.Angular | (26) |
| `CMBLean.diagonal_hasFDerivAt` | CMBLean.Diagonal | (25) |
| `CMBLean.diagonal_fderiv` | CMBLean.Diagonal | (25) |
| `CMBLean.diagonal_deriv_apply` | CMBLean.Diagonal | (25) |
| `CMBLean.diagonal_deriv_radial` | CMBLean.Diagonal | (25) |
| `CMBLean.diagonal_fderiv_screen` | CMBLean.Diagonal | (26) |
| `CMBLean.symmetric_slot_equal` | CMBLean.Symmetry | (25) |
| `CMBLean.symmetric_diagonal_derivative` | CMBLean.Symmetry | (25) |
| `CMBLean.symmetric_diagonal_screen` | CMBLean.Symmetry | (26) |
| `CMBLean.tensor_polynomial_eval` | CMBLean.TensorPolynomial | (23) |
| `CMBLean.tensor_polynomial_homogeneous` | CMBLean.TensorPolynomial | (23) |
| `CMBLean.tensor_polynomial_basis_eval` | CMBLean.TensorPolynomial | (23) |
| `CMBLean.tensor_polynomial_basis_compatible` | CMBLean.TensorPolynomial | (23) |
| `CMBLean.diagonal_smul` | CMBLean.TensorPolynomial | (25) |
| `CMBLean.pstf2_symmetric` | CMBLean.PSTF2 | (32) |
| `CMBLean.pstf2_trace` | CMBLean.PSTF2 | (32) |
| `CMBLean.pstf2_mem` | CMBLean.PSTF2 | (32) |
| `CMBLean.pstf2_of_stf` | CMBLean.PSTF2 | (32) |
| `CMBLean.pstf2_idempotent` | CMBLean.PSTF2 | (32) |
| `CMBLean.pstf2_residual_orthogonal` | CMBLean.PSTF2 | (32) |
| `CMBLean.pstf2_contraction` | CMBLean.PSTF2 | (23) |
| `CMBLean.pstf2_orthogonal_equivariant` | CMBLean.PSTF2 | (32) |
| `CMBLean.pstf2_raw_contraction` | CMBLean.PSTF2 | (23) |
| `CMBLean.pstf2_raw_norm` | CMBLean.PSTF2 | (6) |
| `CMBLean.pstf2_raw_norm_unit` | CMBLean.PSTF2 | (6) |
| `CMBLean.tensorPair2_definite` | CMBLean.PSTF2 | (32) |
| `CMBLean.pstf2_is_projection` | CMBLean.PSTF2 | (32) |
| `CMBLean.pstf2_projection_unique` | CMBLean.PSTF2 | (32) |
| `CMBLean.quadratic_polynomial_eval` | CMBLean.PSTF2 | (23) |
| `CMBLean.quadratic_laplacian` | CMBLean.PSTF2 | (32) |
| `CMBLean.quadratic_harmonic_iff_trace` | CMBLean.PSTF2 | (32) |
| `CMBLean.matrix_tensor_apply` | CMBLean.MatrixBridge | (23) |
| `CMBLean.matrix_tensor_components` | CMBLean.MatrixBridge | (23) |
| `CMBLean.matrix_tensor_reconstruct` | CMBLean.MatrixBridge | (23) |
| `CMBLean.matrix_tensor_injective` | CMBLean.MatrixBridge | (23) |
| `CMBLean.matrix_tensor_diagonal` | CMBLean.MatrixBridge | (23) |
| `CMBLean.matrix_tensor_polynomial` | CMBLean.MatrixBridge | (23) |
| `CMBLean.matrix_tensor_symmetric` | CMBLean.MatrixBridge | (23) |
| `CMBLean.matrix_tensor_symmetric_iff` | CMBLean.MatrixBridge | (23) |
| `CMBLean.matrix_tensor_trace` | CMBLean.MatrixBridge | (32) |
| `CMBLean.matrix_tensor_pstf_diagonal` | CMBLean.MatrixBridge | (23) |
| `CMBLean.matrix_tensor_derivative` | CMBLean.MatrixBridge | (25) |
| `CMBLean.matrix_tensor_screen_derivative` | CMBLean.MatrixBridge | (26) |

Exact hypotheses, definition restrictions and evidence paths: [theorem-map.csv](theorem-map.csv), [theorem-map.json](theorem-map.json). [CONTRACTS.md](CONTRACTS.md) describes the uncompleted full group targets. [AUDIT.md](AUDIT.md) records the six-part review. Current [printed types](evidence/matrix-bridge/exported-types.json), [axioms](evidence/matrix-bridge/axioms.json) and [build log](evidence/matrix-bridge/build.log) are retained.

## Scientific boundary

A kernel-checked theorem certifies its formal statement under its recorded hypotheses. It does not by itself establish that the definitions represent the manuscript's intended physics. The theorem map and six-part audit record that separate fidelity obligation. No complete primary claim is certified at this checkpoint, and the numerical cosmology implementation is outside scope.

## Repository structure

| Path | Contents |
|---|---|
| `CMBLean/` | Pilot, screen, analytic derivative, tensor-polynomial and rank-two PSTF proofs |
| `Audit.lean` | Printed types and transitive axioms for every exported theorem |
| `theorem-map.csv` / `.json` | Theorem-to-equation map, hypotheses and limitations |
| `CONTRACTS.md` | Specifications for the 21 full certificate groups |
| `AUDIT.md` | Six-part fidelity and scope review |
| `evidence/` | Retained build, type and axiom evidence |
| `scripts/ci-build.sh` | Pinned cloud build and axiom inspection |

## Reproduce

Use the pinned toolchain on Linux and run `bash scripts/ci-build.sh`. GitHub Actions runs the clean cloud build. The script rejects dependency-lock changes and unexpected axioms, and Audit.lean inspects every exported theorem. Source editing and recovery remain in the cloud; no Windows execution is needed.

## Future situation

Continue v1.3 with symmetric-tensor injectivity/polarization and homogeneous-polynomial reconstruction; basis-independent trace for general rank; and independently characterized PSTF projection at all ranks. Formalize how tensor components transform under an arbitrary orthonormal basis, beyond the proved matrix-conjugation statement. Establish intrinsic sphere differentiation, general normalization and angular integration, then derive the angular reductions. Keep physical/geodesic and infinite-series hypotheses explicit. Preserve exact releases and DR ZIPs at each increment; request the latest bundle if unavailable on a cold start.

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
