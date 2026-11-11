# Frame-covariant CMB Lean certification bundle

Version: v1.3.30 — Metric-raised rank-two shear action

Formal verification code and evidence for:

> Tim Gebbie, **Frame covariance of CMBR lensing in the exact 1+3 covariant radiation hierarchy.**
> [arXiv:astro-ph/9912072v4](https://arxiv.org/abs/astro-ph/9912072v4).
> Frozen manuscript baseline: `TG-FrameCovariantCMBR-v1.1.6-arxiv-overleaf.zip`.

[Resume work](V1.3-NEXT.md) · [Current situation](#current-situation) · [Future situation](#future-situation) ·
[Scientific boundary](#scientific-boundary) · [Reproduce](#reproduce) ·
[Contributors](#contributors) · [AI disclaimer](#ai-disclaimer)

Partial angular/tensor checkpoint. Lean 4.19.0, Lake 5.0.0-6caaee8, mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; all nine dependency revisions are fixed in lake-manifest.json.

The immutable manuscript is TG-FrameCovariantCMBR-v1.1.6-arxiv-overleaf.zip, SHA-256 bf58004fc640f9c55f4eb2853f2124f01f300d24fe6efaf15fcabf76b929635f. No manuscript changes. The self-contained 1+3 formulation is retained. These proofs do not validate integral_solution.py.

## Current situation

The transverse reduction in equation (29) is proved in spatial-operator form. For a unit direction, an STF coefficient of rank n≥2, and any continuous spatial linear map S, its contraction with S(e) splits into the projected rank-n mixed coefficient and the rank-(n−2) double contraction with factor (n−1)/(2n−1). At rank one only the mixed term remains, and that boundary holds for every evaluation vector.

The map S is now constructed by raising the first covariant slot of an arbitrary rank-two tensor with the rest-space metric. Its inner-product characterization, basis independence and diagonal contraction are proved, and equation (29) specializes to this action. General STF shear is included without an aligned-direction restriction. The separate mixed and double coefficient contraction identities remain open.

All 247 supporting exports passed [the pinned Lean run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/42983509493). All 242 earlier printed types agree after whitespace normalization. The theorem maps and transitive axiom reports match the printed declarations, and all five audit steps passed. The acceptance update reuses identical Lean sources, audit and dependency pins; [verification](evidence/shear-tensor/verification.json) records the tested checkout and source hashes.

All eight full claims and 21 certificate groups remain open.

### Eight primary claims

| Claim | Target | Groups | Current evidence |
|---|---|---|---|
| C1 | General angular operator and rank couplings | T00 T01 T02 T03 T04 T05 T16 | Coefficient/Euler pilots; symmetric derivative, forward polynomial, general-rank uniqueness, symmetrisation/general homogeneous polynomial representation, general-rank metric trace, formal/analytic Laplacian and harmonic correspondence, low-degree cases, basis-independent all-rank tensor STF projection, intrinsic fixed-point characterization and contraction, agreement with the explicit rank-two projector and metric formula, harmonic raising, metric insertion and agreement with the independent STF projection and explicit diagonal contraction rank factor; finite PSTF sky derivative and angular tensor norm βℓ, integrated full contraction and acceleration reduction (27); claim open |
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
| T01 | C1 | 23; 24; 7; 6; 32; III | General-rank uniqueness and finite product-sum representatives, plus rank-two polynomial/trace/PSTF bridges compiled; general homogeneous polynomial representation, basis-independent metric trace and formal/analytic trace–Laplacian and harmonic correspondence compiled, including low-degree cases; all-rank coordinate STF projection and plain-product contraction compiled; intrinsic all-rank STF projection and basis independence compiled; rank-two compatibility and explicit metric formula compiled; harmonic polynomial raising coefficient and unique STF representative compiled; identification with the independent tensor projection, diagonal contraction rank factor and degree-zero boundary compiled; tensor raising equality and unit-direction norm βℓ and its integrated full contraction compiled; componentwise angular orthogonality open |
| T02 | C1 | 25; 26 | Analytic symmetric derivative linked to rank-two matrix tensors; screened angular derivative proved for every differentiable extension of a symmetric tensor diagonal; finite PSTF angular-basis rewrite and scalar boundary compiled; infinite-series differentiation and the physical reductions remain open |
| T03 | C1 C8 | 27; 28; 29; 30 | Acceleration (27) compiled for positive rank and the scalar boundary. Transverse shear (29) compiled in spatial-operator form, including rank one; the rank-two tensor interface, longitudinal shear (28) and rotation (30) remain open. |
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
| `CMBLean.bilinear_polarization` | CMBLean.Polarization | (23) |
| `CMBLean.symmetric_bilinear_diagonal_injective` | CMBLean.Polarization | (23) |
| `CMBLean.symmetric_bilinear_polynomial_injective` | CMBLean.Polarization | (23) |
| `CMBLean.matrix_from_quadratic` | CMBLean.Polarization | (23) |
| `CMBLean.quadratic_polynomial_injective` | CMBLean.Polarization | (23) |
| `CMBLean.matrix_from_tensor_polynomial` | CMBLean.Polarization | (23) |
| `CMBLean.reconstruct_from_tensor_polynomial` | CMBLean.Polarization | (23) |
| `CMBLean.quadratic_requires_symmetry` | CMBLean.Polarization | (23) |
| `CMBLean.quadratic_polynomial_homogeneous` | CMBLean.QuadraticEquivalence | (23) |
| `CMBLean.quadratic_hessian_reconstruction` | CMBLean.QuadraticEquivalence | (23) |
| `CMBLean.quadratic_symmetrize` | CMBLean.QuadraticEquivalence | (23) |
| `CMBLean.matrix_from_polynomial_symmetric` | CMBLean.QuadraticEquivalence | (23) |
| `CMBLean.homogeneous_quadratic_reconstruction` | CMBLean.QuadraticEquivalence | (23) |
| `CMBLean.homogeneous_quadratic_unique_matrix` | CMBLean.QuadraticEquivalence | (23) |
| `CMBLean.homogeneous_quadratic_unique_tensor` | CMBLean.QuadraticEquivalence | (23) |
| `CMBLean.homogeneous_quadratic_harmonic_iff_recovered_trace` | CMBLean.QuadraticEquivalence | (32) |
| `CMBLean.homogeneous_harmonic_unique_stf` | CMBLean.QuadraticEquivalence | (32) |
| `CMBLean.rest_basis_inner` | CMBLean.OrthonormalBridge | (23) |
| `CMBLean.basis_change_left` | CMBLean.OrthonormalBridge | (23) |
| `CMBLean.basis_change_right` | CMBLean.OrthonormalBridge | (23) |
| `CMBLean.tensor_components_change_basis` | CMBLean.OrthonormalBridge | (23) |
| `CMBLean.tensor_components_reconstruct` | CMBLean.OrthonormalBridge | (23) |
| `CMBLean.tensor_trace_basis_independent` | CMBLean.OrthonormalBridge | (32) |
| `CMBLean.tensor_components_symmetric_iff` | CMBLean.OrthonormalBridge | (23) |
| `CMBLean.tensor_components_stf_iff` | CMBLean.OrthonormalBridge | (32) |
| `CMBLean.tensor_from_basis_components` | CMBLean.OrthonormalBridge | (23) |
| `CMBLean.tensor_pstf_components` | CMBLean.OrthonormalBridge | (32) |
| `CMBLean.tensor_pstf_basis_independent` | CMBLean.OrthonormalBridge | (32) |
| `CMBLean.symmetric_curry_left` | CMBLean.GeneralReconstruction | (23) |
| `CMBLean.symmetric_diagonal_curry` | CMBLean.GeneralReconstruction | (23) |
| `CMBLean.rank_zero_diagonal` | CMBLean.GeneralReconstruction | (23) |
| `CMBLean.rank_one_diagonal` | CMBLean.GeneralReconstruction | (23) |
| `CMBLean.symmetric_tensor_diagonal_injective` | CMBLean.GeneralReconstruction | (23) |
| `CMBLean.symmetric_tensor_polynomial_injective` | CMBLean.GeneralReconstruction | (23) |
| `CMBLean.tensor_symmetrize_apply` | CMBLean.Symmetrization | (23) |
| `CMBLean.tensor_symmetrize_symmetric` | CMBLean.Symmetrization | (23) |
| `CMBLean.tensor_symmetrize_diagonal` | CMBLean.Symmetrization | (23) |
| `CMBLean.tensor_symmetrize_of_symmetric` | CMBLean.Symmetrization | (23) |
| `CMBLean.tensor_symmetrize_idempotent` | CMBLean.Symmetrization | (23) |
| `CMBLean.tensor_symmetrize_unique` | CMBLean.Symmetrization | (23) |
| `CMBLean.tensor_symmetrize_eq_iff_diagonal` | CMBLean.Symmetrization | (23) |
| `CMBLean.product_tensor_diagonal` | CMBLean.Symmetrization | (23) |
| `CMBLean.symmetric_product_exists_unique` | CMBLean.Symmetrization | (23) |
| `CMBLean.slot_symmetric_smul` | CMBLean.FiniteProductSums | (23) |
| `CMBLean.slot_symmetric_sum` | CMBLean.FiniteProductSums | (23) |
| `CMBLean.diagonal_tensor_smul` | CMBLean.FiniteProductSums | (23) |
| `CMBLean.diagonal_tensor_sum` | CMBLean.FiniteProductSums | (23) |
| `CMBLean.tensor_symmetrize_smul` | CMBLean.FiniteProductSums | (23) |
| `CMBLean.tensor_symmetrize_sum` | CMBLean.FiniteProductSums | (23) |
| `CMBLean.symmetric_product_sum_symmetric` | CMBLean.FiniteProductSums | (23) |
| `CMBLean.symmetric_product_sum_diagonal` | CMBLean.FiniteProductSums | (23) |
| `CMBLean.symmetric_product_sum_exists_unique` | CMBLean.FiniteProductSums | (23) |
| `CMBLean.homogeneous_support_degree` | CMBLean.MonomialExpansion | (23) |
| `CMBLean.polynomial_coefficient_expansion` | CMBLean.MonomialExpansion | (23) |
| `CMBLean.polynomial_evaluation_expansion` | CMBLean.MonomialExpansion | (23) |
| `CMBLean.homogeneous_finite_monomial_expansion` | CMBLean.MonomialExpansion | (23) |
| `CMBLean.monomial_slot_card` | CMBLean.MonomialSlots | (23) |
| `CMBLean.monomial_slot_product` | CMBLean.MonomialSlots | (23) |
| `CMBLean.monomial_fin_factors` | CMBLean.MonomialSlots | (23) |
| `CMBLean.homogeneous_coordinate_products` | CMBLean.MonomialSlots | (23) |
| `CMBLean.homogeneous_unique_coordinate_tensor` | CMBLean.MonomialSlots | (23) |
| `CMBLean.homogeneous_unique_coordinate_polynomial_tensor` | CMBLean.MonomialSlots | (23) |
| `CMBLean.tensor_pullback_apply` | CMBLean.BasisTransport | (23) |
| `CMBLean.tensor_pullback_diagonal` | CMBLean.BasisTransport | (23) |
| `CMBLean.tensor_pullback_symmetric` | CMBLean.BasisTransport | (23) |
| `CMBLean.homogeneous_unique_basis_diagonal_tensor` | CMBLean.BasisTransport | (23) |
| `CMBLean.homogeneous_unique_basis_polynomial_tensor` | CMBLean.BasisTransport | (23) |
| `CMBLean.basis_polynomial_representatives_agree` | CMBLean.BasisTransport | (23) |
| `CMBLean.orthonormal_bilinear_contraction` | CMBLean.MetricTrace | (23) |
| `CMBLean.tensor_metric_trace_apply` | CMBLean.MetricTrace | (23) |
| `CMBLean.tensor_metric_trace_symmetric` | CMBLean.MetricTrace | (23) |
| `CMBLean.tensor_metric_trace_basis_independent` | CMBLean.MetricTrace | (23) |
| `CMBLean.tensor_metric_trace_diagonal` | CMBLean.MetricTrace | (23) |
| `CMBLean.tensor_metric_trace_add` | CMBLean.MetricTrace | (23) |
| `CMBLean.tensor_metric_trace_smul` | CMBLean.MetricTrace | (23) |
| `CMBLean.symmetric_tensor_dom_permute` | CMBLean.TraceLaplacian | (23) |
| `CMBLean.symmetric_diagonal_second_derivative` | CMBLean.TraceLaplacian | (23) |
| `CMBLean.tensor_metric_trace_dom_permute` | CMBLean.TraceLaplacian | (23) |
| `CMBLean.tensor_metric_trace_permuted_apply` | CMBLean.TraceLaplacian | (23) |
| `CMBLean.diagonal_laplacian_eq_trace` | CMBLean.TraceLaplacian | (23) |
| `CMBLean.diagonal_laplacian_basis_independent` | CMBLean.TraceLaplacian | (23) |
| `CMBLean.tensor_metric_trace_zero_iff_laplacian` | CMBLean.TraceLaplacian | (23) |
| `CMBLean.homogeneous_harmonic_unique_tracefree_tensor` | CMBLean.TraceLaplacian | (23) |
| `CMBLean.polynomial_linear_eval_hasFDerivAt` | CMBLean.PolynomialCalculus | (25) |
| `CMBLean.coordinate_laplacian_three` | CMBLean.PolynomialCalculus | (23) |
| `CMBLean.coordinate_laplacian_degree_zero` | CMBLean.PolynomialCalculus | (23) |
| `CMBLean.coordinate_laplacian_degree_one` | CMBLean.PolynomialCalculus | (23) |
| `CMBLean.tensor_polynomial_inner_eval` | CMBLean.PolynomialCalculus | (23) |
| `CMBLean.polynomial_basis_directional_derivative` | CMBLean.PolynomialCalculus | (25) |
| `CMBLean.polynomial_basis_laplacian` | CMBLean.PolynomialCalculus | (23) |
| `CMBLean.tensor_polynomial_coordinate_laplacian` | CMBLean.PolynomialCalculus | (23) |
| `CMBLean.tensor_formal_harmonic_iff_trace` | CMBLean.PolynomialCalculus | (23) |
| `CMBLean.homogeneous_formal_harmonic_unique_tensor` | CMBLean.PolynomialCalculus | (23) |
| `CMBLean.polynomial_basis_harmonic_low_degree` | CMBLean.PolynomialCalculus | (23) |
| `CMBLean.coordinate_pstf_stf` | CMBLean.CoordinatePSTF | (23) |
| `CMBLean.coordinate_pstf_add` | CMBLean.CoordinatePSTF | (23) |
| `CMBLean.coordinate_pstf_smul` | CMBLean.CoordinatePSTF | (23) |
| `CMBLean.coordinate_pstf_fixed_iff` | CMBLean.CoordinatePSTF | (23) |
| `CMBLean.coordinate_pstf_idempotent` | CMBLean.CoordinatePSTF | (23) |
| `CMBLean.coordinate_pstf_residual_orthogonal` | CMBLean.CoordinatePSTF | (23) |
| `CMBLean.coordinate_pstf_unique` | CMBLean.CoordinatePSTF | (23) |
| `CMBLean.coordinate_pstf_self_adjoint` | CMBLean.CoordinatePSTF | (23) |
| `CMBLean.coordinate_pstf_contraction` | CMBLean.CoordinatePSTF | (23) |
| `CMBLean.coordinate_pstf_plain_product` | CMBLean.CoordinatePSTF | (23) |
| `CMBLean.coordinate_pstf_low_rank` | CMBLean.CoordinatePSTF | (23) |
| `CMBLean.tensor_from_coordinates_apply` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_coordinate_expansion` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_coordinates_from_coordinates` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_from_coordinates_reconstruct` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_coordinates_injective` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_coordinates_change_basis` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_coordinates_symmetric_iff` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_pstf_in_components` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_pstf_in_symmetric` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_pstf_in_idempotent` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_pstf_in_add` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_pstf_in_smul` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_pstf_in_low_rank` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_pstf_in_trace_zero` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_pstf_in_trace_any_basis` | CMBLean.TensorCoordinates | (23) |
| `CMBLean.tensor_pairing_basis_independent` | CMBLean.IntrinsicPSTF | (23) |
| `CMBLean.tensor_pairing_eq_inner` | CMBLean.IntrinsicPSTF | (23) |
| `CMBLean.tensor_coordinates_tracefree_iff` | CMBLean.IntrinsicPSTF | (23) |
| `CMBLean.tensor_coordinates_stf_basis_iff` | CMBLean.IntrinsicPSTF | (23) |
| `CMBLean.tensor_pstf_in_basis_independent` | CMBLean.IntrinsicPSTF | (23) |
| `CMBLean.tensor_pstf_in_fixed_iff` | CMBLean.IntrinsicPSTF | (23) |
| `CMBLean.tensor_pstf_residual_orthogonal` | CMBLean.IntrinsicPSTF | (23) |
| `CMBLean.tensor_pstf_contraction` | CMBLean.IntrinsicPSTF | (23) |
| `CMBLean.tensor_rank_two_coordinates` | CMBLean.PSTFCompatibility | (23) |
| `CMBLean.tensor_rank_two_pairing` | CMBLean.PSTFCompatibility | (23) |
| `CMBLean.tensor_rank_two_metric_trace` | CMBLean.PSTFCompatibility | (23) |
| `CMBLean.tensor_rank_two_trace_zero_iff` | CMBLean.PSTFCompatibility | (23) |
| `CMBLean.tensor_rank_two_stf_iff` | CMBLean.PSTFCompatibility | (23) |
| `CMBLean.tensor_pstf_rank_two_agrees` | CMBLean.PSTFCompatibility | (23) |
| `CMBLean.tensor_pstf_rank_two_components` | CMBLean.PSTFCompatibility | (23) |
| `CMBLean.matrix_tensor_pstf_apply` | CMBLean.PSTFCompatibility | (23) |
| `CMBLean.tensor_pstf_rank_two_apply` | CMBLean.PSTFCompatibility | (23) |
| `CMBLean.polynomial_partials_commute` | CMBLean.HarmonicRaising | (24) |
| `CMBLean.constant_direction_homogeneous` | CMBLean.HarmonicRaising | (24) |
| `CMBLean.laplacian_constant_direction` | CMBLean.HarmonicRaising | (24) |
| `CMBLean.laplacian_linear_product` | CMBLean.HarmonicRaising | (24) |
| `CMBLean.laplacian_radius_product` | CMBLean.HarmonicRaising | (24) |
| `CMBLean.harmonic_raise_homogeneous` | CMBLean.HarmonicRaising | (24) |
| `CMBLean.harmonic_raise_harmonic` | CMBLean.HarmonicRaising | (24) |
| `CMBLean.harmonic_raise_eval_split` | CMBLean.HarmonicRaising | (24) |
| `CMBLean.harmonic_raise_unit_split` | CMBLean.HarmonicRaising | (24) |
| `CMBLean.harmonic_raise_unique_tensor` | CMBLean.HarmonicRaising | (24) |
| `CMBLean.harmonic_raise_projector_polynomial` | CMBLean.HarmonicProjection | (24) |
| `CMBLean.harmonic_raise_projector_exists` | CMBLean.HarmonicProjection | (24) |
| `CMBLean.tensor_metric_insert_components` | CMBLean.MetricInsertion | (24) |
| `CMBLean.tensor_metric_insert_pairing` | CMBLean.MetricInsertion | (24) |
| `CMBLean.tensor_metric_insert_tracefree_pairing` | CMBLean.MetricInsertion | (24) |
| `CMBLean.tensor_metric_insert_apply` | CMBLean.MetricInsertion | (24) |
| `CMBLean.tensor_symmetrize_pairing` | CMBLean.MetricInsertion | (24) |
| `CMBLean.tensor_symmetrized_metric_insert_tracefree_pairing` | CMBLean.MetricInsertion | (24) |
| `CMBLean.tensor_pstf_unique` | CMBLean.MetricInsertion | (24) |
| `CMBLean.tensor_pstf_eq_of_metric_correction` | CMBLean.MetricInsertion | (24) |
| `CMBLean.constant_direction_basis_derivative` | CMBLean.RaisingRankFactor | (24) |
| `CMBLean.tensor_constant_direction_rank_factor` | CMBLean.RaisingRankFactor | (24) |
| `CMBLean.constant_direction_degree_zero` | CMBLean.RaisingRankFactor | (24) |
| `CMBLean.linear_product_degree_zero_homogeneous` | CMBLean.RaisingRankFactor | (24) |
| `CMBLean.linear_product_degree_zero_harmonic` | CMBLean.RaisingRankFactor | (24) |
| `CMBLean.tensor_raise_projector_rank_factor` | CMBLean.RaisingRankFactor | (24) |
| `CMBLean.sphere_tangent_curve_unit` | CMBLean.SphereRestriction | (26) |
| `CMBLean.sphere_tangent_curve_velocity` | CMBLean.SphereRestriction | (26) |
| `CMBLean.sphere_restriction_tangent_derivative` | CMBLean.SphereRestriction | (26) |
| `CMBLean.sphere_restriction_screen_derivative` | CMBLean.SphereRestriction | (26) |
| `CMBLean.sphere_restriction_symmetric_diagonal` | CMBLean.AngularTensor | (26) |
| `CMBLean.harmonic_raise_projector_tensor` | CMBLean.AngularTensor | (24) |
| `CMBLean.angular_pstf_pairing` | CMBLean.FiniteAngularSky | (26) |
| `CMBLean.pstf_curry_left_fixed` | CMBLean.FiniteAngularSky | (26) |
| `CMBLean.pstf_sky_screen_derivative` | CMBLean.FiniteAngularSky | (26) |
| `CMBLean.scalar_sky_screen_derivative` | CMBLean.FiniteAngularSky | (26) |
| `CMBLean.finite_pstf_sky_screen_derivative` | CMBLean.FiniteAngularSky | (26) |
| `CMBLean.angular_norm_sq_diagonal` | CMBLean.AngularNorm | (6) |
| `CMBLean.angular_norm_sq_zero` | CMBLean.AngularNorm | (6) |
| `CMBLean.angular_norm_sq_one` | CMBLean.AngularNorm | (6) |
| `CMBLean.angular_norm_sq_succ` | CMBLean.AngularNorm | (6) |
| `CMBLean.angular_norm_sq_factorial` | CMBLean.AngularNorm | (6) |
| `CMBLean.sphere_area_orthogonal` | CMBLean.SphereArea | Table III C5.5 |
| `CMBLean.sphere_area_total` | CMBLean.SphereArea | Table III C5.5 |
| `CMBLean.sphere_area_integral_const` | CMBLean.SphereArea | Table III C5.5 |
| `CMBLean.sphere_area_integral_orthogonal` | CMBLean.SphereArea | Table III C5.5 |
| `CMBLean.sphere_integral_angular_norm` | CMBLean.SphereArea | Table III C5.5 |
| `CMBLean.acceleration_pstf_reduction` | CMBLean.AngularNorm | (27) |
| `CMBLean.acceleration_pstf_scalar` | CMBLean.AngularNorm | (27) |
| `CMBLean.shear_transverse_reduction` | CMBLean.ShearReduction | (29) |
| `CMBLean.shear_transverse_rank_one` | CMBLean.ShearReduction | (29) |

Exact hypotheses, definition restrictions and evidence paths: [theorem-map.csv](theorem-map.csv), [theorem-map.json](theorem-map.json). [CONTRACTS.md](CONTRACTS.md) describes the uncompleted full group targets. [AUDIT.md](AUDIT.md) records the six-part review. Current [printed types](evidence/shear-reduction/exported-types.json), [axioms](evidence/shear-reduction/axioms.json) and [build log](evidence/shear-reduction/build.log) are retained.

## Scientific boundary

A kernel-checked theorem certifies its formal statement under its recorded hypotheses. It does not by itself establish that the definitions represent the manuscript's intended physics. The theorem map and six-part audit record that separate fidelity obligation. No complete primary claim is certified at this checkpoint, and the numerical cosmology implementation is outside scope.

## Repository structure

| Path | Contents |
|---|---|
| `CMBLean/` | Pilot, screen, analytic derivative, general-rank tensor uniqueness, tensor-polynomial and rank-two PSTF proofs |
| `Audit.lean` | Printed types and transitive axioms for every exported theorem |
| `theorem-map.csv` / `.json` | Theorem-to-equation map, hypotheses and limitations |
| `CONTRACTS.md` | Specifications for the 21 full certificate groups |
| `AUDIT.md` | Six-part fidelity and scope review |
| `evidence/` | Retained build, type and axiom evidence |
| `scripts/ci-build.sh` | Pinned cloud build and axiom inspection |

## Reproduce

Use the pinned toolchain on Linux and run `bash scripts/ci-build.sh`. GitHub Actions runs the clean cloud build. The script rejects dependency-lock changes and unexpected axioms, and Audit.lean inspects every exported theorem. Source editing and recovery remain in the cloud; no Windows execution is needed.

## Future situation

See the [current proof handoff](V1.3-NEXT.md).

Six milestones remain, counting partial v1.3. The historical forecast from v1.3.8 is **150–300 active project hours**, with **220 hours as a working budget** and low confidence. It has not been freshly measured or reduced by checkpoint count. See [PROJECT-FORECAST.md](PROJECT-FORECAST.md) for the breakdown and re-estimation gates.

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

