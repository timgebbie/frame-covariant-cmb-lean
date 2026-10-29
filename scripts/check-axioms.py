"""Require an axiom report for each exported pilot theorem; reject extra axioms."""
from pathlib import Path
import re,json
names=['screen_tangent', 'screen_of_tangent', 'screen_idempotent', 'screen_radial_zero', 'linear_screen_split', 'formal_direction_sub', 'formal_direction_radial', 'formal_direction_transverse', 'acceleration_sum', 'diagonal_hasFDerivAt', 'diagonal_fderiv', 'diagonal_deriv_apply', 'diagonal_deriv_radial', 'diagonal_fderiv_screen', 'angular_euler', 'pstf2_symmetric', 'pstf2_trace', 'pstf2_mem', 'pstf2_of_stf', 'pstf2_idempotent', 'pstf2_residual_orthogonal', 'pstf2_contraction', 'pstf2_orthogonal_equivariant', 'pstf2_raw_contraction', 'pstf2_raw_norm', 'pstf2_raw_norm_unit', 'tensorPair2_definite', 'pstf2_is_projection', 'pstf2_projection_unique', 'quadratic_polynomial_eval', 'quadratic_laplacian', 'quadratic_harmonic_iff_trace', 'quartic_coefficient', 'quartic_moment_substitution', 'symmetric_slot_equal', 'symmetric_diagonal_derivative', 'symmetric_diagonal_screen', 'tensor_polynomial_eval', 'tensor_polynomial_homogeneous', 'tensor_polynomial_basis_eval', 'tensor_polynomial_basis_compatible', 'diagonal_smul', 'matrix_tensor_apply', 'matrix_tensor_components', 'matrix_tensor_reconstruct', 'matrix_tensor_injective', 'matrix_tensor_diagonal', 'matrix_tensor_polynomial', 'matrix_tensor_symmetric', 'matrix_tensor_symmetric_iff', 'matrix_tensor_trace', 'matrix_tensor_pstf_diagonal', 'matrix_tensor_derivative', 'matrix_tensor_screen_derivative', 'bilinear_polarization', 'symmetric_bilinear_diagonal_injective', 'symmetric_bilinear_polynomial_injective', 'matrix_from_quadratic', 'quadratic_polynomial_injective', 'matrix_from_tensor_polynomial', 'reconstruct_from_tensor_polynomial', 'quadratic_requires_symmetry']
names += ['quadratic_polynomial_homogeneous', 'quadratic_hessian_reconstruction', 'quadratic_symmetrize', 'matrix_from_polynomial_symmetric', 'homogeneous_quadratic_reconstruction', 'homogeneous_quadratic_unique_matrix', 'homogeneous_quadratic_unique_tensor', 'homogeneous_quadratic_harmonic_iff_recovered_trace', 'homogeneous_harmonic_unique_stf']
names += ['rest_basis_inner', 'basis_change_left', 'basis_change_right', 'tensor_components_change_basis', 'tensor_components_reconstruct', 'tensor_trace_basis_independent', 'tensor_components_symmetric_iff', 'tensor_components_stf_iff', 'tensor_from_basis_components', 'tensor_pstf_components', 'tensor_pstf_basis_independent']
names += ['symmetric_curry_left', 'symmetric_diagonal_curry', 'rank_zero_diagonal', 'rank_one_diagonal', 'symmetric_tensor_diagonal_injective', 'symmetric_tensor_polynomial_injective']
names += ['tensor_symmetrize_apply', 'tensor_symmetrize_symmetric', 'tensor_symmetrize_diagonal', 'tensor_symmetrize_of_symmetric', 'tensor_symmetrize_idempotent', 'tensor_symmetrize_unique', 'tensor_symmetrize_eq_iff_diagonal', 'product_tensor_diagonal', 'symmetric_product_exists_unique']
names += ['slot_symmetric_smul', 'slot_symmetric_sum', 'diagonal_tensor_smul', 'diagonal_tensor_sum', 'tensor_symmetrize_smul', 'tensor_symmetrize_sum', 'symmetric_product_sum_symmetric', 'symmetric_product_sum_diagonal', 'symmetric_product_sum_exists_unique']
text=Path('evidence/types-and-axioms.log').read_text()
allowed={'propext','Classical.choice','Quot.sound'}
report={}
for short in names:
 name='CMBLean.'+short
 # Lean may wrap the dependency list over several lines.
 match=re.search(re.escape(name)+r"'?\s+depends on axioms:\s*\[([^\]]*)\]",text)
 empty=re.search(re.escape(name)+r"'?\s+does not depend on any axioms",text)
 if match:
  found={x.strip() for x in match.group(1).split(',') if x.strip()}
 elif empty:
  found=set()
 else:raise SystemExit('Missing axiom report: '+name)
 if found-allowed:raise SystemExit('Rejected axioms for '+name+': '+str(found-allowed))
 report[name]=sorted(found)
# Project-source scan is supplementary; actual transitive reports above are required.
for p in [Path('CMBLean.lean'),Path('Audit.lean'),*Path('CMBLean').glob('*.lean')]:
 if re.search(r'\b(sorry|admit|native_decide|axiom)\b',p.read_text()):
  raise SystemExit('Review prohibited token in '+str(p))
Path('evidence/axioms.json').write_text(json.dumps(report,indent=2)+'\n')
print('PASS: all exported theorem axiom reports present and within the foundational allowlist.')
print('This does not establish manuscript fidelity or complete claim coverage.')
