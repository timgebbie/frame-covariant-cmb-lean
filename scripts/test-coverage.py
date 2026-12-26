"""Step 4. Compare the complete inventories in both directions and test their limits."""
import argparse
import csv
import json
import re
from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from fractions import Fraction as Q
from math import comb, exp, factorial, hypot, log, log10, prod
from math import atanh, cos, expm1, fsum, log1p, pi, sin, sinh, sqrt
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "evidence/programme-ii"
BASE = ROOT / "evidence/sky-observation"
STATUS = {
    "Inherited": "within scope", "Remapped": "within scope",
    "Strengthened or revised": "conditional", "New": "open",
    "Relocated, removed or editorial": "context", "Unresolved": "open",
}
# (old observation, revised observation, class) -> number of evidence records.
# Zero as an edition key means that no counterpart survives in that edition.
OPENING = {
    (1, 1, "Inherited"): 7, (1, 7, "Unresolved"): 1, (2, 1, "Inherited"): 12,
    (3, 3, "Inherited"): 11, (3, 3, "Remapped"): 2, (3, 3, "New"): 1,
    (3, 3, "Strengthened or revised"): 1, (4, 2, "Remapped"): 11,
    (5, 4, "Strengthened or revised"): 7, (5, 6, "Remapped"): 6,
    (6, 5, "Inherited"): 5, (6, 148, "Inherited"): 4, (7, 8, "Unresolved"): 1,
    (8, 10, "Unresolved"): 2, (8, 10, "Relocated, removed or editorial"): 1,
    (9, 10, "Remapped"): 3, (9, 112, "Strengthened or revised"): 7,
    (10, 152, "Remapped"): 5, (10, 153, "Remapped"): 7,
    (10, 0, "Relocated, removed or editorial"): 1, (11, 9, "Remapped"): 8,
    (11, 0, "Relocated, removed or editorial"): 1,
    (11, 11, "Relocated, removed or editorial"): 1,
    (105, 11, "Remapped"): 2, (105, 11, "New"): 1,
    (111, 3, "Remapped"): 2, (108, 9, "Remapped"): 1,
}
SECTION_II = {
    (12, 12, "Inherited"): 5,
    (12, 0, "Relocated, removed or editorial"): 1,
    (12, 14, "Inherited"): 1,
    (13, 12, "Strengthened or revised"): 1,
    (13, 13, "Inherited"): 2,
    (13, 14, "Relocated, removed or editorial"): 1,
    (14, 15, "Inherited"): 5,
    (14, 15, "Strengthened or revised"): 1,
    (15, 16, "Unresolved"): 6,
    (16, 17, "Unresolved"): 10,
    (17, 18, "Inherited"): 10,
    (17, 18, "Unresolved"): 1,
    (17, 19, "Unresolved"): 1,
    (18, 158, "Relocated, removed or editorial"): 5,
    (19, 20, "Inherited"): 4,
    (20, 21, "Inherited"): 5,
    (21, 22, "Unresolved"): 8,
    (22, 23, "Inherited"): 9,
    (22, 124, "Remapped"): 5,
    (22, 202, "Remapped"): 9,
    (22, 201, "New"): 1,
    (23, 24, "Inherited"): 8,
    (23, 24, "Strengthened or revised"): 2,
    (23, 25, "Unresolved"): 1,
    (24, 26, "Unresolved"): 1,
    (24, 27, "Inherited"): 5,
    (24, 27, "Strengthened or revised"): 3,
    (24, 28, "Unresolved"): 1,
    (25, 29, "Unresolved"): 1,
    (25, 30, "Relocated, removed or editorial"): 1,
    (26, 31, "Inherited"): 17,
    (26, 181, "Unresolved"): 3,
}
SECTION_III = {
    (27, 32, "Inherited"): 3,
    (27, 32, "Unresolved"): 1,
    (27, 0, "Relocated, removed or editorial"): 1,
    (28, 33, "Inherited"): 4,
    (28, 33, "Unresolved"): 1,
    (29, 34, "Unresolved"): 1,
    (29, 35, "Inherited"): 3,
    (30, 36, "Unresolved"): 1,
    (31, 37, "Unresolved"): 2,
    (31, 38, "Unresolved"): 1,
    (32, 39, "Unresolved"): 2,
    (33, 41, "Unresolved"): 3,
    (34, 40, "Inherited"): 2,
    (34, 64, "Unresolved"): 1,
    (35, 43, "Inherited"): 4,
    (36, 44, "Inherited"): 3,
    (36, 63, "Remapped"): 1,
    (37, 45, "Inherited"): 5,
    (38, 46, "Inherited"): 3,
    (38, 42, "Remapped"): 2,
    (39, 47, "Inherited"): 3,
    (39, 48, "Unresolved"): 1,
    (40, 49, "Inherited"): 1,
    (40, 50, "Inherited"): 2,
    (41, 51, "Inherited"): 7,
    (42, 52, "Inherited"): 6,
    (43, 54, "Inherited"): 2,
    (44, 55, "Inherited"): 5,
    (45, 56, "Inherited"): 4,
    (46, 57, "Inherited"): 6,
    (47, 58, "Inherited"): 3,
    (48, 59, "Inherited"): 4,
    (49, 60, "Inherited"): 4,
    (50, 61, "Inherited"): 4,
    (51, 53, "Inherited"): 12,
    (52, 62, "Inherited"): 3,
    (53, 53, "Inherited"): 4,
    (53, 64, "Unresolved"): 1,
    (54, 62, "Inherited"): 3,
    (55, 53, "Inherited"): 3,
    (56, 48, "Inherited"): 3,
    (57, 62, "Inherited"): 6,
    (58, 65, "Inherited"): 2,
    (58, 65, "Unresolved"): 1,
    (59, 62, "Remapped"): 2,
    (59, 48, "Relocated, removed or editorial"): 1,
    (60, 66, "Inherited"): 3,
    (77, 67, "Remapped"): 6,
    (78, 67, "Remapped"): 6,
    (78, 67, "Unresolved"): 1,
    (79, 68, "Remapped"): 3,
    (79, 68, "Strengthened or revised"): 3,
    (79, 68, "Unresolved"): 3,
    (79, 69, "Unresolved"): 1,
    (33, 69, "Relocated, removed or editorial"): 1,
}
SECTION_IV = {
    (61, 70, "Inherited"): 2,
    (61, 70, "Strengthened or revised"): 1,
    (62, 71, "Inherited"): 2,
    (61, 71, "Relocated, removed or editorial"): 1,
    (62, 70, "Remapped"): 2,
    (62, 0, "Relocated, removed or editorial"): 1,
    (63, 73, "Inherited"): 1,
    (63, 73, "Unresolved"): 1,
    (64, 71, "Inherited"): 2,
    (64, 72, "Strengthened or revised"): 1,
    (64, 73, "Unresolved"): 1,
    (65, 74, "Strengthened or revised"): 1,
    (66, 75, "Strengthened or revised"): 1,
    (67, 76, "Inherited"): 5,
    (68, 77, "Strengthened or revised"): 2,
    (69, 214, "Relocated, removed or editorial"): 1,
    (69, 215, "Remapped"): 5,
    (70, 216, "Remapped"): 1,
    (70, 217, "Remapped"): 1,
    (70, 218, "Remapped"): 1,
    (70, 219, "Remapped"): 2,
    (70, 214, "Unresolved"): 1,
    (71, 220, "Remapped"): 6,
    (72, 221, "Remapped"): 4,
    (72, 221, "Unresolved"): 1,
    (73, 222, "Unresolved"): 1,
    (74, 223, "Unresolved"): 1,
    (74, 224, "Unresolved"): 1,
    (75, 224, "Unresolved"): 1,
    (76, 225, "Unresolved"): 1,
    (76, 226, "Unresolved"): 1,
    (123, 227, "Unresolved"): 1,
    (123, 228, "Remapped"): 2,
    (123, 229, "Strengthened or revised"): 1,
}
SECTION_V = {
    (80, 78, "Inherited"): 3,
    (80, 79, "Unresolved"): 3,
    (80, 80, "Remapped"): 1,
    (80, 80, "Unresolved"): 1,
    (81, 81, "Inherited"): 4,
    (81, 82, "Unresolved"): 1,
    (82, 83, "Inherited"): 5,
    (82, 83, "Strengthened or revised"): 1,
    (83, 84, "Inherited"): 7,
    (84, 119, "Remapped"): 5,
    (84, 121, "Remapped"): 2,
    (84, 126, "Remapped"): 10,
    (84, 114, "Unresolved"): 1,
    (85, 127, "Remapped"): 8,
    (85, 122, "Remapped"): 5,
    (85, 202, "Remapped"): 4,
    (85, 201, "Unresolved"): 1,
    (86, 85, "Inherited"): 7,
    (87, 86, "Inherited"): 1,
    (88, 87, "Inherited"): 5,
    (89, 88, "Inherited"): 7,
    (89, 89, "Remapped"): 1,
    (90, 90, "Remapped"): 3,
    (90, 90, "Unresolved"): 1,
    (91, 91, "Inherited"): 3,
    (92, 92, "Inherited"): 1,
    (92, 93, "Inherited"): 2,
    (93, 94, "Inherited"): 4,
    (93, 95, "Inherited"): 2,
    (93, 97, "Remapped"): 11,
    (93, 95, "Unresolved"): 1,
    (94, 96, "Inherited"): 9,
    (95, 98, "Unresolved"): 3,
    (96, 99, "Unresolved"): 4,
    (97, 100, "Unresolved"): 1,
    (97, 101, "Inherited"): 2,
    (98, 102, "Inherited"): 7,
    (98, 103, "Strengthened or revised"): 2,
    (99, 104, "Inherited"): 9,
    (100, 105, "Inherited"): 3,
    (100, 106, "Inherited"): 3,
    (101, 107, "Inherited"): 6,
    (101, 108, "Unresolved"): 1,
    (102, 109, "Inherited"): 5,
    (102, 110, "Inherited"): 7,
    (102, 111, "Inherited"): 3,
    (102, 111, "Unresolved"): 1,
    (103, 126, "Remapped"): 11,
    (103, 115, "Remapped"): 3,
    (103, 0, "Relocated, removed or editorial"): 1,
    (104, 112, "Remapped"): 6,
    (104, 112, "Strengthened or revised"): 1,
    (105, 89, "Remapped"): 1,
    (105, 112, "Remapped"): 3,
    (105, 198, "Unresolved"): 1,
}
SECTION_VI = {
    (106, 113, "Inherited"): 10,
    (106, 113, "Unresolved"): 2,
    (106, 138, "Relocated, removed or editorial"): 1,
    (107, 114, "New"): 1,
    (107, 115, "Unresolved"): 1,
    (107, 116, "Inherited"): 6,
    (107, 116, "Relocated, removed or editorial"): 1,
    (108, 117, "Inherited"): 8,
    (108, 118, "Inherited"): 2,
    (108, 118, "Unresolved"): 1,
    (108, 126, "Remapped"): 1,
    (109, 119, "Inherited"): 4,
    (109, 120, "Inherited"): 2,
    (110, 121, "Inherited"): 3,
    (110, 121, "Unresolved"): 1,
    (111, 122, "Inherited"): 4,
    (111, 123, "Strengthened or revised"): 1,
    (112, 124, "Inherited"): 6,
    (112, 120, "Remapped"): 2,
    (112, 201, "Unresolved"): 1,
    (113, 125, "Strengthened or revised"): 1,
    (113, 126, "Inherited"): 14,
    (113, 126, "Remapped"): 2,
    (114, 127, "Inherited"): 8,
    (114, 127, "Unresolved"): 1,
    (115, 128, "Inherited"): 4,
    (116, 129, "Inherited"): 3,
    (117, 130, "Inherited"): 3,
    (118, 131, "Inherited"): 4,
    (118, 131, "Unresolved"): 1,
    (119, 132, "Inherited"): 4,
    (120, 133, "Inherited"): 2,
    (120, 133, "Unresolved"): 1,
    (121, 134, "Inherited"): 2,
    (121, 135, "Inherited"): 1,
    (122, 136, "Inherited"): 2,
    (122, 137, "Remapped"): 2,
    (122, 138, "Strengthened or revised"): 1,
    (122, 215, "Relocated, removed or editorial"): 1,
}
SECTION_VII = {
    (124, 140, "Inherited"): 5,
    (124, 140, "Unresolved"): 1,
    (124, 193, "Relocated, removed or editorial"): 1,
    (125, 139, "Remapped"): 3,
    (125, 141, "Inherited"): 3,
    (125, 141, "Unresolved"): 1,
    (126, 139, "Inherited"): 3,
    (126, 142, "Strengthened or revised"): 2,
    (126, 142, "Unresolved"): 1,
    (127, 143, "Inherited"): 6,
    (128, 144, "Inherited"): 14,
    (128, 144, "Remapped"): 4,
    (128, 139, "Relocated, removed or editorial"): 1,
    (129, 145, "Inherited"): 9,
    (129, 145, "Unresolved"): 1,
    (129, 146, "Inherited"): 7,
    (129, 146, "Remapped"): 7,
    (129, 150, "Remapped"): 10,
    (129, 150, "Unresolved"): 1,
    (130, 147, "Inherited"): 3,
    (131, 148, "Inherited"): 6,
    (131, 148, "Remapped"): 2,
    (131, 148, "Strengthened or revised"): 6,
    (132, 149, "Inherited"): 4,
    (132, 149, "Unresolved"): 5,
    (132, 150, "Strengthened or revised"): 1,
    (133, 140, "Remapped"): 6,
    (133, 144, "Remapped"): 5,
    (133, 146, "Remapped"): 1,
    (133, 148, "Remapped"): 2,
    (133, 150, "Unresolved"): 1,
    (133, 0, "Relocated, removed or editorial"): 1,
}
SECTION_VIII = {
    (134, 154, "Strengthened or revised"): 1,
    (134, 155, "Strengthened or revised"): 1,
    (134, 152, "Relocated, removed or editorial"): 1,
    (135, 0, "Relocated, removed or editorial"): 1,
    (135, 151, "Inherited"): 7,
    (135, 151, "Remapped"): 12,
    (135, 151, "Strengthened or revised"): 3,
    (135, 152, "Remapped"): 4,
    (135, 152, "Strengthened or revised"): 1,
    (131, 153, "New"): 1,
    (136, 151, "Remapped"): 3,
    (136, 156, "Inherited"): 7,
    (136, 156, "Unresolved"): 2,
    (136, 151, "Unresolved"): 3,
    (136, 156, "Strengthened or revised"): 1,
    (137, 157, "Strengthened or revised"): 1,
    (137, 157, "Relocated, removed or editorial"): 1,
}
DISCUSSION_LINKS = {
    (135, 151, "Inherited"): {
        "photon_direction_rate",
        "brightness_liouville",
        "finite_pstf_sky_screen_derivative",
        "t03_angular_reductions",
        "moving_screen_rate_shift",
        "kinematic_screen_rate_shift",
        "fixed_label_variation",
    },
    (135, 151, "Remapped"): {
        "photon_boost_split",
        "photon_brightness_boost",
        "bolometric_temperature_boost",
        "fixed_endpoint_arrival",
        "fixed_endpoint_distribution",
        "transported_brightness_multipoles",
        "transported_temperature_multipoles",
        "transported_receiver_hierarchy",
        "threaded_momentum_eq",
        "photon_label_composition",
        "scalar_arrival_formula",
        "sky_frame_variation",
    },
    (135, 151, "Strengthened or revised"): {
        "finite_relabelling_test",
        "common_label_higher_test",
        "aligned_stencil_split",
    },
    (135, 152, "Remapped"): {
        "conformal_streaming_split",
        "conformal_transport_cancellation",
        "curvature_potential_on_domain",
        "born_screen_force",
    },
    (136, 151, "Remapped"): {
        "sky_enhanced_classification",
        "sky_screen_asymptotic",
        "sky_low_emission_bound",
    },
    (136, 156, "Inherited"): {
        "shear_tensor_transverse",
        "hierarchy_coefficient_table",
        "hierarchy_signed_limits",
        "shear_double_hierarchy_row",
        "shear_mixed_hierarchy_row",
        "sky_shear_operator",
        "sky_conformal_exclusion",
    },
    (136, 156, "Unresolved"): {
        "infinite_pstf_sky_screen_derivative",
        "aligned_stencil_width_limits",
    },
    (136, 151, "Unresolved"): {
        "fixed_endpoint_arrival",
        "transported_receiver_hierarchy",
        "sky_frame_variation",
    },
}
APPENDICES_AB = {
    (138, 159, "Inherited"): 2,
    (138, 159, "Remapped"): 4,
    (139, 159, "Inherited"): 4,
    (139, 159, "Remapped"): 2,
    (139, 159, "Strengthened or revised"): 5,
    (139, 159, "Relocated, removed or editorial"): 1,
    (140, 158, "Relocated, removed or editorial"): 1,
    (140, 160, "Inherited"): 2,
    (140, 160, "Relocated, removed or editorial"): 2,
    (141, 158, "Strengthened or revised"): 1,
    (141, 160, "Remapped"): 5,
    (141, 160, "Unresolved"): 1,
    (142, 161, "Inherited"): 22,
    (142, 161, "Remapped"): 6,
    (142, 161, "Strengthened or revised"): 1,
    (142, 162, "Remapped"): 2,
    (143, 161, "Inherited"): 12,
    (143, 160, "Remapped"): 1,
    (144, 162, "Inherited"): 10,
    (144, 162, "Remapped"): 15,
    (144, 162, "Strengthened or revised"): 2,
}
CONVENTION_LINKS = {
    (138, 159, "Inherited"): {
        "photon_direction_split",
        "photon_energy_rate",
    },
    (138, 159, "Remapped"): {
        "tensor_pairing_eq_inner",
        "tensor_pairing_basis_independent",
        "rest_basis_inner",
        "orthonormal_bilinear_contraction",
    },
    (139, 159, "Inherited"): {
        "photon_threading_contraction",
        "projected_threading_gradient",
        "photon_rotation_rate_sign",
        "rotation_orientation_sign",
    },
    (139, 159, "Remapped"): {
        "gauss_pstf_reduction",
        "gauss_shear_free",
    },
    (139, 159, "Strengthened or revised"): {
        "curvature_hessian_kernel",
        "curvature_potential_on_domain",
        "curvature_potential_flat_mode",
        "flat_profile_kernel",
        "scalar_born_displacement",
    },
    (140, 160, "Inherited"): {
        "flat_wave_hessian",
        "flat_mode_symbol_ne_zero",
    },
    (140, 160, "Relocated, removed or editorial"): {
        "aligned_newtonian_coefficient",
        "aligned_cdm_coefficient",
    },
    (141, 158, "Strengthened or revised"): {
        "aligned_lambda_recurrence",
    },
    (141, 160, "Remapped"): {
        "flat_wave_hessian",
        "angular_single_contraction",
        "angular_raising",
        "angular_pstf_pairing",
        "tensor_pstf_contraction",
    },
    (142, 161, "Inherited"): {
        "angular_norm_sq_factorial",
        "angular_norm_sq_ratio_prev",
        "angular_norm_sq_ratio_next",
        "sphere_angular_orthogonality",
        "tensor_pstf_trace",
        "tensor_pstf_full_contraction",
        "tensor_pstf_range_finrank",
        "angular_norm_sq_diagonal",
        "angular_norm_sq_zero",
        "angular_norm_sq_one",
        "angular_norm_sq_succ",
        "angular_norm_sq_pos",
        "sky_delta_zero",
        "sky_delta_succ",
        "sky_delta_pos",
        "sphere_area_total",
        "sphere_integral_angular_norm",
        "sphere_integral_angular_norm_trace",
        "sphere_stf_pairing_eq",
        "sphere_angular_orthogonality_eq",
        "sphere_angular_orthogonality_ne",
        "tensor_pstf_trace_components",
    },
    (142, 161, "Remapped"): {
        "angular_pstf_pairing",
        "tensor_pstf_contraction",
        "tensor_pstf_residual_orthogonal",
        "tensor_pairing_test_covectors",
        "tensor_pairing_curry_sum",
        "tensor_pstf_in_basis_independent",
    },
    (142, 161, "Strengthened or revised"): {
        "infinite_pstf_sky_screen_derivative",
    },
    (142, 162, "Remapped"): {
        "single_trace_detrace",
        "single_trace_detrace_of_double_trace_zero",
    },
    (143, 161, "Inherited"): {
        "angular_single_contraction",
        "angular_double_contraction",
        "angular_raising",
        "angular_raising_zero",
        "angular_raising_slot",
        "angular_raising_scalar",
        "angular_metric_term_slot",
        "angular_single_contraction_zero",
        "angular_double_contraction_zero",
        "pstf_curry_left_fixed",
        "projected_metric_slot_pairing",
        "acceleration_pstf_reduction",
    },
    (143, 160, "Remapped"): {
        "aligned_lambda_recurrence",
    },
    (144, 162, "Inherited"): {
        "trace_symmetrized_metric_insert_stf",
        "single_trace_detrace",
        "single_trace_detrace_low_rank",
        "single_trace_detrace_of_double_trace_zero",
        "symmetrized_metric_insert_polynomial",
        "tensor_polynomial_coordinate_laplacian",
        "tensor_formal_harmonic_iff_trace",
        "coordinate_laplacian_degree_zero",
        "coordinate_laplacian_degree_one",
        "laplacian_radius_product",
    },
    (144, 162, "Remapped"): {
        "tensor_metric_trace_symmetric",
        "tensor_metric_trace_apply",
        "tensor_metric_trace_add",
        "tensor_metric_trace_smul",
        "tensor_metric_trace_basis_independent",
        "tensor_metric_insert_apply",
        "tensor_metric_insert_components",
        "tensor_symmetrize_symmetric",
        "tensor_symmetrize_diagonal",
        "tensor_symmetrized_metric_insert_tracefree_pairing",
        "tensor_pstf_eq_of_metric_correction",
        "tensor_pstf_in_fixed_iff",
        "tensor_pstf_in_low_rank",
        "tensor_pstf_unique",
        "symmetric_tensor_diagonal_injective",
    },
    (144, 162, "Strengthened or revised"): {
        "shear_tensor_mixed_contraction",
        "shear_tensor_double_contraction",
    },
}
APPENDIX_C = {
    (145, 0, "Relocated, removed or editorial"): 1,
    (145, 163, "Inherited"): 9,
    (146, 164, "Inherited"): 5,
    (147, 165, "Inherited"): 6,
    (147, 165, "Unresolved"): 1,
    (148, 166, "Inherited"): 11,
    (148, 167, "Inherited"): 4,
    (148, 168, "Inherited"): 9,
    (148, 169, "New"): 1,
    (148, 170, "New"): 1,
    (148, 171, "New"): 1,
}
APPENDIX_C_LINKS = {
    (145, 163, "Inherited"): {
        "sky_lens_variable",
        "sky_lens_spectrum_ae",
        "sky_component_sum",
        "sky_correction_integrable",
        "sky_spectrum_iff",
        "sky_lens_polar",
        "sky_correction_polar",
        "sky_polar_integrable",
        "sky_representative_polar_ae"},
    (146, 164, "Inherited"): {
        "kernel_eval_square",
        "sky_lens_polar",
        "sky_polar_angle",
        "sky_circle_shift",
        "sky_kernel_bound"},
    (147, 165, "Inherited"): {
        "sky_along_derivatives",
        "sky_along_error",
        "sky_local_mean_error",
        "sky_kernel_bound",
        "sky_plane_error_bound",
        "sky_plane_squeezed_limit"},
    (148, 166, "Inherited"): {
        "circle_quadratic",
        "circle_cubic",
        "circle_quartic",
        "circle_retained",
        "circle_mean_const",
        "circle_moment_step",
        "circle_moment_odd",
        "circle_moment_two",
        "circle_moment_four",
        "sky_full_taylor_mean",
        "sky_polar_angle"},
    (148, 167, "Inherited"): {
        "sky_quadratic_integral",
        "sky_retained_cancellation",
        "sky_correction_polar",
        "sky_radial_variance"},
    (148, 168, "Inherited"): {
        "quartic_coefficient",
        "quartic_moment_substitution",
        "sky_radial_error_identity",
        "sky_local_mean_error",
        "sky_tail_mean_error",
        "sky_radial_error_bound",
        "sky_exact_mean_integrable",
        "sky_squeezed_limit",
        "sky_plane_squeezed_limit"},
}

APPENDIX_D_LINKS = {
    (149, 172, "Inherited"): {"boosted_photon_energy", "photon_boost_first_variation",
                              "boosted_observer_unit", "photon_boost_split", "photon_boost_energy_ray"},
    (150, 173, "Inherited"): {"photon_boost_first_variation", "photon_boost_split",
                              "photon_label_variation", "photon_screen_kernel"},
    (151, 174, "Inherited"): {"photon_direction_rate", "projected_threading_gradient",
                              "photon_deflection_radial", "moving_projector_derivative",
                              "screened_rate_first_variation"},
    (151, 175, "Remapped"): {"photon_screen_kernel", "projected_tilt_derivative"},
    (152, 176, "Inherited"): {"photon_direction_split", "ray_metric_pairing_derivative",
                              "photon_threading_contraction", "photon_energy_rate",
                              "flrw_direction_pairing", "screened_rate_first_variation"},
    (153, 177, "Inherited"): {"moving_screen_rate_shift", "kinematic_screen_rate_shift",
                              "photon_screen_rest_components", "screened_rate_first_variation",
                              "flrw_direction_pairing", "projected_tilt_derivative"},
}
APPENDIX_D = {key: len(names) for key, names in APPENDIX_D_LINKS.items()}
APPENDIX_D[149, 172, "Relocated, removed or editorial"] = 1
APPENDIX_D[152, 176, "Unresolved"] = 1

APPENDIX_E_LINKS = {
    (154, 179, "Inherited"): {
        "sky_shear_operator", "sky_frame_variation", "pstf_sky_screen_derivative",
        "t03_angular_reductions", "shear_tensor_transverse", "shear_longitudinal_reduction",
        "shear_longitudinal_scalar", "shear_longitudinal_dipole", "shear_transverse_rank_one",
        "shear_mixed_hierarchy_row", "brightness_shear_source_split", "moving_screen_rate_shift"},
    (154, 180, "Inherited"): {
        "shear_double_hierarchy_row", "shear_top_hierarchy_sign", "gauss_shear_free"},
    (155, 181, "Inherited"): {
        "flat_wave_hessian", "flat_mode_symbol_ne_zero", "flat_mode_hessian_injective",
        "flat_profile_kernel", "sky_conformal_exclusion"},
    (156, 182, "Inherited"): {
        "gauss_tensor_expansion", "gauss_pstf_reduction", "sky_conformal_exclusion"},
    (156, 182, "Remapped"): {
        "gauss_shear_free", "curvature_potential_flat_mode", "conformal_connection_direction"},
}
APPENDIX_E = {key: len(names) for key, names in APPENDIX_E_LINKS.items()}
for pair in ((154, 178), (154, 180), (155, 181), (156, 182)):
    APPENDIX_E[(*pair, "Unresolved")] = 1
APPENDIX_E[156, 183, "Relocated, removed or editorial"] = 1

APPENDIX_F_LINKS = {
    (157, 184, "Remapped"): {"curvature_potential_on_domain", "born_screen_force"},
    (157, 185, "Inherited"): {"point_mass_integrable", "point_mass_half",
                              "point_mass_signed_bending", "point_mass_magnitude"},
    (157, 186, "Remapped"): {"source_displacement", "scalar_born_displacement",
                             "source_angular_efficiency", "primary_emission_integral",
                             "ray_deflection_rate", "ray_deflection_zero",
                             "ray_emitter_term", "emission_direction_chain"},
    (157, 186, "Inherited"): {"conformal_screen_first_order", "aligned_newtonian_mode",
                              "aligned_newtonian_beta_coefficient", "aligned_stencil_split",
                              "aligned_newtonian_residual", "aligned_residual_limits"},
}
APPENDIX_F = {key: len(names) for key, names in APPENDIX_F_LINKS.items()}
APPENDIX_F[157, 184, "Relocated, removed or editorial"] = 1
APPENDIX_F[157, 184, "Strengthened or revised"] = 1
APPENDIX_F[157, 185, "Unresolved"] = 1

APPENDIX_G = {
    (158, 187, "Inherited"): ("Endpoint chart", {
        "sky_nine_slots", "fixed_endpoint_arrival",
        "fixed_endpoint_distribution", "sky_frame_variation"}),
    (158, 187, "Relocated, removed or editorial"): ("Endpoint chart", {"-"}),
    (158, 188, "Remapped"): ("Endpoint chart", {
        "sky_retained_map"}),
    (159, 188, "Remapped"): ("Source screens", {
        "source_displacement", "source_angular_efficiency",
        "distributed_source_swap", "lens_potential_weight",
        "lens_potential_direction", "sky_nine_slots",
        "sky_enhanced_classification"}),
    (160, 189, "Inherited"): ("Radial scaling", {
        "sky_enhanced_classification", "sky_nine_slots",
        "sky_screen_asymptotic"}),
    (160, 189, "Unresolved"): ("Radial scaling", {"-"}),
    (160, 188, "Relocated, removed or editorial"): ("Radial scaling", {"-"}),
    (161, 190, "Inherited"): ("Intrinsic slope", {
        "sky_low_emission_bound", "sky_enhanced_classification",
        "sky_screen_asymptotic"}),
    (161, 188, "Remapped"): ("Intrinsic slope", {
        "emission_direction_chain", "primary_emission_integral"}),
    (162, 188, "Inherited"): ("Endpoint chart", {
        "sky_nine_slots", "sky_enhanced_classification",
        "sky_screen_asymptotic"}),
    (162, 188, "Strengthened or revised"): ("Spectral response", {"-"}),
    (162, 190, "Remapped"): ("Receiver labels", {
        "photon_boost_first_variation", "photon_label_variation",
        "fixed_label_variation", "fixed_receiver_temperature"}),
    (163, 191, "Inherited"): ("Time and energy", {
        "sky_background_energy"}),
    (163, 191, "Strengthened or revised"): ("Time and energy", {
        "sky_retained_map"}),
    (164, 187, "Remapped"): ("Endpoint chart", {
        "sky_shear_operator", "sky_frame_variation",
        "photon_direction_rate", "photon_rotation_rate_sign",
        "t03_angular_reductions"}),
    (164, 192, "Inherited"): ("Order separation", {
        "sky_nine_slots", "sky_retained_map"}),
    (164, 192, "Unresolved"): ("Screen curl", {
        "born_screen_force", "sky_conformal_exclusion"}),
}

# Each entry specifies the test, supporting passages in each edition and the
# exact earlier witnesses to cite. Zero marks a genuinely new comparison.
APPENDIX_H = {
    (89, 193, "Remapped"): ("Born kernel",
        "89 124", "88 140 193",
        "scalar_born_displacement source_angular_efficiency"),
    (124, 193, "Remapped"): ("Born kernel",
        "89 124", "88 140 193",
        "lens_potential_direction lens_potential_weight"),
    (124, 193, "Strengthened or revised"): ("Observer subtraction",
        "89 124", "88 140 193 197",
        "lens_potential_direction"),
    (159, 194, "Remapped"): ("Source support",
        "89 105 159", "88 188 193 194",
        "source_angular_efficiency distributed_source_swap"),
    (89, 194, "Strengthened or revised"): ("Source support",
        "89 159", "88 193 194",
        "source_angular_efficiency"),
    (90, 195, "Unresolved"): ("Foreground ratio",
        "89 90", "90 194 195",
        "source_angular_efficiency"),
    (90, 196, "Unresolved"): ("Foreground moments",
        "89 90", "90 194 195 196",
        "-"),
    (0, 196, "New"): ("Foreground moments",
        "89 90", "90 194 195 196",
        "-"),
    (0, 197, "New"): ("Potential split",
        "89 90 105 124", "89 140 193 194 197",
        "-"),
    (90, 198, "Strengthened or revised"): ("Mode power",
        "90 105 124", "90 196 197 198",
        "-"),
    (101, 199, "Remapped"): ("Triangle exchange",
        "89 101 105", "107 194 199",
        "distributed_source_swap"),
    (105, 199, "New"): ("Distributed remapping",
        "89 101 105 159", "11 89 194 199 200",
        "distributed_source_swap"),
    (105, 200, "Strengthened or revised"): ("Common support",
        "89 105 159", "11 112 188 199 200",
        "source_angular_efficiency"),
}

APPENDIX_I = {
    (103, 201, "Remapped"): ("Shell coordinates",
        "22 103 112 149", "124 126 172 201",
        "observer_read_write through_observers_momentum threaded_momentum_eq"),
    (149, 201, "Strengthened or revised"): ("Shell coordinates",
        "22 103 149 150", "124 172 173 201",
        "photon_boost_split photon_boost_energy_ray"),
    (113, 202, "Remapped"): ("Incoming data",
        "22 85 103 113", "126 201 202",
        "fixed_endpoint_distribution fixed_receiver_brightness fixed_receiver_multipoles transported_brightness_multipoles"),
    (103, 202, "Strengthened or revised"): ("Incoming data",
        "22 85 103 113", "126 201 202",
        "scalar_trace_derivative scalar_arrival_formula fixed_endpoint_arrival"),
    (149, 203, "Remapped"): ("Positive energy",
        "35 149", "43 172 201 203",
        "boosted_observer_unit boosted_photon_energy photon_boost_energy_ray"),
    (0, 203, "New"): ("Positive energy",
        "22 35 112 149", "43 124 172 201 203",
        "-"),
    (35, 204, "Remapped"): ("Logarithmic rate",
        "35 152", "43 176 204",
        "photon_energy_rate photon_threading_contraction"),
    (152, 204, "Strengthened or revised"): ("Logarithmic rate",
        "35 149 152", "43 172 176 203 204",
        "photon_energy_rate ray_metric_pairing_derivative"),
    (112, 205, "Remapped"): ("Moment scaling",
        "37 112 149", "45 124 172 205",
        "bolometric_moment_boost photon_brightness_boost"),
    (37, 205, "Remapped"): ("Moment scaling",
        "35 37 112", "43 45 124 205",
        "bolometric_energy_Ioi brightness_liouville"),
    (0, 205, "New"): ("Brightness transport",
        "22 35 37 112", "43 45 124 201 203 204 205",
        "-"),
    (109, 206, "Remapped"): ("Inverse label",
        "109 111 149 150", "119 122 172 173 206",
        "photon_boost_first_variation fixed_label_variation"),
    (0, 206, "New"): ("Commutator",
        "85 109 112", "119 124 205 206",
        "-"),
    (149, 207, "Remapped"): ("Ray tangent",
        "35 149", "43 172 201 203 207",
        "photon_boost_split boosted_photon_energy"),
    (36, 207, "Strengthened or revised"): ("Ray tangent",
        "36 85 151", "44 63 127 174 207",
        "photon_direction_rate projected_threading_gradient"),
    (151, 208, "Remapped"): ("Projector term",
        "85 150 151 152", "127 173 174 175 176 208",
        "moving_projector_derivative projected_tilt_derivative screened_rate_first_variation"),
    (153, 208, "Strengthened or revised"): ("Projector term",
        "85 151 152 153", "127 174 176 177 207 208",
        "projected_tilt_derivative flrw_direction_pairing"),
    (0, 209, "New"): ("Lift split",
        "85 150 151 153", "127 173 177 207 208 209",
        "-"),
    (153, 210, "Remapped"): ("Rate difference",
        "22 85 153", "23 127 177 209 210",
        "moving_screen_rate_shift kinematic_screen_rate_shift photon_screen_rest_components"),
    (85, 210, "Strengthened or revised"): ("Lift compensation",
        "22 36 85 153", "23 44 127 177 207 209 210",
        "moving_screen_rate_shift kinematic_screen_rate_shift"),
    (152, 211, "Strengthened or revised"): ("Redshift shift",
        "35 149 152 153", "43 172 176 177 204 211",
        "photon_energy_rate flrw_direction_pairing"),
    (111, 212, "Remapped"): ("Angular neighbours",
        "43 109 111", "3 54 119 122 212",
        "finite_relabelling_test acceleration_raised_mode_test acceleration_contracted_mode_test"),
    (110, 212, "Remapped"): ("Dipole input",
        "109 110 111", "119 121 122 212",
        "common_label_dipole_test common_label_higher_test"),
    (111, 212, "Strengthened or revised"): ("Dipole input",
        "109 110 111", "119 121 122 123 212",
        "finite_relabelling_dipole"),
    (43, 213, "Strengthened or revised"): ("Bolometric weights",
        "37 43 111 112", "45 54 122 124 212 213",
        "acceleration_pstf_reduction"),
    (0, 213, "New"): ("Rank cutoff",
        "38 42 111 112", "46 52 122 124 205 212 213",
        "-"),
}

CHECKS = {"Ray derivative", "Finite tilt", "Scalar transport", "Bolometric projection", "Supplement", "Quartic", "Taylor", "Slope", "Translation", "Caustics", "Correlations",
          "Figure 3", "Rank three", "Stencil", "Signed residual", "Endpoint", "Ensemble", "Profile", "Ratio", "Linearisation", "Angular weights", "Receiver", "Tilt", "Transport", "Distance",
          "Moments", "Squeezed", "Sampling", "Gauge", "Redshift", "Provenance", "Radial"}
CHECKS.update(["Metric", "Photon", "Projection", "Kinematics", "Ordering", "Helmholtz", "Mode signs", "Scale",
               "Phase", "Norm", "Tilt law", "Moving screen", "Boost", "Receiver", "Transport", "Scalar choice",
               "Kernel", "Weyl", "Shear", "Curvature", "Averaging", "Tensor"])


CHECKS.update({"Scope", "Mean", "Streaming", "Collision", "Top shear", "Spectral", "Energy", "Direction",
               "Screen", "Limits", "Trace", "Acceleration", "Rotation", "Table I", "Quadrupole", "Bending",
               "Curl"})
CHECKS.update({"Monopole", "Thomson", "Density", "Alignment", "Factorisation", "Flux", "Growth",
               "Weak coupling"})


CHECKS.update({"Volume", "Substitution", "Radius", "Subtraction", "Band powers", "Feature width", "Finite cutoff"})


CHECKS.update({"Magnetic constraint", "Normal shear", "Spatial divergence", "Tensor Gauss", "Tensor connection"})


CHECKS.update({"Potential gradient", "Signed primitive", "Finite segment", "Aligned pair"})


CHECKS.update(test for test, _ in APPENDIX_G.values())


CHECKS.update(spec[0] for spec in (APPENDIX_H | APPENDIX_I).values())


def require(ok, message):
    if not ok:
        raise ValueError(message)


def rows(name):
    with (DATA / name).open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))


def local(v, i):
    return f"V{v}-{i:03d}" if i else "-"


def check(records):
    old, new = [{r["key"] for r in rows(v + "-claims.csv")} for v in ("v1.1.6", "v1.2.5")]
    links = {(r["key"], r["declaration"]): r for r in rows("v1.1.6-links.csv")}
    expected = set(links)
    types = json.loads((BASE / "exported-types.json").read_bytes())
    axioms = json.loads((BASE / "axioms.json").read_bytes())
    deps = {r["declaration"]: r for r in rows("v1.1.6-dependencies.csv")}
    targets = {(local(4, i), local(5, j), k): n for (i, j, k), n in (OPENING | SECTION_II | SECTION_III | SECTION_IV | SECTION_V | SECTION_VI | SECTION_VII | SECTION_VIII | APPENDICES_AB | APPENDIX_C | APPENDIX_D | APPENDIX_E | APPENDIX_F).items()}
    targets.update({(local(4, i), local(5, j), k): len(names)
                    for (i, j, k), (_, names) in APPENDIX_G.items()})
    cross_refs = {(local(4, i), local(5, j), k): spec for (i, j, k), spec in (APPENDIX_H | APPENDIX_I).items()}
    targets.update({key: len(spec[3].split()) for key, spec in cross_refs.items()})
    # Read earlier records in either order. The original link must still pass all
    # the checks below, independently of any subsequent cross-reference.
    originals = {(r["v4"], r["declaration"]): r for r in records
                 if r["declaration"] != "-" and not r["role"].startswith("reference/")}
    groups, refs, seen, tests = Counter(), set(), set(), set()
    for r in records:
        require(None not in r and all(x and x.strip() for x in r.values()), "Empty coverage field")
        a, b, k, name = (r[key] for key in ("v4", "v5", "classification", "declaration"))
        spec = cross_refs.get((a, b, k))
        require((a in old or (spec and a == "-" and k == "New")) and (b in new or (b == "-" and k == "Relocated, removed or editorial")),
                f"Unknown source pair {a}, {b}")
        for v, keys in (("v4", old), ("v5", new)):
            require(set(r[v + "_derivation"].split()) <= keys, f"Unknown supporting passage {a}, {b}")
        require(k in STATUS and r["status"] == STATUS[k], f"Unsupported transfer at {a}, {b}")
        require((a, b, k, name) not in seen, f"Duplicate relation at {a}, {b}")
        seen.add((a, b, k, name))
        groups[a, b, k] += 1
        tests.add(r["independent_check"])
        for field in ("gap", "next_test"):
            if r["status"] in ("open", "conditional"):
                require(len(r[field]) > 20, f"Missing {field} at {a}, {b}")
            else:
                require(r[field] == "-", f"Unclassified gap at {a}, {b}")
        require(len(r["comparison"]) > 30, f"Missing comparison at {a}, {b}")
        if spec:
            test, earlier, revised, names = spec
            require(r["independent_check"] == test and name.split(".")[-1] in names.split(),
                    f"Cross-reference comparison at {a}, {b}")
            for v, passage in ((4, earlier), (5, revised)):
                require(r[f"v{v}_derivation"].split() == [local(v, int(x)) for x in passage.split()],
                        f"Cross-reference source chain at {a}, {b}")
            if name != "-":
                prior = originals.get((a, name))
                require(prior and prior["v5"] in r["v5_derivation"].split()
                        and r["role"] == "reference/"+prior["role"]
                        and all(r[f] == prior[f] for f in ("module", "claim", "group", "type_scope",
                                                           "statement", "axioms", "dependencies")),
                        f"Invalid reference to {a}, {name}")
                continue
        if "V4-158" <= a <= "V4-164":
            key = (int(a[-3:]), int(b[-3:]) if b != "-" else 0, k)
            test, names = APPENDIX_G.get(key, (None, set()))
            require(name.split(".")[-1] in names and r["independent_check"] == test
                    and a in r["v4_derivation"].split() and b in r["v5_derivation"].split(),
                    f"Misassigned App. G comparison at {a}, {b}")
        if name == "-":
            require(r["status"] != "within scope" and
                    all(r[x] == "-" for x in ("claim", "group", "role", "module", "type_scope",
                                               "statement", "axioms", "dependencies")), "Invented evidence")
            continue
        pair = (a, name)
        require(pair in links and pair not in refs, f"Unexpected witness {pair}")
        refs.add(pair)
        require(all(r[f] == links[pair][f] for f in ("module", "claim", "group", "role")),
                f"Change of role at {pair}")
        require(types[name].startswith("theorem " + name) and
                set(axioms[name]) == {"propext", "Classical.choice", "Quot.sound"} and
                deps[name]["module"] == r["module"] and len(r["type_scope"]) > 30, f"Evidence mismatch {name}")
        require((r["statement"], r["axioms"], r["dependencies"]) ==
                ("exported-types.json", "axioms.json", "v1.1.6-dependencies.csv"), f"Wrong source for {name}")
        if a == "V4-157":
            target = (157, int(b[-3:]) if b != "-" else 0, k)
            require(name.split(".")[-1] in APPENDIX_F_LINKS.get(target, set()),
                    f"Misassigned App. F evidence {name}")
        if "V4-154" <= a <= "V4-156":
            target = (int(a[-3:]), int(b[-3:]) if b != "-" else 0, k)
            require(name.split(".")[-1] in APPENDIX_E_LINKS.get(target, set()),
                    f"Misassigned App. E evidence {name}")
        if "V4-149" <= a <= "V4-153":
            target = (int(a[-3:]), int(b[-3:]) if b != "-" else 0, k)
            require(name.split(".")[-1] in APPENDIX_D_LINKS.get(target, set()),
                    f"Misassigned App. D evidence {name}")
        if "V4-145" <= a <= "V4-148":
            target = (int(a[-3:]), int(b[-3:]) if b != "-" else 0, k)
            require(name.split(".")[-1] in APPENDIX_C_LINKS.get(target, set()),
                    f"Misassigned App. C evidence {name}")
        if "V4-138" <= a <= "V4-144":
            target = (int(a[-3:]), int(b[-3:]), k)
            require(name.split(".")[-1] in CONVENTION_LINKS.get(target, set()),
                    f"Misassigned convention evidence {name}")
        if "V4-134" <= a <= "V4-137":
            target = (int(a[-3:]), int(b[-3:]) if b != "-" else 0, k)
            require(name.split(".")[-1] in DISCUSSION_LINKS.get(target, set()),
                    f"Misassigned discussion evidence {name}")
        if "V4-124" <= a <= "V4-133":
            short = name.split(".")[-1]
            if a == "V4-125":
                require(b == local(5, 139 if short.startswith("remap_power_") else 141), "Polynomial order")
            if a == "V4-126":
                require(b == local(5, 142 if short.endswith("_factor") else 139), "Correlated moments")
            if a == "V4-128":
                unique = short in {"sky_spectrum_iff", "sky_lens_spectrum_ae", "sky_lens_variable",
                                   "sky_synthesis_unique"}
                require((k == "Remapped") == unique, "Spectral representative")
            if a == "V4-129":
                polar = "polar" in short or short in {"sky_circle_shift", "sky_exact_mean_integrable"}
                limit = "error" in short or "limit" in short or short.endswith("_bound") or short == "sky_mean_abs_le"
                require((b == "V5-150") == limit and (b == "V5-146" and k == "Remapped") == polar,
                        "Local expansion, polar form or limit")
            if a == "V4-131":
                category = ("Remapped" if "integrated_change" in short else "Inherited"
                            if short.startswith(("sky_sample_", "sky_variance_")) else "Strengthened or revised")
                require(k == category, "Sampling vs spectral integrability")
            if a == "V4-132":
                require((k == "Unresolved") == (r["group"] == "T10") and
                        (b == "V5-150") == (short == "remap_local_coefficients"), "Forward ray vs Jacobian")
        if "V4-106" <= a <= "V4-122":
            short = name.split(".")[-1]
            # Keep the low-rank ingredients, transport and asymptotic results distinct.
            if a == "V4-106":
                require((k == "Unresolved") == short.startswith("shear_"), "Fig. 3 dipole inputs")
            if a == "V4-108":
                j = (9 if short == "shear_mixed_mode_test" else 126 if short == "fixed_endpoint_arrival"
                     else 118 if short.startswith("aligned_") else 117)
                require(b == local(5, j), "Shear, limits or arrival")
            if a == "V4-111":
                opening = short in {"finite_relabelling_test", "fixed_label_variation"}
                require(b == local(5, 3 if opening else 122), "Relabelling inputs")
            if a == "V4-113":
                status = ("conditional" if short == "finite_relabelling_test" else "within scope")
                require(r["status"] == status and (k == "Remapped") == short.startswith("sky_"),
                        "Statistical, emission or transport scope")
            if a == "V4-121":
                require(b == local(5, 135 if short == "aligned_cdm_residual" else 134), "Residual branch")
            if a == "V4-122":
                require(b == local(5, 136 if "preserving" in short else 137), "Diagonal or signed residual")
        if a == "V4-070":
            target = {"aligned_newtonian_mode": 216, "angular_single_contraction": 217,
                      "aligned_cdm_mode": 218, "angular_double_contraction": 219,
                      "angular_contraction_coefficient_limits": 219}
            require(b == local(5, target.get(name.split(".")[-1], 0)), "Mixed aligned branches")
        if a == "V4-058":
            require(b == "V5-065" and k == "Inherited" and
                    name in {"CMBLean.shear_mixed_hierarchy_row", "CMBLean.shear_mixed_mode_test"} and
                    "(m + 2)" in types[name], "Wrong quadrupole witness")
        if a == "V4-005":
            squeezed = name.split(".")[-1] in {"sky_retained_cancellation", "sky_plane_squeezed_limit",
                        "circle_quartic", "sky_local_mean_error", "sky_tail_mean_error", "sky_plane_error_bound"}
            require(b == ("V5-006" if squeezed else "V5-004"), "Mixed spectral orders")
        if a == "V4-006":
            integrated = name.endswith(("integrated_change", "integral_zero", "zero_lag", "integrable"))
            require(b == ("V5-148" if integrated else "V5-005"), "Mixed sampling and spectra")
    require(groups == targets and tests == CHECKS, "Missing or misclassified comparison")
    require(refs == expected and len({n for _, n in refs}) == 357, "Incomplete witnesses")
    require({a for a, _, _ in groups if a != "-"} == old, "Missing v1.1.6 observation")
    require({b for _, b, _ in groups if b != "-"} == new, "Missing v1.2.5 observation")
    require(old == {local(4, i) for i in range(1, 165)} and
            new == {local(5, i) for i in range(1, 230)}, "Incomplete edition register")
    require(len(originals) == len(refs) == 1127, "Original declaration count")
    require(sum(r["role"].startswith("reference/") for r in records) == 60, "Cross-reference count")
    return len(groups), len(refs)


def controls():
    # Same observer velocity at the origin, different trace-free spatial derivatives.
    for shear in range(1, 13):
        v = lambda x, y: (shear*x, -shear*y)
        require(v(0, 0) == (0, 0) and v(1, 0)[0] - v(0, 1)[1] == 2*shear, "Rest vs shear")
        # Transverse scale n² and radial scale n. Their ratio tends to zero while n grows.
        require(Q(shear, shear**2) == Q(1, shear), "Radial scaling")
    # D^4 on brightness leaves D^3 after normalisation.
    # A ray with generator X=d/dt, E_N=1, E_C=D and Z_C=−D'/D² tests a non-solution.
    for d in (Q(1, 3), Q(2, 3), Q(3, 2), Q(4)):
        for rate in (-2, 1, 3):
            x, dx = Q(5), Q(7)
            transport = (4*d**3*rate*x + d**4*dx)/d
            shift = -4*rate*d**2*x
            require(transport + shift == d**3*dx != d**4*dx, "Normalised Doppler weight")
            require(transport != d**3*dx, "Missing redshift control")
    # Two linear sky profiles, two source distances, a single positive lens kick.
    count = 0
    for s in range(2, 8):
        for t in range(s+1, 10):
            for r in range(1, t):
                near = max(Q(0), 1-Q(r, s))
                far = 1-Q(r, t)
                each = near + 2*far
                common = 3*far
                excess = Q(r, s)-Q(r, t) if r < s else far
                require(common-each == excess > 0, "Source-dependent remapping")
                require(far + 2*far == common, "Coincident planes")
                count += 1
    # Independent, uncentred displacement and uncorrelated, dependent displacement.
    xs = [-1, 0, 1]
    avg = lambda f: sum(f(x) for x in xs)/3
    a = lambda x: x*x-Q(2, 3)
    require(avg(a) == avg(lambda x: a(x)*x) == 0 and avg(lambda x: a(x)*x*x) == Q(2, 9),
            "Zero covariance alone")
    require(avg(lambda x: Q(x*x)) == Q(2, 3), "Unit displacement with nonzero mean")
    # At a fixed rank, varying the quadratic term leaves the first variation alone.
    for n in range(4, 36):
        h = Q(1, n)
        source = lambda t: 3*t + n*t*t
        require((source(h)-source(-h))/(2*h) == 3 and source(h)+source(-h) == 2*n*h*h,
                "First and second orders")
        # Gauge example: t(x+tu)^2 has a common linear coefficient x².
        x, u = 2, n
        pull = lambda t: t*(x+t*u)**2
        require((pull(h)+pull(-h))/(2*h*h) == 2*x*u and
                (pull(h)-pull(-h))/(2*h)-h*h*u*u == x*x, "Gauge order")
        # A receiver at rest can see a different dipole after a physical boost.
        # For a collinear boost along the photon, D=(1-v)/sqrt(1-v²) on the outgoing ray.
        v = Q(n*n-1, n*n+1)
        require((1-v)**2/(1-v*v) == Q(1, n*n) != 1, "Changed receiver")
    return count


def anchors():
    pairs = rows("equations.csv")[:11]
    require(len(pairs) == 11, "Missing Sec. II equation")
    for v, edition, keys in [(4, "v1.1.6", [13, 15, 16, 16, 17, 19, 20, 21, 22, 23, 24]),
                             (5, "v1.2.5", [13, 16, 17, 17, 18, 20, 21, 22, 23, 24, 26])]:
        claims = {r["key"]: r for r in rows(edition + "-claims.csv")}
        for i, (pair, key) in enumerate(zip(pairs, keys), 1):
            claim = claims[local(v, key)]
            require(pair[f"v{v} equation"] == str(i) and str(i) in claim["equations"].split() and
                    pair["v4 labels"] == pair["v5 labels"] in claim["labels"].split(),
                    f"Incorrect equation anchor {v}, {i}")


    # Eq. (16) has three entries in the first reading. Eqs. (34) and (35) lack labels.
    displays = rows("equations.csv")[11:35]
    require(len(displays) == 24, "Incomplete Sec. III equation map")
    for v, edition, first, last, tables in [(4, "v1.1.6", 27, 60, (51, 77)),
                                            (5, "v1.2.5", 32, 69, (53, 67))]:
        claims = {r["key"]: r for r in rows(edition + "-claims.csv")}
        for i, pair in enumerate(displays, 12):
            hits = [claims[local(v, j)] for j in range(first, last+1)
                    if str(i) in claims[local(v, j)]["equations"].split()]
            label = pair["v4 labels"]
            require(len(hits) == (3 if (v, i) == (4, 16) else 1) and
                    pair[f"v{v} equation"] == str(i) and label == pair["v5 labels"] and
                    (bool(label) == (i < 34)) and
                    all(label in hit["labels"].split() if label else not hit["labels"] for hit in hits),
                    f"Incorrect hierarchy anchor {v}, {i}")
        for j, label in zip(tables, ("tab:coefficients", "tab:physics")):
            require(label in claims[local(v, j)]["labels"].split(), f"Table anchor {v}, {j}")


def projection():
    # A Minkowski tetrad (u,X) with rapidity varying at rate r along X.
    # At the event, ∇_X X = r u even though X is spatial everywhere.
    dot = lambda a, b: -a[0]*b[0] + a[1]*b[1]
    for n in range(1, 9):
        c, s = Q(n*n+1, 2*n), Q(n*n-1, 2*n)
        u, x = (c, s), (s, c)
        require(dot(u, x) == 0 and dot(x, x) == 1 and dot(u, u) == -1, "Rest pair")
        for rate in (-3, 1, 4):
            dx = (rate*c, rate*s)
            require(dot(u, dx) == -rate and
                    all(dx[j] + u[j]*dot(u, dx) == 0 for j in (0, 1)), "Free index projection")


def zonal(n):
    # Harmonic projection of z^n in three dimensions. The basis term j is
    # z^(n-2j) |x|^(2j). Cancel each coefficient of the auxiliary Laplacian.
    a = [Q(1)]
    for j in range(1, n//2+1):
        p = n-2*j+2
        a.append(-a[-1]*Q(p*(p-1), 2*j*(2*n-2*j+1)))
    return a


def divergence():
    # For the flat plane wave cos θ along z, form each PSTF product
    # independently. The derivative in the auxiliary z direction divided
    # by rank inserts one wave direction. The spatial derivative acts on θ.
    count = 0
    for ell in range(33):
        n = ell+1
        high = zonal(n)
        low = zonal(ell)
        weight = Q(n, 2*ell+1)
        contracted = []
        for j in range(len(low)):
            term = (n-2*j)*high[j]
            if j+1 < len(high):
                term += 2*(j+1)*high[j+1]
            contracted.append(term/n)
        require(contracted == [weight*a for a in low], "Trace removal or contraction")
        for k in (Q(1, 3), Q(5, 2)):
            for c, s in [(Q(3, 5), Q(4, 5)), (Q(-5, 13), Q(12, 13))]:
                # The pair is (cos θ, sin θ). Each step takes -d/dθ.
                value, derivative = c, -s
                for _ in range(ell):
                    value, derivative = -derivative, value
                next_value, next_derivative = -derivative, value
                phase = (c, s, -c, -s)
                require(k*derivative == -k*phase[n % 4] == -k*next_value, "Gradient sign")
                require([k*next_derivative*a for a in contracted] ==
                        [k*weight*phase[ell % 4]*a for a in low], "Divergence sign")
                count += 1
    return count


@lru_cache(None)
def moment(indices):
    # Uniform mean of a Cartesian monomial on S², by pairing one slot at a time.
    if not indices:
        return Q(1)
    return sum((moment(indices[1:j] + indices[j+1:]) for j in range(1, len(indices))
                if indices[j] == indices[0]), Q(0)) / (len(indices)+1)


def quadrupole():
    # Two diagonal and three off-diagonal generators span the symmetric trace-free matrices.
    basis = [{(i, i): 1, (2, 2): -1} for i in (0, 1)]
    basis += [{(i, j): 1, (j, i): 1} for i, j in ((0, 1), (0, 2), (1, 2))]
    count = nonzero = 0
    for shear, sky, test in product(basis, repeat=3):
        # Project 4 σ(e,e)T(e,e) and −2 [σe−e σ(e,e)]·Te directly.
        triple = direct = Q(0)
        pairing = 0
        for (a, x), (b, y), (c, z) in product(shear.items(), sky.items(), test.items()):
            triple += x*y*z*moment(a+b+c)
            if a[0] == b[0]:
                direct += x*y*z*moment((a[1], b[1])+c)
                if (a[1], b[1]) == c:
                    pairing += x*y*z
        # The test is symmetric and trace-free, so contraction removes the other parts.
        red = Q(15, 2)*4*triple
        angular = Q(15, 2)*2*(triple-direct)
        require((red, angular, red+angular) == tuple(Q(p*pairing, 7) for p in (16, -6, 10)),
                "Mixed quadrupole projection")
        count += 1
        nonzero += pairing != 0
    require(0 < nonzero < count, "Missing zero or nonzero quadrupole control")
    return count, nonzero


def spectral():
    # Maartens, Gebbie and Ellis, astro-ph/9808163v2, Eq. (70).
    # Integrate −r E^(1−p) (E^p F)' with weight E³ on [0,1].
    # Each profile lists powers and coefficients of F. The last has boundary 1.
    profiles = [{j: 1, j+1: -2, j+2: 1} for j in (0, 1, 3)] + [{0: 1}]
    count = 0
    for l in range(4, 37):
        c = Q(l+1, 2*l+3)
        d = c*Q(l+2, 2*l+5)
        rows70 = [(1, 1-l, l+3), (c, l+2, -(l-2)*c),
                  (1, 2-l, l+2), (d, l+3, -(l-1)*d), (Q(2*l, 2*l+3), Q(3, 2), Q(5*l, 2*l+3))]
        for r, p, target in rows70:
            for f in profiles:
                brightness = sum(Q(a, j+4) for j, a in f.items())
                value = -r*sum((j+p)*Q(a, j+4) for j, a in f.items())
                boundary = sum(f.values())
                require(value == target*brightness - r*boundary, "Spectral derivative or endpoint")
                require((value == target*brightness) == (boundary == 0), "Lost boundary control")
                count += 1
    return count


def weak_anchors():
    pairs = {r["v4 equation"]: r for r in rows("equations.csv")}
    claims = [{r["key"]: r for r in rows(v + "-claims.csv")} for v in ("v1.1.6", "v1.2.5")]
    keys = [(63, 73), (64, 73), (65, 74), (67, 76), (68, 77),
            (69, 215), (70, 216), (70, 217), (70, 218), (70, 219), (71, 220),
            (72, 221), (73, 222), (74, 224), (75, 224), (76, 225), (123, 228)]
    additions = {38: "eq:linear-thomson", 40: "eq:thomson-high", 86: "eq:weak-weights"}
    for i, (a, b) in enumerate(keys):
        n = 36+i if i < 16 else 86
        new = str(n) if n <= 40 else f"J{i-4}"
        pair = pairs[str(n)]
        require(pair["v5 equation"] == new and pair["v5 labels"] == additions.get(n, pair["v4 labels"]),
                f"Changed equation correspondence at {n}")
        for v, j, number in ((4, a, str(n)), (5, b, new)):
            claim = claims[v-4][local(v, j)]
            label = pair[f"v{v} labels"]
            require(number in claim["equations"].split() and
                    (label in claim["labels"].split() if label else not label and
                     (n in (43, 44, 49) or v == 4 and n in additions)), f"Anchor at {number}")
        require(any(x == a and y == b for x, y, _ in SECTION_IV), f"Uncompared equation {n}")


def scattering():
    # The unpolarised rest-frame gain kernel is 3(1+μ²)/4 with normalised solid angle.
    # Project independently on a scalar, three dipoles and five trace-free quadrupoles.
    modes = [({(): 1}, 1)] + [({(i,): 1}, 0) for i in range(3)]
    modes += [({(i, i): 1, (2, 2): -1}, Q(1, 10)) for i in (0, 1)]
    modes += [({(i, j): 2}, Q(1, 10)) for i, j in ((0, 1), (0, 2), (1, 2))]
    count = 0
    for axis, sign in product(range(3), (-1, 1)):
        for c, s in ((Q(1), Q(0)), (Q(3, 5), Q(4, 5))):
            e = [Q(0)]*3
            e[axis], e[(axis+1) % 3] = sign*c, s
            for poly, gain in modes:
                integral = value = Q(0)
                for indices, weight in poly.items():
                    term = Q(weight)
                    for i in indices:
                        term *= e[i]
                    value += term
                    mu2 = sum(e[i]*e[j]*moment(indices+(i, j)) for i, j in product(range(3), repeat=2))
                    integral += weight*Q(3, 4)*(moment(indices)+mu2)
                require(integral == gain*value, "Unpolarised angular gain")
                count += 1
    # Separate the electron density modulation of the velocity term from gain and loss.
    for delta, v, dip, quad in product((Q(-1, 3), Q(1, 4)), (-2, 1), (-1, 3), (-3, 2)):
        rest = -dip - Q(9, 10)*quad
        linear = v + rest
        require((1+delta)*linear == linear + delta*v + delta*rest, "Density modulation")
    return count


def mean_rate():
    # In units of 4 Π₀, angular averaging selects the dipole divergence.
    count = 0
    for theta, a, b, c in product((-3, 0, 5), (-2, 1), (1, 3), (-4, 2)):
        grad = ((a, 2, -3), (5, b, 1), (4, -2, c))
        stream = sum(grad[i][j]*moment((i, j)) for i, j in product(range(3), repeat=2))
        require(stream == Q(a+b+c, 3), "Dipole divergence")
        mean = -Q(theta, 3)-stream
        require(-Q(theta, 3)-mean == stream, "Mean subtraction sign")
        # Background expansion on first-order anisotropy cancels the product rule term.
        require(-Q(4*theta*a, 3) - 4*(-Q(theta, 3))*a == 0, "Isotropic expansion")
        count += 1
    return count


def aligned_limits():
    # Use the exact squared weights relative to √ℓ to avoid floating-point cancellation.
    beta = [Q(1)]
    for n in range(1, 1027):
        beta.append(beta[-1]*Q(n, 2*n-1))
    count = 0
    for l in range(4, 1025):
        c = Q(l+1, 2*l+3)
        require(Q(1, 2)-c == Q(1, 4*l+6) > 0, "Finite velocity coefficient")
        for step in (1, 2):
            lo, hi = l-step, l+step
            minus = ((2*lo+1)*beta[l]/beta[lo])**2 / (l*lo)
            plus = ((2*hi+1)*beta[l]/(4**step*beta[hi]))**2 / (l*hi)
            # Limiting squared weights are 1 for one step and 1/4 for two.
            scale = 4**(step-1)
            require(max(abs(scale*minus-1), abs(scale*plus-1)) <= Q(8, l), "Aligned magnitude")
            if step == 1:
                require(minus == Q(l, l-1) and
                        plus == Q((2*l+3)**2*(2*l+1)**2, 16*l*(l+1)**3), "Eq. (J12)")
            if l >= 64:
                # Halving the upper sample leaves a residual despite equal leading weights.
                require(4*minus > 2*plus, "Unequal damping control")
            count += 1
    return count


def growth():
    # At fixed comoving label assume D=a^p, Φ_H=Φ₀ D/a and k=q/a.
    # Work in units where the present matter density divided by two is one.
    count = 0
    for a, q, p, delta in product((Q(1, 8), Q(1, 2), Q(1)), (2, 5), (1, 2), (-3, 4)):
        k, phi = q/a, Q(delta, q*q)*a**(p-1)
        # Choose a'=1. Proper-time differentiation is a^(-1) d/da.
        hubble = 1/a**2
        dk, dphi = -hubble*k, (p-1)*hubble*phi
        hess = -k*k*phi
        dhess = -2*k*dk*phi - k*k*dphi
        shear = a**3*(dhess+3*hubble*hess)
        require(a*shear == -delta*p*a**(p-1), "Fixed-label growth derivative")
        require(a*a**3*(-k*k*dphi+3*hubble*hess) != a*shear, "Frozen physical k")
        count += 1
    for start in (Q(1, 1100), Q(1, 10), Q(1, 4)):
        require(Q(1, 2)/(1-start)-Q(1, 2) == start/(2*(1-start)) > 0, "Finite emission time")
    return count


def lensing_anchors():
    pairs = {r["v4 equation"]: r for r in rows("equations.csv")}
    claims = [{r["key"]: r for r in rows(v + "-claims.csv")} for v in ("v1.1.6", "v1.2.5")]
    old = [83, 86, 87, 88, 89, 91, 92, 92, 93, 93, 94, 95, 96, 97, 97, 98, 100, 101, 102]
    new = [84, 85, 86, 87, 88, 91, 92, 93, 94, 95, 96, 98, 99, 100, 101, 102, 105, 107, 109]
    for n, (a, b) in enumerate(zip(old, new), 52):
        pair = pairs[str(n)]
        label = pair["v4 labels"]
        require(pair["v5 equation"] == str(n-11) and label == pair["v5 labels"] and
                any(x == a and y == b for x, y, _ in SECTION_V), f"Sec. V correspondence {n}")
        for v, j, number in ((4, a, n), (5, b, n-11)):
            claim = claims[v-4][local(v, j)]
            require(str(number) in claim["equations"].split() and label in claim["labels"].split(),
                    f"Wrong Sec. V display {number}")
    for v in (4, 5):
        for j, label in ((81, "fig:halves"), (90, "fig:efficiency")):
            require(label in claims[v-4][local(v, j)]["labels"].split(), f"Figure {v}, {j}")


def lensing():
    # F=r^p, G=r^q on [0,s]. Integrate G F directly and via the angular endpoint.
    count = 0
    for p, q, s in product(range(5), range(4), (Q(1, 3), Q(1), Q(5, 2))):
        delta = -s**(p+1)/(p+1)
        integral = s**(p+q+1)/(p+q+1)
        bulk = -q*integral/(p+1)
        require(integral == -s**q*delta + bulk != s**q*delta + bulk, "Emitter sign")
        displacement = -s**(p+2)/((p+1)*(p+2))
        require(displacement == s*delta+s**(p+2)/(p+2), "Remaining distance")
        count += 1
    # Thin lens with Φ=k|x|². Differentiate by centred differences on three axes.
    for k in (-3, 0, 2):
        phi = lambda x: k*sum(y*y for y in x)
        x = (2, -3, 5)
        shift = lambda i, d: tuple(y+d*(i == j) for j, y in enumerate(x))
        diag = [phi(shift(i, 1))-2*phi(x)+phi(shift(i, -1)) for i in range(3)]
        require(all(3*d == sum(diag) for d in diag) and sum(diag[:2]) == 4*k, "Screen trace")
    # Exact trapezoid over [0,s] only, in units of χ_*.
    for j in range(1, 21):
        s = Q(j, 20)
        true = s/2
        inserted = s*(1+(1-s))/2
        require(inserted/true == 2-s and (inserted/true == Q(3, 2)) == (j == 10), "Area ratio")
    return count


def adjacent_power():
    # Project (1−μ²)P'_{l+1} directly onto P_l by exact polynomial integration.
    for l in range(2, 17):
        low, high = zonal(l), zonal(l+1)
        value = Q(0)
        for i, a in enumerate(low):
            for j, b in enumerate(high):
                p = l+1-2*j
                if p:
                    n = l-2*i+p-1
                    value += a*b*p*(Q(1, n+1)-Q(1, n+3))
        coeff = (2*l+1)*value/(sum(low)*sum(high))
        require(coeff == Q((l+1)*(l+2), 2*l+3), "Angular coupling")
        # Two real m=0 coefficients. Vary the signs at fixed velocity.
        change = lambda a, b: 2*a*b*coeff/(2*l+1)
        values = [change(a, b) for a, b in product((-1, 1), repeat=2)]
        require(all(values) and sum(values) == 0 and change(1, 1)+change(-1, -1) != 0,
                "Adjacent cross moment")
    return 15


def figures(source):
    directory = source / "figures"
    curves = (directory / "two_halves.tex").read_text(encoding="utf-8")
    total = 0
    for style, scale, size in (("alt", 1, 122), ("main", 2, 194)):
        block = curves.split(r"\draw[cmb " + style + "] plot coordinates {")[1].split("};")[0]
        points = [(float(x), float(y)) for x, y in re.findall(r"\(([\d.]+),([\d.]+)\)", block)]
        require(len(points) == size and points[0][0] == 36 and points[-1][0] == 360 and
                all(x < y for (x, _), (y, _) in zip(points, points[1:])), "Fig. 1 sampling")
        for x, y in points:
            u = (x-198)/27
            require(abs(y-(37+41*scale*(1+u/hypot(1, u)))) <= 0.000051, "Fig. 1 ordinate")
        total += len(points)
    graph = (directory / "efficiency.tex").read_text(encoding="utf-8")
    ends = re.search(r"\\foreach \\endpoint in \{([^}]+)\}", graph)
    require(ends and [Q(x) for x in ends[1].split(",")] == [44+252*Q(i, 10) for i in (2, 5, 8)]
            and r"\draw[cmb main] (44,283) -- (\endpoint,37);" in graph
            and r"\draw[cmb alt] (44,283) -- (296,37);" in graph, "Fig. 2 source distances")
    inset = re.search(r"\\draw\[line width=1bp\] \(([\d.]+),([\d.]+)\) -- \(([\d.]+),([\d.]+)\);", graph)
    require(inset, "Fig. 2 inset")
    x, y, u, v = map(Q, inset.groups())
    for a, b, s in ((x, y, Q(1, 20)), (u, v, Q(1))):
        require((a-190)/98 == s and 1+(b-202)/74 == 2-s, "Fig. 2 foreground ratio")
    print(f"PASS: {total} cumulative bending ordinates, four source distances and both inset endpoints.")


def frame_anchors():
    pairs = {r["v4 equation"]: r for r in rows("equations.csv")}
    claims = [{r["key"]: r for r in rows(v + "-claims.csv")} for v in ("v1.1.6", "v1.2.5")]
    for v, key in ((4, 106), (5, 113)):
        require("fig:threadings" in claims[v-4][local(v, key)]["labels"].split(), "Fig. 3 anchor")
    old = [107, 108, 109, 110, 111, 114, 115, 116, 117, 118, 119, 120, 121, 121, 122]
    new = [116, 117, 119, 121, 122, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136]
    for n, (a, b) in enumerate(zip(old, new), 71):
        pair = pairs[str(n)]
        label = pair["v4 labels"]
        require(pair["v5 equation"] == str(n-11) and label == pair["v5 labels"] and
                (a, b, "Inherited") in SECTION_VI, f"Sec. VI correspondence {n}")
        for v, j, number in ((4, a, n), (5, b, n-11)):
            claim = claims[v-4][local(v, j)]
            require(str(number) in claim["equations"].split() and label in claim["labels"].split(),
                    f"Wrong Sec. VI display {number}")


def weights(l):
    # Upper and lower magnitudes in the Legendre basis, followed by the CDM diagonal.
    return (Q((l+1)*(l+2), 2*l+3), Q(l*(l-1), 2*l-1),
            Q((l+1)*(l+2)*(l+3), (2*l+3)*(2*l+5)), Q(l*(l-1)*(l-2), (2*l-1)*(2*l-3)),
            Q(l*(l+1), (2*l-1)*(2*l+3)))


def frame_modes():
    # Project one input Legendre polynomial at a time, including monopole and dipole.
    # Generate P_m directly by the three-term recurrence, in ascending powers of μ.
    polys = [[Q(1)], [Q(0), Q(1)]]
    for m in range(1, 15):
        a, b = [Q(0)]+polys[-1], polys[-2]+[Q(0), Q(0)]
        polys.append([((2*m+1)*x-m*y)/(m+1) for x, y in zip(a, b)])
    count = 0
    for l in range(2, 13):
        up, down, high, low, keep = weights(l)
        for shear, row in enumerate(({1: up, -1: -down}, {2: high, -2: -low, 0: keep})):
            for m in range(l-2, l+3):
                value = Q(0)
                for i, a in enumerate(polys[l]):
                    for j, b in enumerate(polys[m][1:], 1):
                        n = i+j-1+shear
                        if n % 2 == 0:
                            value += a*j*b*(Q(1, n+1)-Q(1, n+3))
                require((2*l+1)*value == row.get(m-l, 0), f"Frame projection {l}, {m}, {shear}")
                count += 1
    return count


def frame_residuals():
    for l in range(3, 2001):
        up, down, high, low, keep = weights(l)
        gap = (up-down)-(high-low)
        signed = gap-keep
        require(signed == Q(-4*(2*l*l+2*l-3), (2*l-3)*(2*l-1)*(2*l+3)*(2*l+5)),
                "Signed aligned residual")
        require(0 < gap < Q(1, 4) < keep and abs(l*l*signed+Q(1, 2)) <= Q(1, l),
                "Opposite approaches or asymptotic error")
        if l == 3:
            require((-low, keep, signed) == (Q(-2, 5), Q(4, 15), Q(-28, 495)), "Octupole")
        # A quadratic centred on this target has zero first difference. The
        # symmetric second difference still contributes, even at unit amplitude.
        require(2*(up-down)-5*(high-low)-keep != signed, "Stencil vs local coefficient")
    return 1998


def frame_quadrupole():
    # Change only the input dipole, with Newtonian dipole d and CDM dipole d−v.
    # Project the difference of the two angular actions against five PSTF tests.
    tests = [{(i, i): 1, (2, 2): -1} for i in (0, 1)]
    tests += [{(i, j): 2} for i, j in ((0, 1), (0, 2), (1, 2))]
    count = 0
    d = (2, -1, 3)
    for v in product((-1, 0, 1), repeat=3):
        def project(p, test):
            return Q(15, 2)*sum(c*v[i]*p[j]*((i == j)*moment(t)-moment(t+(i, j)))
                               for t, c in test.items() for i, j in product(range(3), repeat=2))
        for test in tests:
            difference = project([x-y for x, y in zip(d, v)], test)-project(d, test)
            require(difference == sum(c*v[i]*v[j] for (i, j), c in test.items()), "Dipole substitution")
            count += 1
    return count


def frame_figure(source):
    graph = (source / "figures/threadings_residual.tex").read_text(encoding="utf-8")
    # The two ladders are indexed by output rank. Check the five input offsets.
    arrows = re.findall(r"\\draw\[cmb arrow\] \((\d+),\d+\).*? \.\. \(\d+,(\d+)\);", graph)
    offsets = [(int(x) > 150, round((int(y)-312)/34)) for x, y in arrows]
    require(offsets == [(False, 1), (False, -1), (True, 2), (True, -2), (True, 0)], "Fig. 3 ladders")
    curves = re.findall(r"\\draw\[(.*?)\] plot coordinates \{([^}]+)\};", graph)
    require([name for name, _ in curves] == ["cmb alt", "cmb main", "line width=1bp"], "Fig. 3 curves")
    total = 0
    for i, (_, block) in enumerate(curves):
        pts = [(float(x), float(y)) for x, y in re.findall(r"\(([\d.]+),([\d.]+)\)", block)]
        x0, span = (189, 83) if i == 2 else (49, 234)
        require(len(pts) == (30, 36, 11)[i] and pts[0][0] == x0 and pts[-1][0] == x0+span,
                "Fig. 3 interval")
        previous = 2
        for x, y in pts:
            l = round(3*(2000/3)**((x-x0)/span))
            require(previous < l <= 2000 and abs(x-x0-span*log(l/3)/log(2000/3)) < 0.000051,
                    "Fig. 3 rank")
            previous = l
            up, down, high, low, keep = weights(l)
            gap = (up-down)-(high-low)
            if i == 2:
                expected = 57+73*(7+log10(keep-gap))/6
            else:
                expected = 33+184*(float((keep, gap)[i])-0.2055)/0.066
            require(abs(y-expected) < 0.000051, f"Fig. 3 curve {i} at rank {l}")
        total += len(pts)
    print(f"PASS: five rank offsets and {total} Fig. 3 ordinates including the positive inset.")


def power_anchors():
    pairs = {r["v4 equation"]: r for r in rows("equations.csv")}
    claims = [{r["key"]: r for r in rows(v + "-claims.csv")} for v in ("v1.1.6", "v1.2.5")]
    keys = [(124, 140, "eq:psi"), (125, 141, "eq:remap"), (127, 143, ""),
            (128, 144, "eq:dCl"), (129, 146, "eq:remainder")]
    for n, (a, b, label) in enumerate(keys, 87):
        pair = pairs[str(n)]
        require(pair["v5 equation"] == str(n-12) and pair["v4 labels"] == pair["v5 labels"] == label
                and (a, b, "Inherited") in SECTION_VII, f"Sec. VII correspondence {n}")
        for v, j, number in ((4, a, n), (5, b, n-12)):
            claim = claims[v-4][local(v, j)]
            require(str(number) in claim["equations"].split() and
                    (label in claim["labels"].split() if label else not claim["labels"]),
                    f"Incorrect spectral display {number}")


def gaussian_products():
    # Independent standard normals X, Y and A=m+rX+sY. Evaluate monomials
    # by the one-dimensional moment recurrence, before any factorisation.
    moments = [1, 0]
    for i in range(2, 5):
        moments.append((i-1)*moments[i-2])
    count = 0
    for m, r, s in product((-1, 0, 2), (0, Q(3, 5), -1), (1, Q(4, 5))):
        terms = [(m, 0, 0), (r, 1, 0), (s, 0, 1)]
        def mean(n, p):
            return sum(prod(c for c, _, _ in items)*moments[n+sum(i for _, i, _ in items)]
                       * moments[sum(j for _, _, j in items)] for items in product(terms, repeat=p))
        require(mean(2, 1) == m, "Centring of the cubic moment")
        require(mean(2, 2)-mean(2, 0)*mean(0, 2) == 2*r*r, "Correlated fourth moment")
        count += 1
    return count


def gaussian_spectra():
    # C(k)=exp(-a|k|²), P(L)=exp(-b|L|²), x=|k|². Complete the square
    # using L=(a/w)k+u. After averaging over u, the gain is
    # exp(-h*x)*(g0+g1*x+g2*x²)/(4πw), with h=ab/w.
    count = 0
    for a, b in product((Q(1, 4), Q(1), Q(3)), (Q(1, 3), Q(1), Q(2), Q(8))):
        w = a+b
        h = a*b/w
        p = a*b/w**2
        g0, g1, g2 = 2/w**2, -2*p/w+(b-a)**2/(2*w**3), p**2
        # Integrate over π dx. The loss is x exp(-a*x)/(8π b²).
        gain = (g0/h+g1/h**2+2*g2/h**3)/(4*w)
        loss = 1/(8*a*a*b*b)
        require(gain == loss > 0, "Integrated quartic balance")
        # At x=0 the gain is positive. At the source scale compare
        # the two finite contributions directly, away from zero rank.
        x = 1/a
        ratio = float(2*b*b*(g0+g1*x+g2*x*x)/(w*x))*exp(float((a-h)*x))
        require(g0 > 0 and 0 < ratio < 1, "Mode redistribution")
        count += 1
    # At b→∞ use t=1/b. Multiply gain by 4π exp(a*x)/t².
    # Its constant term cancels the scaled loss. Differentiate the four
    # terms from the completed square and the remaining exponential at t=0.
    for a, x in product((Q(1, 4), Q(1), Q(3)), (Q(1, 3), Q(1), Q(2), Q(5))):
        leading = x/2
        coefficient = 2-2*a*x + (-2*a-4*a)*x/2 + a*a*x*x + a*a*x*leading
        slope, curvature = -2*a*x, 4*a*a*x*x-2*a*x
        require(coefficient == 2*(1+Q(17, 16)*slope+Q(3, 16)*curvature), "Fifth moment")
        count += 1
    return count


def lens_maps():
    # Compare ranks at fixed shift, and hold phase small while the
    # derivative of α(x)=a sin(kx) passes through a critical value.
    count = 0
    for l in (4, 16, 64, 256):
        for phase in (Q(1, 100), Q(1), Q(4)):
            shift = phase/l
            # A rigid translation has exact unit power. Its quadratic
            # phase polynomial has a fourth-degree error in the phase.
            require((1-(l*shift)**2/2)**2+(l*shift)**2 == 1+phase**4/4, "Finite phase")
            for scale in (Q(1, 100), Q(1), Q(2)):
                k = scale/shift
                # At x=π/k the derivative of θ+α is 1−a*k.
                jacobian = 1-shift*k
                require((jacobian == 0) == (scale == 1) and (jacobian < 0) == (scale > 1),
                        "Phase and deformation")
                count += 1
    # For a=1/k the derivative 1+cos(kx) has isolated zeros only.
    # Above this threshold the sign changes and the map folds.
    # A second test uses two maps with the same singular derivative at
    # zero. On a fixed grid the fold has pairs of images whereas the
    # strictly increasing cubic has one. Neither sums the sampled values.
    grid = [Q(j, 8) for j in range(-8, 9)]
    for degree, size in ((2, 9), (3, 17)):
        images = [x**degree for x in grid]
        require(len(set(images)) == size, "Preimage count")
        # Equal-weight fields 2±1 have common mean 2 and variance 1.
        # Their labels may swap at a source position without changing this.
        for y in set(images):
            pair = [2+sign*(1 if y > 0 else -1) for sign in (-1, 1)]
            require(sum((z-2)**2 for z in pair) == 2, "One-point sampling")
            if images.count(y) == 2:
                require(sum((2*z-4)**2 for z in pair) != 2, "Image sum changes variance")
    return count


def discussion_projection():
    # Z_m is the contraction of the axial rank-m PSTF tensor with n^m.
    # Differentiate on the sphere before comparing the two output ranks.
    def axis(m):
        return {m-2*j: c for j, c in enumerate(zonal(m))}

    count = 0
    for m in range(1, 17):
        for angular, modulation in [(-2, 0), (1, 0), (1, 4), (1, 1)]:
            # Pitrou's quadratic Liouville term, angular relabelling,
            # bolometric intensity and directional temperature respectively.
            result = Counter()
            for p, c in axis(m).items():
                if p:
                    result[p-1] += angular*p*c
                result[p+1] -= (angular*p + modulation)*c
            lo, hi = m-1, m+1
            if angular == -2:
                upper = -2*Q((lo+1)*(lo+2), 2*lo+3)
                lower = 2*(hi-1)
            else:
                upper = Q((lo+1)*(lo+2-modulation), 2*lo+3)
                lower = -(hi-1+modulation)
            # Contracting the upper input with the axis gives m/(2m-1).
            for rank, weight in [(lo, upper*Q(m, 2*m-1)), (hi, lower)]:
                for p, c in axis(rank).items():
                    result[p] -= c*weight
            require(not any(result.values()), f"Angular or Doppler weight at input {m}")
            count += 1
    return count


def discussion_endpoints():
    # C13b temperature, using exact rational direction and Doppler products.
    def sky(x):
        return (1 + Q(3, 20000)*(3*x*x-1) + Q(1, 10000)*(5*x**3-3*x)
                + Q(1, 80000)*(35*x**4-30*x*x+3))

    count = 0
    for v in (Q(1, 500), Q(-1, 500), Q(3, 5), Q(-3, 5)):
        for i in range(-10, 11):
            x = Q(i, 10)
            y = (x-v)/(1-v*x)
            z = (y+v)/(1+v*y)
            factor = (1-v*x)*(1+v*y)/(1-v*v)
            require(z == x and factor*sky(z) == sky(x), "Round trip of physical sky")
            if 0 < i < 10:
                require(sky(y) != sky(x), "Test must detect unmatched directions")
            count += 1
    return count


def discussion_integral():
    # Direct integral W(C0 K + C1 K' + C2 K'') on [1,2]. Write C1=B+F
    # and G=F-C2'. Integrate the F and C2 terms by parts, retaining both ends.
    def integral(p):
        return Q(2**(p+1)-1, p+1)

    count = 0
    for w, k, a in product((1, 2), (2, 3, 5), (2, 3)):
        # W=t^w, K=t^k, C0=t, B=t^2, F=a*t^2 and C2=t^4.
        n = w+k
        direct = (1+(1+a)*k)*integral(n+1) + k*(k-1)*integral(n+2)
        sw = integral(n+1) - w*(a*integral(n+1)-4*integral(n+2))
        doppler = k*integral(n+1) - w*k*integral(n+2)
        integrated = -2*a*integral(n+1) + 12*integral(n+2)
        boundary = a*(2**(n+2)-1)+(k-4)*(2**(n+3)-1)
        require(boundary != 0 and direct == sw+doppler+integrated+boundary,
                "Line-of-sight integral requires endpoint term")
        count += 1
    return count


def table_changes(old, new):
    # Compare the inline table to the extracted table, with its provenance columns.
    def entries(source):
        pairs = re.findall(r"^(C\d\.\d) &(.*?)\\\\", source, re.M | re.S)
        require(len(pairs) == len(dict(pairs)) == 32, "Tab. III row count")
        return {key: " ".join(value.split()) for key, value in pairs}

    before = (old / "FrameCovariantCMBR-v1.tex").read_text(encoding="utf-8")
    after = (new / "FrameCovariantCMBR-v1.tex").read_text(encoding="utf-8")
    a = entries(before)
    b = entries((new / "tables/conventions.tex").read_text(encoding="utf-8"))
    require(list(a) == list(b) and r"\input{tables/conventions.tex}" in after, "Tab. III order")
    require({k for k in a if a[k] != b[k]} ==
            {"C1.2", "C1.6", "C2.1", "C2.5", "C2.6", "C3.5", "C4.4", "C5.9"}, "Tab. III changes")
    body = before.splitlines()[2693:2704]
    require(len(body) == 11 and body == after.splitlines()[1854:1865], "App. B trace argument")
    print("PASS: 32 convention rows, eight revised entries and unchanged App. B argument.")


def phase_conversion():
    # Store i^p times a rational as a pair, retaining signs throughout.
    def rotate(x, p):
        return ((x, 0), (0, x), (-x, 0), (0, -x))[p % 4]

    count = 0
    for n in range(3, 27):
        for low, high in [(1, 0), (0, 1), (Q(-2, 7), Q(5, 3))]:
            p, q = Q(n, 2*n-1), Q(n+1, 2*n+3)
            real = p*low-q*high
            # Scale out the common wave rate. Both Wilson terms carry -i.
            left, right = rotate(p*low, -(n-1)), rotate(q*high, -(n+1))
            x, y = (a+b for a, b in zip(left, right))
            require((y, -x) == rotate(real, -n), "Wilson phase or relative sign")
            # Divide the complete moment at each rank by its own multiplicity.
            normalised = Q(n, 2*n+1)*Q(low, 2*n-1)-Q(n+1, 2*n+1)*Q(high, 2*n+3)
            require(normalised == real/(2*n+1), "Changed rank normalisation")
            count += 1
    return count


def constant_curvature():
    # h_ij = a^2 delta_ij/(1+K r^2/4)^2 in stereographic coordinates.
    # At the origin the connection vanishes. Differentiate it before tracing.
    d = range(3)
    count = 0
    for a, K in product((Q(1, 2), 1, Q(5, 3)), (-1, 0, 1)):
        def derivative(c, i, j, b):
            return -Q(K, 2)*((i == j)*(b == c)+(i == b)*(j == c)-(j == b)*(i == c))

        ric = {(b, j): sum(derivative(i, i, j, b)-derivative(j, i, i, b) for i in d)
               for b, j in product(d, repeat=2)}
        require(all(r == 2*K*(b == j) for (b, j), r in ric.items()), "Ricci sign")
        require(sum(ric[i, i] for i in d)/a**2 == 6*K/a**2, "Spatial curvature")
        count += 1
    return count


def full_sphere():
    # Construct complete STF bases. Counts (x,y,z) denote repeated Cartesian
    # slots. The trace equation determines components with at least two z's.
    def labels(n):
        return [(x, n-z-x, z) for z in range(n+1) for x in range(n-z+1)]

    def move(v, i, k):
        return tuple(a+k*(i == j) for j, a in enumerate(v))

    def mult(v):
        return factorial(sum(v)) // prod(factorial(i) for i in v)

    @lru_cache(None)
    def average(v):
        if any(i % 2 for i in v):
            return Q(0)
        return Q(prod(prod(range(1, i, 2)) for i in v), prod(range(1, sum(v)+2, 2)))

    basis = []
    inserts = 0
    for n in range(7):
        free = [v for v in labels(n) if v[2] < 2]
        require(len(free) == 2*n+1, "Trace-free dimension")
        for seed in free:
            t = {v: int(v == seed) for v in free}
            for v in labels(n-2):
                t[move(v, 2, 2)] = -t[move(v, 0, 2)]-t[move(v, 1, 2)]
            basis.append((n, {v: x for v, x in t.items() if x}))
            # Count all equal-index metric placements before tracing.
            u = {v: Q(sum(comb(v[i], 2)*t[move(v, i, -2)] for i in range(3) if v[i] >= 2),
                      comb(n+2, 2)) for v in labels(n+2)}
            for v in labels(n):
                trace = sum(u[move(v, i, 2)] for i in range(3))
                require(trace == Q(2*n+3, comb(n+2, 2))*t[v], "Weighted trace")
            inserts += 1
    pairs = 0
    for (n, t), (m, s) in combinations_with_replacement(basis, 2):
        value = sum(mult(v)*mult(w)*x*y*average(tuple(a+b for a, b in zip(v, w)))
                    for v, x in t.items() for w, y in s.items())
        pairing = sum(mult(v)*x*s.get(v, 0) for v, x in t.items())
        delta = Q(factorial(n), prod(range(1, 2*n+2, 2)))
        require(value == (delta*pairing if n == m else 0), "Sphere pairing or normalisation")
        pairs += 1
    return pairs, inserts


def shear_placements():
    # Slot 0 is d, the others belong to the trace-free brightness tensor.
    for n in range(1, 33):
        slots = range(n+1)
        first = [j for j in slots if j != 0]  # sigma contracted with h vanishes
        second = [p for p in combinations(slots, 2) if 0 in p]  # internal trace vanishes
        branch = Q(n+1, 2*n+3)*(Q(len(first), n+1)-Q(n, 2*n+1)*Q(len(second), comb(n+1, 2)))
        require(branch + Q(n, 2*n+1) == Q(2*n, 2*n+3), "Middle shear coefficient")


def appendix_c_anchors():
    equations = {r["v4 equation"]: r for r in rows("equations.csv")}
    labels = {r["Label"]: r for r in rows("labels.csv")}
    for v, version, start in [(4, "1.1.6", 145), (5, "1.2.5", 163)]:
        claims = {r["key"]: r for r in rows("v"+version+"-claims.csv")}
        for i, label in enumerate(("eq:dCl-L", "eq:kern", "eq:argexp", "eq:angavg")):
            number = f"C{i+1}"
            row = equations[number]
            claim = claims[local(v, start+i)]
            first, last = map(int, claim["lines"].split("-"))
            require(row[f"v{v} equation"] == labels[label][f"v{v} ref"] == claim["equations"] == number
                    and row[f"v{v} labels"] == label and label in claim["labels"].split()
                    and first <= int(row[f"v{v} opening line"]) <= int(labels[label][f"v{v} label line"]) <= last,
                    f"App. C anchor {v} {number}")


def band_nodes(n):
    # Gauss-Legendre on t in [1/2,1]. The common Jacobian drops out.
    for i in range(n // 2):
        x = cos(pi * (i + .75)/(n + .5))
        for _ in range(12):
            p, q = 1., x
            for j in range(2, n+1):
                p, q = q, ((2*j-1)*x*q-(j-1)*p)/j
            deriv = n*(p-x*q)/(1-x*x)
            step = q/deriv
            if abs(step) < 2e-16:
                break
            x -= step
        require(abs(step) < 2e-16, "Legendre root")
        for t in (.75-x/4, .75+x/4):
            yield t, (t-.5)**2*(1-t)**2/((1-x*x)*deriv**2)


def band_power(r, nodes, angles):
    # Pair opposite directions before subtraction. No expansion in L.
    def angular(q, mu):
        u = 2*q*mu/(1+q*q)
        a = -.5*log1p(q*q)-.25*log1p(-u*u)
        b = .5*atanh(u)
        for n in range(5):
            even = expm1(n*a) + 2*exp(n*a)*sinh(n*b/2)**2
            odd = exp(n*a)*sinh(n*b)
            yield 1 + (1+(mu/q)**2)*even - 2*(mu/q)*odd

    sums = [[] for _ in range(5)]
    weights = []
    for t, w in nodes:
        weights.append(w*t**5)
        terms = zip(*(angular(r*t, m) for m in angles))
        for total, values in zip(sums, terms):
            total.append(weights[-1]*fsum(values)/len(angles))
    return [fsum(s)/fsum(weights) for s in sums]


@lru_cache(None)
def band_moment(j):
    # Exact integral of t^j (t-1/2)^2 (1-t)^2 after x = 2t-1.
    return sum(Q(2*comb(j, k), (k+3)*(k+4)*(k+5)) for k in range(j+1))/2**(j+5)


def cutoff_ratio(m, terms):
    # Integrate outside the disc first. y=m²/2 and z=L²/2.
    y = Q(m*m, 2)
    cumulative = [sum(y**j/factorial(j) for j in range(k+1)) for k in range(terms+2)]
    # Coefficients of exp(-z) times the Gaussian tail polynomial series.
    coeff = [(cumulative[k]+(2*k+1)*y**(k+1)/factorial(k+1)
              -2*k*y**k/factorial(k))/factorial(k) for k in range(terms+1)]
    tail = sum(sum(coeff[k]*Q((-1)**(j-k), factorial(j-k)) for k in range(j+1))
               * Q(2, 25)**j*band_moment(3+2*j) for j in range(terms+1))/band_moment(3)
    return exp(-y)*float(1+y-tail)/(1-exp(-y)*float(tail))


def band_checks():
    results = {}
    for n in (80, 160):
        nodes = list(band_nodes(n))
        count = 512 if n == 80 else 1024
        angles = [cos(2*pi*i/count) for i in range(count//2)]
        results[n] = []
        for r in (.025, .05, .1, .2, .4):
            vals = band_power(r, nodes, angles)
            results[n].extend(vals)
            reference = fsum(w*t**5/(2*(1-(r*t)**2)) for t, w in nodes)/fsum(w*t**5 for t, w in nodes)
            require(max(abs(vals[0]-1), abs(vals[2]), abs(vals[4]-reference)) < 3e-14,
                    "Exact circle controls for slopes 0, 2 and 4")
            require(vals[1] > vals[3] > 0, "Odd slopes")
            if r == .025:
                require(all(abs(v-x) < 5e-7 for v, x in zip(vals, (1, .312510, 0, .062510, .500205))),
                        "Narrow lens band")
            if r == .4:
                require(abs(vals[4]-.558941) < 5e-7, "Broad lens band")
    delta = max(abs(x-y) for x, y in zip(results[80], results[160]))
    require(delta < 3e-14, "Paired grid refinement")

    def feature(t, mu, s):
        q = .1*t
        shift = (q*q-2*q*mu)/(1+sqrt(1+q*q-2*q*mu))
        return 1+((mu-q)/q)**2*expm1(-.5*(shift/s)**2)

    for s, target, tol in ((.6, .92, .005), (.06, 29.1, .05)):
        exact = fsum(w*t**5*fsum(feature(t, m, s)+feature(t, -m, s) for m in angles)
                     for t, w in nodes)/(2*len(angles)*fsum(w*t**5 for t, w in nodes))
        deviation = 100*abs(exact/(1-3/(16*s*s))-1)
        require(abs(deviation-target) < tol, "Feature width")
    for m, target, tol in ((4, -.00142, 5e-6), (8, -1.38e-12, 5e-15)):
        value = cutoff_ratio(m, 24)
        require(abs(value-target) < tol and abs(value-cutoff_ratio(m, 32)) < tol/1000,
                "Gaussian variance at finite cutoff")
    return delta


def appendix_d_anchors(old=None, new=None):
    equations = {r["v4 equation"]: r for r in rows("equations.csv")}
    labels = {r["Label"]: r for r in rows("labels.csv")}
    displays = {}
    for v, version, ids, source in [(4, "1.1.6", (149, 150, 151, 152, 153), old),
                                    (5, "1.2.5", (172, 173, 174, 176, 177), new)]:
        claims = {r["key"]: r for r in rows("v"+version+"-claims.csv")}
        lines = (source / "FrameCovariantCMBR-v1.tex").read_text(encoding="utf-8").splitlines() if source else []
        for i, (key, suffix) in enumerate(zip(ids, ("doppler", "aber", "tworates", "redshiftcoef", "dK-again")), 1):
            label, number = "eq:"+suffix, f"D{i}"
            row, claim = equations[number], claims[local(v, key)]
            first, last = map(int, claim["lines"].split("-"))
            start, mark = int(row[f"v{v} opening line"]), int(labels[label][f"v{v} label line"])
            require(row[f"v{v} equation"] == labels[label][f"v{v} ref"] == claim["equations"] == number
                    and row[f"v{v} labels"] == label and label in claim["labels"].split()
                    and first <= start <= mark <= last, f"App. D anchor {v} {number}")
            if source:
                env = "align" if i == 4 else "equation"
                display = lines[start-1:mark+1]
                require(display[0] == r"\begin{" + env + "}" and display[-1] == r"\end{" + env + "}"
                        and display[-2].strip() == r"\label{" + label + "}", f"App. D display {number}")
                displays[v, i] = display
        if source:
            first, last = map(int, claims[local(v, 151 if v == 4 else 175)]["lines"].split("-"))
            block = lines[first-1:last]
            start = next(j for j, line in enumerate(block) if line.startswith("The second is "))
            displays[v, 0] = block[start:start+6]
            require(len(displays[v, 0]) == 6 and r"\D_c" in displays[v, 0][-1], "Ray derivative")
    if old and new:
        require(all(displays[4, i] == displays[5, i] for i in range(6)), "App. D source correspondence")


def finite_tilts():
    """Check the linear coefficient against finite tilted observers in a parallel frame."""
    def dot(x, y):
        return sum(a*b for a, b in zip(x, y, strict=True))

    def g(x, y):
        return dot(x[1:], y[1:]) - x[0]*y[0]

    def scale(k, x):
        return tuple(k*a for a in x)

    def add(*xs):
        return tuple(map(sum, zip(*xs, strict=True)))

    directions = ((1, 0, 0), (0, 1, 0), (Q(3, 5), 0, Q(-4, 5)), (Q(2, 3), Q(2, 3), Q(-1, 3)))
    derivatives = ((0, 0, 0), (1, 2, -3), (-1, 0, 1))
    boosts = [(sign*Q(a, b), Q(b, c)) for a, b, c in ((3, 5, 4), (5, 13, 12)) for sign in (-1, 1)]
    total = nonlinear = omitted = 0
    for E, H, n, w, d, (s, gamma) in product((Q(1), Q(7, 3)), (Q(-2), Q(0), Q(2, 3)),
                                            directions, directions, derivatives, boosts):
        def P(x):
            return add(x, scale(-dot(n, x), n))

        # w is unit at this event only. Its ray-time spatial derivative d is free.
        # Orthogonality to the expanding u determines its temporal derivative.
        c = dot(w, n)
        p = scale(E, (1, *n))
        B = (1, *scale(s, w))
        dB = scale(E, (s*H*c, *add(scale(H, n), scale(s, d))))
        U = scale(gamma, B)
        dU = add(scale(gamma, dB), scale(gamma**3*g(B, dB), B))
        F, dF = -g(U, p), -g(dU, p)
        require(g(U, U) == -1 and g(U, dU) == 0 and F == E*gamma*(1-s*c) > 0, "Tilt normalisation")
        e = add(scale(1/F, p), scale(-1, U))
        R = add(scale(-dF/F**2, p), scale(-1, dU))
        require(g(U, e) == 0 and g(e, e) == 1 and g(e, R) == 0, "Tilt direction")
        require(g(U, R) == -g(e, dU) == dF/F, "Temporal contraction")
        K = scale(-1/F, add(R, scale(g(U, R), U)))
        require(g(U, K) == g(e, K) == 0, "Tilted screen")
        fixed = scale(-1/F, P(R[1:]))
        # The difference of the two projections is the time pairing times P(U).
        require(add(P(K[1:]), scale(-1, fixed)) == scale(-dF/F**2, P(U[1:])), "Projector term")
        linear = add(P(d), scale(H, P(w)))
        a = 1-s*c
        remainder = add(scale(c/a, linear), scale(dot(d, n)/a**2, P(w)))
        exact = P(K[1:])
        require(exact == add(scale(s, linear), scale(s*s, remainder)), "Finite rate expansion")
        nonlinear += exact != scale(s, linear)
        if not any(d):
            require(fixed == (0, 0, 0) and exact == scale(s*H/a, P(w)), "Fixed projector control")
            omitted += any(exact)
        total += 1
    require((total, nonlinear, omitted) == (1152, 848, 192), "Finite controls")
    return total, nonlinear, omitted


def appendix_e_anchors(old=None, new=None):
    eqs = {r["v4 equation"]: r for r in rows("equations.csv")}
    labels = {r["Label"]: r for r in rows("labels.csv")}
    pairs = (("11", "11", "eq:weyl"), ("19", "19", "eq:K"), ("58", "47", "eq:conformalC"),
             ("66", "55", "eq:gauss-tf"), ("67", "56", "eq:PhiCPhiH"), ("E1", "E1", "eq:gauss-tensor"))
    displays = []
    for v, version, ids, source in [(4, "1.1.6", (154, 155, 156), old),
                                    (5, "1.2.5", tuple(range(178, 184)), new)]:
        claims = {r["key"]: r for r in rows("v"+version+"-claims.csv")}
        block = [claims[local(v, i)] for i in ids]
        require(all(r["section"] == "App. E" for r in block), "App. E claim range")
        start = int(labels["app:tensor"][f"v{v} label line"])
        require(start == int(block[0]["lines"].split("-")[0])+1
                and "app:tensor" in block[0]["labels"].split(), "App. E section anchor")
        for i, j, label in pairs:
            num = i if v == 4 else j
            row = eqs[i]
            require(row[f"v{v} equation"] == labels[label][f"v{v} ref"] == num
                    and row[f"v{v} labels"] == label, f"Tensor reference {label}")
        r = claims[local(v, 156 if v == 4 else 182)]
        first, last = map(int, r["lines"].split("-"))
        opening = int(eqs["E1"][f"v{v} opening line"])
        mark = int(labels["eq:gauss-tensor"][f"v{v} label line"])
        require(r["equations"] == "E1" and r["labels"] == "eq:gauss-tensor"
                and first <= opening < mark < last, "Tensor Gauss anchor")
        if source:
            lines = (source / r["file"]).read_text(encoding="utf-8").splitlines()
            require(lines[start-1] == r"\label{app:tensor}", "App. E label")
            display = lines[opening-1:mark+1]
            require(display[0] == r"\begin{equation}" and display[-1] == r"\end{equation}"
                    and display[-2].strip() == r"\label{eq:gauss-tensor}"
                    and r"+ \ts\frac12\pi^{T}_{ab} - H\,\sigma^{T}_{ab}" in display[2],
                    "Tensor stress or expansion sign")
            displays.append(display)
    if old and new:
        require(displays[0] == displays[1], "App. E comparison")


def tensor_geometry():
    """Local linear tests on flat slices. Spatial derivatives use a comoving wavevector."""
    axes = range(3)

    def mat(f):
        return tuple(tuple(f(i, j) for j in axes) for i in axes)

    def total(*terms):
        return mat(lambda i, j: sum(c*A[i][j] for c, A in terms))

    def outer(x, y):
        return mat(lambda i, j: x[i]*y[j])

    def dot(x, y):
        return sum(a*b for a, b in zip(x, y, strict=True))

    def cross(x, y):
        return tuple(x[i]*y[j]-x[j]*y[i] for i, j in ((1, 2), (2, 0), (0, 1)))

    I = mat(lambda i, j: int(i == j))
    zero = mat(lambda i, j: 0)

    def stf(A):
        return total((1, A), (-Q(sum(A[i][i] for i in axes), 3), I))

    def div(k, A):
        return tuple(dot(k, row) for row in A)

    def curl(k, A):
        # Symmetrise the curl in the two free slots, suppressing the Fourier i.
        B = tuple(cross(k, row) for row in A)
        return mat(lambda i, j: Q(B[i][j]+B[j][i], 2))

    def ricci(k, h):
        # Spatial Christoffel symbol without i. Two Fourier derivatives give -1.
        def C(r, i, j):
            return Q(k[i]*h[r][j]+k[j]*h[r][i]-k[r]*h[i][j], 2)
        return mat(lambda i, j: sum(k[j]*C(r, i, r)-k[r]*C(r, i, j) for r in axes))

    # All symmetric third derivatives in three flat dimensions.
    triples = 0
    for t in combinations_with_replacement(axes, 3):
        def D(i, j, l):
            return int(tuple(sorted((i, j, l))) == t)
        grad = tuple(sum(D(j, r, r) for r in axes) for j in axes)
        lhs = tuple(sum(D(i, i, j)-I[i][j]*Q(grad[i], 3) for i in axes) for j in axes)
        require(lhs == tuple(Q(2, 3)*x for x in grad), "Flat Hessian divergence")
        triples += 1
    # The flat harmonic polynomial x^2-y^2 has a constant nonzero transverse Hessian.
    B = mat(lambda i, j: (2, -2, 0)[i]*I[i][j])
    require(stf(B) == B != zero and div((0, 0, 0), B) == (0, 0, 0), "Boundary control")

    waves = slices = shear_only = geometry_only = 0
    for k in product(range(-1, 2), repeat=3):
        K = dot(k, k)
        if not K:
            continue
        x = cross(k, (0, 0, 1) if k[0] or k[1] else (1, 0, 0))
        y = cross(k, x)
        plus = total((K, outer(x, x)), (-1, outer(y, y)))
        other = total((1, outer(x, y)), (1, outer(y, x)))
        scalar = stf(total((-1, outer(k, k))))
        vector = total((1, outer(k, x)), (1, outer(x, k)))
        require(curl(k, scalar) == zero and div(k, scalar) == tuple(-Q(2*K, 3)*u for u in k),
                "Scalar symbol")
        require(curl(k, vector) != zero and div(k, vector) != (0, 0, 0), "Vector control")
        require(curl(k, plus) == total((K, other)) and curl(k, other) == total((-1, plus)),
                "Oriented tensor curl")
        require(stf(ricci(k, total((2, I)))) == total((-1, scalar)), "Conformal Ricci")
        for T in (plus, other):
            require(T == stf(T) != zero and div(k, T) == (0, 0, 0), "Transverse basis")
            require(curl(k, curl(k, T)) == total((-K, T)), "Double curl without i")
            R = ricci(k, T)
            require(R == total((Q(K, 2), T)), "Spatial tensor Ricci")
            waves += 1
            for a, H, (q, dq) in product((1, 3), (Q(-1), Q(0), Q(2, 3)), ((0, 2), (1, 0), (-2, 3))):
                # h=a^2[I+eps(2 phi I+q T)] with phi=1 and time derivative -2.
                # Vary both factors of h^{-1} dot(h)/2 in proper time.
                B = total((2, I), (q, T))
                dB = total((-4, I), (dq, T))
                dh = total((2*H*a*a, B), (a*a, dB))
                S = stf(total((Q(1, 2*a*a), dh), (-H, B)))
                require(S == total((Q(dq, 2), T)), "Shear of normal")
                intrinsic = total((Q(q, a*a), R))
                # For mixed components and a geodesic normal, use the independent
                # spacetime Ricci and normal Riemann projections to recover E.
                for stress in (0, 1):
                    piT = total((stress, T))
                    dS = total((1, piT), (-1, intrinsic), (-3*H, S))
                    normal = total((-1, dS), (-2*H, S))
                    electric = total((1, normal), (Q(1, 2), piT))
                    require(total((1, electric), (Q(1, 2), piT), (-H, S)) == intrinsic,
                            "Tensor Gauss sign")
                    shear_only += intrinsic == zero and S != zero
                    geometry_only += intrinsic != zero and S == zero
                    slices += 1
    require((triples, waves, slices, shear_only, geometry_only) == (10, 52, 1872, 624, 624),
            "Tensor test domains")
    return triples, waves, slices


def appendix_f_anchors(old=None, new=None):
    equations = {r["v4 equation"]: r for r in rows("equations.csv")}
    labels = {r["Label"]: r for r in rows("labels.csv")}
    for i, j, name in (("50", "J10", "shear-source"), ("52", "41", "bendK"),
                       ("54", "43", "dtau"), ("55", "44", "Kint"), ("56", "45", "deltax"),
                       ("62", "51", "bendH"), ("67", "56", "PhiCPhiH"), ("77", "66", "legendre"),
                       ("79", "68", "alignN"), ("81", "70", "aligndiff"), ("83", "72", "resN")):
        label = "eq:"+name
        for v, n in ((4, i), (5, j)):
            require(equations[i][f"v{v} labels"] == label and
                    equations[i][f"v{v} equation"] == labels[label][f"v{v} ref"] == n,
                    f"App. F reference {label}")
    endings = []
    for v, version, ids, source in [(4, "1.1.6", (157,), old), (5, "1.2.5", (184, 185, 186), new)]:
        claims = {r["key"]: r for r in rows("v"+version+"-claims.csv")}
        block = [claims[local(v, i)] for i in ids]
        first = int(block[0]["lines"].split("-")[0])
        last = int(block[-1]["lines"].split("-")[1])
        require(all(r["section"] == "App. F" and not r["equations"] for r in block)
                and block[0]["labels"] == "app:endpoints"
                and int(labels["app:endpoints"][f"v{v} label line"]) == first+1,
                "App. F unnumbered claims")
        if source:
            lines = (source / block[0]["file"]).read_text(encoding="utf-8").splitlines()
            body = " ".join(" ".join(lines[first-1:last]).split())
            require(r"\label{app:endpoints}" in body and r"\Phi_H=-\Phi_A" in body,
                    "App. F scalar assumptions")
            if v == 4:
                require(r"\ref{eq:shear-source}" in body, "Original density reference")
            else:
                require(r"\ref{eq:shear-source}" not in body and r"\ref{fig:halves}" in body
                        and r"$-\partial_b\Phi_A$ and $+\partial_b\Phi_H$" in body
                        and r"$-GMb/(b^2+z^2)^{3/2}$" in body
                        and r"-\frac{GM}{b}\left(1+\frac{z}{\sqrt{b^2+z^2}}\right)" in body,
                        "App. F signed profile")
            marker = "The unweighted $d$"
            require(marker in body and r"\ref{eq:deltax}" in body and r"\ref{eq:legendre}" in body,
                    "App. F endpoint and angular references")
            endings.append(body.split(marker)[1])
    if old and new:
        require(endings[0] == endings[1], "App. F final argument")


def point_mass_segments():
    """Signed derivatives and finite segments, including endpoints on the same side."""
    def segment(x, y, m, b):
        lo, r0, B0 = x
        hi, r1, B1 = y
        d = 2*(B1-B0)
        # First moment of the signed bending density and integral of accumulated direction.
        moment = 2*m*b*(1/r1-1/r0)
        dx = -2*m/b*(r1-r0-(hi-lo)*lo/r0)
        require(dx == hi*d-moment, "Remaining distance, including lower boundary")
        return d, dx

    gradients = segments = joins = 0
    for m, b in product((Q(-1), Q(0), Q(1, 100), Q(1, 50)), (Q(1, 2), Q(1), Q(7, 3))):
        # Parameterise points on R^2-z^2=b^2. Differentiate at fixed z or b, never fixed t.
        nodes = []
        for i in range(-4, 5):
            t = Q(i, 5)
            z, R = 2*b*t/(1-t*t), b*(1+t*t)/(1-t*t)
            require(R > 0 and R*R == b*b+z*z, "Ray radius")
            dbR, dzR = b/R, z/R
            dbA, dbH = m*dbR/R**2, -m*dbR/R**2
            dzB = -m/b*(R-z*dzR)/R**2
            require(-dbA == dbH == dzB == -m*b/R**3, "Signed transverse derivative")
            # One contribution integrated from the incoming asymptote.
            B = -m/b*(1+z/R)
            require(B == -m/b*(1+t)**2/(1+t*t), "Incoming normalisation")
            nodes.append((z, R, B))
            gradients += 1
        require(nodes[4][2] == -m/b and all(x[2]+y[2] == -2*m/b
                for x, y in zip(nodes, reversed(nodes))), "Halfway value and reflection")

        for x, y in combinations(nodes, 2):
            d, dx = segment(x, y, m, b)
            theta = dx/(y[0]-x[0])
            if m:
                require(0 < theta/d < 1 and (d < 0) == (m > 0), "Signed mean direction")
            else:
                require(d == dx == 0, "Zero mass")
            segments += 1
        for x, y, z in combinations(nodes, 3):
            d1, dx1 = segment(x, y, m, b)
            d2, dx2 = segment(y, z, m, b)
            d, dx = segment(x, z, m, b)
            carry = (z[0]-y[0])*d1
            require(d == d1+d2 and dx == dx1+dx2+carry, "Propagation across intermediate plane")
            require((dx == dx1+dx2) == (m == 0), "Omitted propagation control")
            joins += 1

    # Two identical lenses at mirrored distances on opposite sides of the same Born ray.
    # In units b=1, GM=1/100. Reversing transverse side reverses both signed components.
    m, b = Q(1, 100), Q(1)
    def point(z, R):
        require(R**2 == 1+z*z, "Mirror radius")
        return z, R, -m*(1+z/R)
    L, R = Q(3, 4), Q(4, 3)
    a, x = segment(point(-L, Q(5, 4)), point(R, Q(5, 3)), m, b)
    c, y = segment(point(-R, Q(5, 3)), point(L, Q(5, 4)), m, b)
    require(a == c == -14*m/5 and (x-y)/(L+R) == -2*m/5, "Zero bend with nonzero displacement")
    require((gradients, segments, joins) == (108, 432, 1008), "Point-mass cases")
    return gradients, segments, joins


def aligned_bending():
    # Differentiate Legendre polynomials in the power basis and eliminate the highest
    # degree successively. This avoids using the neighbour formula in the projection.
    polynomials = []
    for n in range(35):
        p = zonal(n)
        polynomials.append({n-2*j: x/sum(p) for j, x in enumerate(p)})
    projected = {}
    for n, poly in enumerate(polynomials[:-1]):
        deriv = [Q(0)]*(n+2)
        for j, c in poly.items():
            if j:
                deriv[j-1] += j*c
                deriv[j+1] -= j*c
        for l in range(n+1, -1, -1):
            value = deriv[l]/polynomials[l][l]
            projected[l, n] = value
            for j, c in polynomials[l].items():
                deriv[j] -= value*c
        require(not any(deriv), "Aligned polynomial expansion")
    count = 0
    for l in range(4, 33):
        plus, minus = Q((l+1)*(l+2), 2*l+3), Q(l*(l-1), 2*l-1)
        for n in range(34):
            target = {l-1: -minus, l+1: plus}.get(n, 0)
            require(projected.get((l, n), 0) == target, "Aligned neighbours")
        for A, C in ((1, -1), (1, 0), (1, 1), (-2, 3)):
            # The section term enters on the transport side.
            for left, right in ((1, 1), (-1, 1), (2, -3)):
                f = left*projected[l, l-1]+right*projected[l, l+1]
                residual = 1+Q(1, (2*l-1)*(2*l+3))
                split = ((plus+minus)*(right-left)+residual*(right+left))/2
                require(A*f-C*f == (A-C)*split, "Section sign and residual")
                count += 1
    return count


def appendix_g_anchors(old=None, new=None):
    labels = {r["Label"]: r for r in rows("labels.csv")}
    equations = {r["v4 equation"]: r for r in rows("equations.csv")}
    for i, j, name in (("18", "18", "de"), ("19", "19", "K"), ("20", "20", "liouville"),
                       ("36", "36", "master"), ("54", "43", "dtau"), ("55", "44", "Kint"),
                       ("56", "45", "deltax"), ("69", "58", "swap"), ("73", "62", "slot"),
                       ("75", "64", "relabel"), ("D1", "D1", "doppler"), ("D2", "D2", "aber")):
        label = "eq:"+name
        for v, n in ((4, i), (5, j)):
            require(equations[i][f"v{v} labels"] == label and
                    equations[i][f"v{v} equation"] == labels[label][f"v{v} ref"] == n,
                    f"App. G reference {label}")
    for v, ver, start, end, source in ((4, "1.1.6", 158, 164, old), (5, "1.2.5", 187, 192, new)):
        claims = {r["key"]: r for r in rows("v"+ver+"-claims.csv")}
        block = [claims[local(v, i)] for i in range(start, end+1)]
        first, last = int(block[0]["lines"].split("-")[0]), int(block[-1]["lines"].split("-")[1])
        require(all(r["section"] == "App. G" and not r["equations"] for r in block),
                "App. G is unnumbered")
        for label, ref, index in (("app:enumeration", "G", 0), ("tab:enumeration", "IV", v-4)):
            a, b = map(int, block[index]["lines"].split("-"))
            require(label in block[index]["labels"].split() and labels[label][f"v{v} ref"] == ref
                    and a <= int(labels[label][f"v{v} label line"]) <= b, label)
        if not source:
            continue
        lines = (source / block[0]["file"]).read_text(encoding="utf-8").splitlines()
        body = " ".join(" ".join(lines[first-1:last]).split())
        require(all(r"\label{"+name+"}" in body for name in ("app:enumeration", "tab:enumeration"))
                and r"\ref{eq:deltax}" in body and "nearly transverse" in body and
                "tight coupling" in body and "Born order" in body, "App. G scope")
        # Match the old 7 action rows and 3 qualifications to the new 6 rows and prose.
        if v == 4:
            table = body.split(r"\end{tabular}")[0]
            require(r"\ref{eq:master}" in body and "only its energy dependence survives" in body,
                    "Original background restriction")
        else:
            inc = block[1]["included_source"]
            require(inc == "tables/enumeration.tex" and r"\input{"+inc+"}" in body and
                    r"\bar f(x,E)" in body and r"\bar\tau=0" in body and
                    "energy and emission-time shifts need not" in body and
                    "separately ordered Thomson terms" in body and
                    r"acting on $\tau^{(1)}$ is $O(\ep^3)$" in body, "Revised map scope")
            table = (source / inc).read_text(encoding="utf-8")
        entries = table.split(r"\colrule")
        require(len(entries) == 3, "Tab. IV separators")
        actions = entries[1]+entries[2] if v == 4 else entries[1]
        items = [[col.strip() for col in row.split("&")]
                 for row in actions.split(r"\\") if row.strip()]
        names = [r"\delta x_\perp", r"\delta x_\parallel", r"\delta e_\perp|_E",
                 r"\delta E/E", r"v_{R\perp}", r"v_R\!\cdot\!e"]
        orders = [r"$\ep^2\ell$" if i in (0, 4) else r"$\ep^2\ell^0$" for i in range(6)]
        if v == 4:
            require(len(items) == 10 and all(len(row) == 5 for row in items)
                    and "secondaries" in items[1][1] and r"\chi'" in items[1][3]
                    and [row[0] for row in items[7:]] ==
                    ["any of the nine", "the source of $K^a$", r"three $O(\ep)$ factors"],
                    "Original Tab. IV")
            counts = ("2", "again", "1", "2", "1", "2", "1")
            earlier = [f"${n}$"+r" \ ("+c+")" for n, c in zip(names[:1]+names, counts, strict=True)]
            require([row[0] for row in items[:7]] == earlier and
                    [row[2] for row in items[:7]] == orders[:1]+orders and
                    [row[4] for row in items] == ["C2.5", "C2.5", "C1.5", "C2.2, C6.1", "C2.2",
                                                 "C1.5, C6.1", "C1.5", "C5.1", "C2.2", "C0.1"],
                    "Original counts, orders and convention references")
        else:
            operands = [r"$\nabla_{\!\perp}\tau$ at the source", r"$\partial\tau_E/\partial\chi$",
                        r"$\partial_e\tau_E$", r"$E\partial f^{(1)}/\partial E$ before energy integration",
                        r"$\partial_e\tau$ at $R$", r"$\tau$ at $R$"]
            expected = [[f"${n}$", str(c), a, o]
                        for n, c, a, o in zip(names, (2, 1, 2, 1, 2, 1), operands, orders, strict=True)]
            require(items == expected and r"\textbf{Total} & \textbf{9}" in table, "Revised Tab. IV")


def map_orders():
    # Extract coefficients by symmetric interpolation through degree five.
    def quadratic(f):
        return Q(16*(f(1)+f(-1)-2*f(0))-(f(2)+f(-2)-2*f(0)), 24)

    def dot(x, y):
        return sum(a*b for a, b in zip(x, y, strict=True))

    backgrounds = maps = 0
    for a, b, c, d in product((-1, 0, 2), repeat=4):
        # Background at (time, energy) = (1, 3), first shift (a,b), second (c,d).
        def signal(t):
            u, e = 1+t*a+t*t*c, 3+t*b+t*t*d
            return u*u+3*u*e+2*e*e
        require(quadratic(signal) == 11*c+15*d+a*a+3*a*b+2*b*b, "Background Hessian")
        backgrounds += 1

    # A polynomial chart with two possible screen cancellations. Distinct source
    # distances use the same two indices. A second path shift drops out at order two.
    for m, s, r, b, d in product((2, 4, 8, 16), (2, 4), (0, 1, 2, 3, 4, 5), (-2, 2), (-2, 2)):
        n = m*m
        eff = Q(max(s-r, 0), s)
        v = (-eff, 2*eff, 1, -1, 2, 1, 1, -2, -1)
        slope = b+2*d  # local great-circle sine terms at the origin
        require(abs(slope) <= 6 and (abs(slope) == 6) == (b == d), "Intrinsic bound")
        # A slope m is sublinear in n but exceeds every fixed bound eventually.
        require(Q(m, n) == Q(1, m) < 1 and m > 1, "Radial control")
        for radial in (1, m, n):
            g = (n, -n, radial, slope, -slope, -4, n, -n, 2)
            for w in ((0,)*9, (2, 1, 3, -4, 0, 2, -1, 1, -2)):
                def signal(t):
                    x = tuple(t*y+t*t*z for y, z in zip(v, w, strict=True))
                    return t*(dot(g, x)+x[0]*x[8])+7*t*t
                screen = 3*n*min(Q(r, s), 1)
                rest = quadratic(signal)-7-screen
                require(rest == radial-3*slope-6, "Nine-axis split")
                require(abs(rest) <= radial+3*6+4+2, "Five-axis bound")
                require((screen == 0) == (r == 0), "Opposite screen terms")
                maps += 1
    return backgrounds, maps


def spectral_response():
    # f_n(E) = exp(-E) sin(n(E-1)). Compare moments of its two derivative
    # terms separately to the integrated result. At E=1 the slope is n/e.
    oscillatory = cutoffs = 0
    for n in (1, 2, 4, 8, 16, 32, 64, 128):
        def moment(p):
            return factorial(p)*complex(cos(n), -sin(n))/(1-1j*n)**(p+1)
        j = moment(4)
        require(abs(n*j.real-j.imag+4*moment(3).imag) < 1e-13, "Energy integration sign")
        require(abs(moment(3)) <= 6/n**4 and n*exp(-1) > n/3, "Spectral vs integrated slope")
        oscillatory += 1
    # Finite cutoffs, f(E)=E^p. Dropping the surface term gives a wrong answer.
    for p, lo, hi in product(range(5), (0, 1), (2, 3, 4)):
        surface = hi**(p+4)-lo**(p+4)
        brightness = Q(surface, p+4)
        require(p*brightness == surface-4*brightness != -4*brightness, "Finite energy boundary")
        cutoffs += 1
    return oscillatory, cutoffs


def receiver_labels():
    # Exact inverse boost at fixed new direction (0,0,1). The old sky is
    # 1+τ=2+n(x-2y). Include variation of the reference scale separately.
    cases = 0
    values = (-1, 0, 1)
    for a, b, d, rho, rank in product(values, values, values, values, (1, 16)):
        def sample(t):
            gamma = (1-t*t*(a*a+b*b+d*d))**(-0.5)
            denominator = gamma*(1+t*d)
            u = t*(gamma+gamma*gamma*t*d/(1+gamma))/denominator
            return (1+rho*t)*(2+rank*(a-2*b)*u)/denominator
        step = 1e-12j
        derivative = sample(step).imag/step.imag
        require(abs(derivative-(2*(rho-d)+rank*(a-2*b))) < 1e-11, "Fixed label sign")
        cases += 1
    return cases


def screen_curl():
    # Signed angular curl on the (y,z) screen about +x. Evaluate the full
    # projected Born displacement before differentiating. See Dai (2014),
    # Eq. (5), and the explicit source and direction conventions in AUDIT.md.
    scalar = tensor = 0
    for s, p, amplitude in product((1, 2, 3), range(6), (-1, 1)):
        def deflection(u, v, wave):
            x = (1-u*u-v*v)**0.5
            # h_xy = H(time-z), H(q) = amplitude*q^p. Include the local tetrad.
            obs = amplitude if wave and p == 0 else 0
            ax, ay, az = obs*u/2, obs*x/2, 0
            # Boole quadrature is exact through degree five in radius.
            for j, w in enumerate((7, 32, 12, 32, 7)):
                r, weight = j*s/4, w/90
                if wave:
                    q = -r*(1+v)
                    h = amplitude*q**p
                    dh = amplitude*p*q**(p-1) if p else 0
                    ax -= weight*h*u
                    ay -= weight*h*x
                    az -= weight*(s-r)*x*u*dh
                else:
                    # Scalar potential amplitude*(y z + x y + z²) times a radial window.
                    scale = -weight*(s-r)*amplitude*r*(1+p*r*r)
                    ax += scale*u
                    ay += scale*(v+x)
                    az += scale*(u+2*v)
            along = ax*x+ay*u+az*v
            return ay-u*along, az-v*along

        def curl(wave):
            t = 1e-15j
            return (deflection(t, 0, wave)[1]-deflection(0, t, wave)[0]).imag/t.imag

        require(abs(curl(False)) < 1e-11, "Scalar Born curl")
        expected = amplitude*((-s)**p-0**p)
        require(abs(curl(True)-expected) < 1e-10, "Tensor Born curl")
        scalar += 1
        tensor += 1
    return scalar, tensor


def appendix_h_anchors(old=None, new=None):
    equations = {r["v5 equation"]: r for r in rows("equations.csv")}
    labels = {r["Label"]: r for r in rows("labels.csv")}
    claims = {r["key"]: r for r in rows("v1.2.5-claims.csv")}
    for n, i, suffix in [(1, 193, "potential"), (2, 194, "efficiency"), (3, 195, "ratio"),
                         (4, 197, "difference"), (5, 199, "order")]:
        ref, label = f"H{n}", "eq:sd-"+suffix
        eq, obs = equations[ref], claims[local(5, i)]
        a, b = map(int, obs["lines"].split("-"))
        require(not eq["v4 equation"] and eq["v5 labels"] == label and label in obs["labels"].split()
                and obs["equations"] == labels[label]["v5 ref"] == ref
                and a <= int(eq["v5 opening line"]) < int(labels[label]["v5 label line"]) <= b, label)
    require(equations["75"]["v4 equation"] == "87" and labels["eq:psi"]["v5 ref"] == "75"
            and labels["app:source-distance"]["v5 ref"] == "H", "Potential antecedent")
    if old:
        lines = (old / "FrameCovariantCMBR-v1.tex").read_text(encoding="utf-8").splitlines()
        for i, j, term in [(1565, 1580, r"\label{eq:deltax}"), (1581, 1604, r"2-\chi_s/\chi_*"),
                           (1803, 1822, r"\label{eq:swap}"), (1901, 1918, "separate efficiency"),
                           (2323, 2344, r"\label{eq:psi}"), (2980, 2990, "each with its own efficiency")]:
            require(term in " ".join(lines[i-1:j]).lower(), f"App. H antecedent at {i}")
    if not new:
        return
    lines = (new / "FrameCovariantCMBR-v1.tex").read_text(encoding="utf-8").splitlines()
    for i, terms in enumerate([
            (r"-\int_0^{\chi_s}", r"\frac1\chi-\frac1{\chi_s}", r"\Phi_A-\Phi_H"),
            (r"1-\chi/\chi_s", r"0\leq\chi\leq\chi_s", r"0,&\chi>\chi_s"),
            (r"0\leq\chi<\chi_s", r"\frac{\chi_s(\chi_*-\chi)}{\chi_*(\chi_s-\chi)}"),
            (r"\chi=\chi_s/2", r"\footnote", r"\dd\chi}=2-x", r"\dd\chi}=3-2x",
             r"\chiW(\chi;\chi_*)", r"\chiW(\chi;\chi_s)", "Neitherratio"),
            (r"-\left(\frac1{\chi_s}-\frac1{\chi_*}\right)\int_0^{\chi_s}F",
             r"-\int_{\chi_s}^{\chi_*}\left(\frac1\chi-\frac1{\chi_*}\right)F"),
            ("neednotbeconstant", "correlationswiththesecondary"),
            (r"\mathcalR_{\chi_s}S", r"\neq\mathcalR_{\chi_*}\int", r"+\bm\alpha"),
            ("thinlast-scattering", "neednothold")], 193):
        obs = claims[local(5, i)]
        a, b = map(int, obs["lines"].split("-"))
        body = "".join("".join(lines[a-1:b]).split())
        require(obs["section"] == "App. H" and all(t in body for t in terms)
                and all(r"\label{"+x+"}" in body for x in obs["labels"].split()), f"Source V5-{i}")


def foreground():
    def weight(r, s):
        return (s-r)/s if 0 <= r <= s else Q(0)

    def ratio(r, s, b):
        require(0 <= r < s <= b, "Outside common foreground")
        return weight(r, b)/weight(r, s)

    def integral(s, t, p):
        # Simpson is exact for the two polynomial moments on [0,s].
        def f(r):
            return r**p*weight(r, t)
        return s*(f(Q(0))+4*f(s/2)+f(s))/6

    count = 0
    for b, x in product((Q(1, 3), Q(1), Q(8)), (Q(1, 20), Q(1, 5), Q(1, 2), Q(4, 5), Q(99, 100), Q(1))):
        s = x*b
        require(weight(0, s) == 1 and weight(s, s) == weight(s+b, s) == 0, "Endpoints")
        require(weight((s+b)/2, s) == 0 and (weight((s+b)/2, b) > 0) == (s < b), "Tail")
        try:
            ratio(s, s, b)
        except ValueError:
            pass
        else:
            raise ValueError("Ratio on the diagonal")
        for k in range(16):
            r = s*(1-Q(1, 2**k))
            q = ratio(r, s, b)
            require(q == s*(b-r)/(b*(s-r)) == x+(1-x)*2**k, "Approach to the source")
            require(s/4-r*weight(r, s) == (r-s/2)**2/s, "Peak")
            if r:
                require(r*(1/r-1/s) == weight(r, s), "Angular derivative")
            count += 1
        require(integral(s, s, 0) == s/2 and integral(s, s, 1) == s*s/6 and
                integral(s, b, 0)/integral(s, s, 0) == ratio(s/2, s, b) == 2-x and
                integral(s, b, 1)/integral(s, s, 1) == 3-2*x, "Foreground moments")
    return count


def potential_split():
    # Signed monomials F = c r^p. Integrate the unsplit expression at a common cutoff.
    def primitive(t, r, p):
        return (r**p/p if p else log(r))-r**(p+1)/(t*(p+1))

    count = 0
    for b, x, c, p in product((Q(1), Q(7, 2)), (Q(1, 5), Q(1, 2), Q(4, 5), Q(1)),
                              (Q(-2), Q(3)), range(6)):
        s = x*b
        delta = 1/s-1/b
        tail = -c*(primitive(b, b, p)-primitive(b, s, p))
        limit = -c*delta*s**(p+1)/(p+1)+tail
        exact = -c*((b**p-s**p)/(p*(p+1)) if p else log(b/s))
        require(abs(limit-exact) < 1e-13 and (limit == 0) == (s == b), "Split sign and support")
        for k in (1, 4, 12, 30):
            eps = s/2**k
            def psi(t):
                return -c*(primitive(t, t, p)-primitive(t, eps, p))
            error = psi(b)-psi(s)-limit
            expected = c*delta*eps**(p+1)/(p+1)
            require(error == expected if p else abs(error-expected) < 1e-13, "Common cutoff")
            count += 1
    return count


def source_triangle():
    # w(s)=s^q, F(s,r)=r^p. Compare the iterated polynomial primitives.
    count = 0
    for b, p, q in product((Q(1, 2), Q(1), Q(3)), range(5), range(1, 5)):
        def moment(n):
            return b**(n+1)/(n+1)
        inner_first = moment(p+q+1)/((p+1)*(p+2))
        outer_first = ((b**(q+1)*moment(p)-moment(p+q+1))/(q+1)
                       -(b**q*moment(p+1)-moment(p+q+1))/q)
        require(inner_first == outer_first, "Triangle exchange")
        replaced = moment(p+q+1)/(p+1)-moment(p+q+2)/(b*(p+2))
        require(replaced > inner_first, "Common distance changes even the foreground")
        count += 1
    return count


def source_remapping():
    # F=u r² θ²/2. Compute the gradient by a symmetric difference, exact for a quadratic.
    count = 0
    for u, theta, b in product(map(Q, (-2, 0, 1, 3)), map(Q, (-3, 0, 2)), (Q(1, 2), Q(1), Q(3))):
        def psi(t, y):
            # r² K_t vanishes at both endpoints and Simpson is exact.
            return -t*4*(1/(t/2)-1/t)*u*(t/2)**2*y*y/12

        def alpha(t):
            return (psi(t, theta+1)-psi(t, theta-1))/2
        require(alpha(b) == -u*b*b*theta/6, "Deflection sign")
        common = b*(theta+alpha(b))
        individual = b*(theta+4*(theta+alpha(b/2))+theta+alpha(b))/6
        require(individual-common == u*theta*b**3/9 and
                (individual == common) == (u*theta == 0), "Order of operations")
        for x in (Q(1, 5), Q(1, 2), Q(4, 5), Q(1)):
            s = x*b
            # An atom at s and another at b, followed by a uniform slab on [s,b].
            first = 2*(theta+alpha(s))-(theta+alpha(b))
            require(first-(theta+alpha(b)) == u*theta*(b*b-s*s)/3, "Two planes")
            mean = (alpha(s)+4*alpha((s+b)/2)+alpha(b))/6
            require(abs(mean-alpha(b)) <= abs(u*theta)*b*(b-s)/3, "Finite width")
            count += 1
    # F=u r θ gives α_t=−ut/2. Compare squared Fourier amplitudes for a fixed lens.
    for u, B in product((0, 1, 2), (-2, -1, 0, 1, 2)):
        z = lambda t: complex(cos(u*t/2), -sin(u*t/2))
        excess = abs((1+B)*z(2))**2-abs(z(1)+B*z(2))**2
        require(abs(excess-2*B*(1-cos(u/2))) < 1e-13 and
                ((abs(excess) < 1e-13) if u*B == 0 else excess*B > 0), "Power sign")
    return count


def appendix_i_anchors(old=None, new=None):
    labels = {r["Label"]: r for r in rows("labels.csv")}
    equations = {r["v5 equation"]: r for r in rows("equations.csv")}
    claims = {r["key"]: r for r in rows("v1.2.5-claims.csv")}
    require(labels["app:threading-equivalence"]["v5 ref"] == "I", "Missing App. I")
    for j, suffix in enumerate(("affine", "normalised", "doppler-rate", "bolometric", "commutator",
                                "horizontal-screen", "horizontal", "direction-transport", "redshift", "pstf")):
        ref, label = f"I{j+1}", "eq:thread-"+suffix
        eq = equations[ref]
        obs = claims[local(5, (201, 203, 204, 205, 206, 208, 209, 210, 211, 212)[j])]
        a, b = map(int, obs["lines"].split("-"))
        require(not eq["v4 equation"] and eq["v5 labels"] == label and label in obs["labels"].split()
                and obs["equations"] == labels[label]["v5 ref"] == ref
                and a <= int(eq["v5 opening line"]) < int(labels[label]["v5 label line"]) <= b, label)
    for v4, v5, name in (("9", "9", "dK"), ("10", "10", "twoframes"), ("17", "17", "dE"),
                         ("20", "20", "liouville"), ("26", "26", "abersplit"), ("73", "62", "slot"),
                         ("74", "63", "slotmult"), ("75", "64", "relabel"), ("D5", "D5", "dK-again")):
        eq = equations[v5]
        require(eq["v4 equation"] == v4 and eq["v4 labels"] == eq["v5 labels"] == "eq:"+name, name)
    if old:
        lines = (old / "FrameCovariantCMBR-v1.tex").read_text(encoding="utf-8").splitlines()
        for a, b, term in [(414, 428, "one equation"), (1471, 1507, "chain rule"),
                           (2070, 2089, "either threading"), (2090, 2104, "measure"),
                           (2104, 2118, "fixed physical"), (2818, 2828, r"-EH"),
                           (2829, 2845, "difference between the two projectors")]:
            require(term in " ".join(" ".join(lines[a-1:b]).split()), f"App. I antecedent {a}")
    if not new:
        return
    lines = (new / "FrameCovariantCMBR-v1.tex").read_text(encoding="utf-8").splitlines()
    for i, terms in enumerate([
            (r"(q_N^{-1}\circq_C)^*", r"\mathcalX_C\mathcalU_{CN}=\mathcalU_{CN}\mathcalX_N"),
            ("transversetothecharacteristics", "samephysicalobserver", "distinctobservers"),
            (r"\mathcalD^{-1}\mathcalU_{CN}\mathcalL_N", r"E_{\!_C}/E_{\!_N}"),
            (r"-\mathcalZ_C+\mathcalD^{-1}\mathcalU_0\mathcalZ_N", "energy-independent"),
            (r"E^4f", r"\mathcalD^4\mathcalU_0\Pi_N", r"=\mathcalD^3\mathcalU_0"),
            (r"AB-BA", r"[g-4w,\mathcalH_N]+w\mathcalH_N"),
            (r"\mathcalS_i-K_", r"(\mathcalF^{-1})^*", r"X_N^a=\mathcalDX_C^a"),
            (r"\nabla_Xe^a=Hu^a", r"\nabla_XX^a=HX^a", r"-P^a{}_b\nabla_Xv^b-Hv_\perp^a"),
            (r"\mathcalD\mathcalS_C-\DeltaK_", r"+Hv_\perp^a"),
            (r"\mathcalF_*\mathcalT_N=\mathcalD\mathcalT_C", r"O(\ep^2)"),
            (r"=\ddw/\ddt+Hw", "atfixedrank", "lowranks"),
            (r"=-(\ell-1)", r"\frac{(\ell+1)(\ell+2)}{2\ell+3}", "Newtonianinput"),
            (r"-(\ell+3)", r"(\ell+1)(\ell-2)/(2\ell+3)", "directionalmean", "truncated")], 201):
        obs = claims[local(5, i)]
        a, b = map(int, obs["lines"].split("-"))
        body = "".join("".join(lines[a-1:b]).split())
        require(obs["section"] == "App. I" and all(t in body for t in terms)
                and all(r"\label{"+x+"}" in body for x in obs["labels"].split()), f"Source V5-{i}")
    require("evaluated in the Newtonian threading" in " ".join(lines[1436:1452]), "Dipole input")


def shell_transport():
    # Minkowski rays along x with direction cosine mu. q is exp(rapidity).
    # Keep the rapidity derivatives independent of its value at the event.
    count = 0
    for q, mu, energy, (bt, bx) in product((Q(1, 2), Q(1), Q(3, 2), Q(3)),
            (Q(-1), Q(-2, 3), Q(0), Q(3, 5), Q(1)), (Q(1, 3), Q(2)),
            ((0, 0), (1, 0), (0, -2), (2, 3))):
        c, s = (q+1/q)/2, (q-1/q)/2
        D, a = c-mu*s, bt+mu*bx
        y, E = (mu*c-s)/D, D*energy
        B = c+y*s
        require(D > 0 and E*B == energy and (y*c+s)/B == mu, "Positive shell inverse")
        # Differentiate the inverse chart along the C ray, per unit N time.
        dy, dE = -(1-y*y)*a, -y*a*E
        dB = (s+y*c)*a+s*dy
        dn = (c+y*s)*a+c*dy
        dmu = (dn-mu*dB)/B
        den = dE*B+E*dB
        require(dmu == den == 0, "Constant momentum on the ray")
        # Test f=t+2x+mu²+E³, and the collisionless invariant x-mu*t.
        lhs = energy*(1+2*mu+2*mu*dmu+3*energy**2*den)
        rhs = energy*(1+2*mu)
        require(lhs == rhs != 0 and lhs/E == (rhs/energy)/D, "Affine and normalised residual")
        require((lhs/E == rhs/energy) == (D == 1), "Missing normalisation")
        for t in (Q(-1), Q(0), Q(2)):
            x = Q(3, 5)+mu*t
            require(x-t*(y*c+s)/B == Q(3, 5) and mu-(mu+t*dmu) == 0, "Incoming plane")
            require(x-t*mu+1 != Q(3, 5), "Unequal incoming data remain unequal")
        # A ray x=3/5+mu*t hits t=x exactly once except at mu=1.
        if mu == 1:
            require(all(t != Q(3, 5)+mu*t for t in (-1, 0, 1)), "Parallel ray")
        else:
            hit = Q(3, 5)/(1-mu)
            require(hit == Q(3, 5)+mu*hit, "Transverse intersection")
        Z = -dE/(D*E)
        dD = (s-mu*c)*a
        require(dD/D**2 == -Z, "Log rate in C time")
        # Moment of f=A exp(-E_N) with A=3+t+2x+mu² at t=x=0.
        A, dA = 3+mu**2, 1+2*mu+2*mu*dmu
        moment = 6*A/B**4
        derivative = 6*(dA/B**4-4*A*dB/B**5)/D
        residual = derivative+4*Z*moment
        require(moment == D**4*6*A and residual == D**3*6*(1+2*mu), "Bolometric transport")
        require((residual == D**4*6*(1+2*mu)) == (D == 1), "Power control")
        count += 1
    return count


def commutator_variation():
    # At fixed C label y, evaluate H_C on a local jet f with derivatives ft, fx, fy.
    count = reverse = omitted = 0
    for y, v, vt, vx in product((-.8, -.3, 0., .4, .9), (-1., 0., .75), (0., 1.), (-2., 0., 1.)):
        f, ft, fx, fy = 2+y*y, 1., 3., 2*y
        def operator(t):
            c, s = (exp(t*v)+exp(-t*v))/2, (exp(t*v)-exp(-t*v))/2
            B = c+y*s
            mu = (y*c+s)/B
            a = t*(vt+mu*vx)
            return B*(ft+mu*fx-a*(1-y*y)*fy+4*y*a*f)
        h = .0005
        actual = (operator(-2*h)-8*operator(-h)+8*operator(h)-operator(2*h))/(12*h)
        # [g-4w,H_N]f computed by composing both operators before subtraction.
        a = vt+y*vx
        left = v*(1-y*y)*fx-4*v*y*(ft+y*fx)
        right = a*((1-y*y)*fy-4*y*f)-4*v*y*(ft+y*fx)
        comm, normal = left-right, v*y*(ft+y*fx)
        require(abs(actual-comm-normal) < 1e-9, "Commutator variation")
        reverse += abs(actual+comm-normal) > 1e-7
        omitted += abs(actual-comm) > 1e-7
        count += 1
    require(reverse and omitted, "Insensitive commutator checks")
    return count, reverse, omitted


def lift_variation():
    # Minkowski components in an orthonormal frame at the event. X=(1,1,0,0).
    # The horizontal base data are FLRW. dv is the spatial part of ∇_X v.
    def dot(x, y):
        return -x[0]*y[0]+sum(a*b for a, b in zip(x[1:], y[1:]))
    def add(*terms):
        return tuple(sum(a*x[i] for a, x in terms) for i in range(4))
    X = (1, 1, 0, 0)
    count = missed = 0
    for H, v, dv, k in product((0., .5, 2.), ((0, 0, 0), (1, 0, 0), (0, 1, -1), (1, -1, 2)),
            ((0, 0, 0), (1, 0, 0), (0, 2, -1), (-2, 1, 3)), ((0, 0), (1, -2))):
        def values(t):
            raw = (1, *(t*x for x in v))
            gamma = (-dot(raw, raw))**(-.5)
            U = add((gamma, raw))
            d_raw = (t*H*v[0], H+t*dv[0], t*dv[1], t*dv[2])
            dU = add((gamma, d_raw), (gamma**3*dot(raw, d_raw), raw))
            D = -dot(X, U)
            # ∇_X X=HX. First lift horizontally, then add the pushed vertical tangent.
            def lift(dX):
                dD = -dot(dX, U)-dot(X, dU)
                de = add((1/D, dX), (-dD/D**2, X), (-1, dU))
                return add((1, de), (dot(U, de), U))
            horizontal = lift(add((H, X)))
            full = lift((H, H, -t*k[0], -t*k[1]))
            Z = dot(X, dU)/D**2
            return horizontal[2:]+full[2:]+(Z,)
        h = 1e-5
        actual = [(x-y)/(2*h) for x, y in zip(values(h), values(-h))]
        shift = [dv[i]+H*v[i] for i in (1, 2)]
        target = [-a for a in shift]+[-a-b for a, b in zip(shift, k)]+[dv[0]+H*v[0]]
        require(max(abs(a-b) for a, b in zip(actual, target)) < 2e-8, "Lift and redshift signs")
        missed += any(abs(actual[i]+dv[i+1]) > 1e-7 for i in range(2))
        count += 1
    require(missed == 32, "Fixed projector control")
    return count


def neighbouring_modes():
    # Monic zonal PSTF polynomials. Decompose by descending polynomial degree.
    p = [[Q(1)], [Q(0), Q(1)]]
    for m in range(1, 17):
        p.append([x-Q(m*m, 4*m*m-1)*y for x, y in
                  zip([Q(0)]+p[m], p[m-1]+[Q(0), Q(0)])])
    count = 0
    for a, d in ((1, 0), (0, 1), (-4, 1)):
        for m in range(17):
            result = [Q(0)]*(m+2)
            for j, c in enumerate(p[m]):
                result[j+1] += (a-d*j)*c
                if j:
                    result[j-1] += d*j*c
            for l in range(m+1, -1, -1):
                coeff = result[l]
                # Contraction of the zonal rank m tensor carries m/(2m-1).
                expect = (a-d*(l-1) if m == l-1 else
                          Q((a+d*(l+2))*(l+1), 2*l+3)*Q(m, 2*m-1) if m == l+1 else 0)
                require(coeff == expect, f"Neighbour {m} to {l}")
                if m == 3 and l == 2:
                    require((coeff == 0) == (a == -4), "Upper quadrupole cancellation")
                if d and m == 4 and l == 3:
                    require(coeff != 0, "Cutoff loses the upper mode")
                if m == 1 and l == 2 and a == 0:
                    require(-coeff == 1 and p[2] == [Q(-1, 3), 0, 1], "Input dipole shift")
                for j, c in enumerate(p[l]):
                    result[j] -= coeff*c
                count += 1
    return count


def comparison_totals(records):
    # A revised observation can have both reused evidence and a missing implication.
    by_key = {local(5, n): set() for n in range(1, 230)}
    groups = {(r["v4"], r["v5"], r["classification"]): r["status"] for r in records}
    for (_, b, _), status in groups.items():
        if b != "-":
            by_key[b].add(status)
    pending = {b for b, states in by_key.items() if states & {"open", "conditional"}}
    context = {b for b, states in by_key.items() if states == {"context"}}
    supported = {b for b, states in by_key.items() if "within scope" in states and b not in pending}
    require(pending | context | supported == set(by_key), "Unclassified observation")
    require(Counter(groups.values()) == {"within scope": 225, "conditional": 49, "open": 97, "context": 33}
            and (len(pending), len(supported), len(context)) == (127, 100, 2), "Audit totals")
    require(sum(r["status"] in ("conditional", "open") for r in records) == 232,
            "Missing open or conditional evidence")
    originals = {(r["v4"], r["declaration"]) for r in records if r["declaration"] != "-"
                 and not r["role"].startswith("reference/")}
    groups = rows("v1.1.6-groups.csv")
    require(len(groups) == 26 and all((r["key"], r["witness"]) in originals for r in groups),
            "Missing representative of a claim-group relation")
    return len(supported), len(pending), len(context)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", type=Path, help="Extracted v1.2.5 manuscript directory")
    parser.add_argument("--source-v4", type=Path, help="Extracted v1.1.6 directory for comparison with --source")
    args = parser.parse_args()
    if args.source_v4:
        if not args.source:
            parser.error("--source-v4 requires --source")
        table_changes(args.source_v4, args.source)
    appendix_c_anchors()
    appendix_d_anchors(args.source_v4, args.source)
    appendix_e_anchors(args.source_v4, args.source)
    appendix_f_anchors(args.source_v4, args.source)
    appendix_g_anchors(args.source_v4, args.source)
    appendix_h_anchors(args.source_v4, args.source)
    appendix_i_anchors(args.source_v4, args.source)
    variations, reversed_sign, omitted_term = commutator_variation()
    backgrounds, maps = map_orders()
    spectra, cutoffs = spectral_response()
    scalar, tensor = screen_curl()
    gradients, segments, joins = point_mass_segments()
    triples, waves, slices = tensor_geometry()
    tilts, nonlinear, missed = finite_tilts()
    delta = band_checks()
    shear_placements()
    pairs, traces = full_sphere()
    if args.source:
        figures(args.source)
        frame_figure(args.source)
    power_anchors()
    frame_anchors()
    lensing_anchors()
    anchors()
    weak_anchors()
    projection()
    ledger = rows("coverage.csv")
    n, m = check(ledger)
    supported, pending, context = comparison_totals(ledger)
    print(f"PASS: 164 old and 229 revised observations ({supported} with scoped evidence only or with context, "
          f"{pending} with gaps, {context} context only).")
    q, nonzero = quadrupole()
    print(f"PASS: {n} comparisons, {m} declaration links, 357 distinct exports, "
          f"12 tilt cases, 12 transport cases, {controls()} source-plane cases, "
          f"24 projections, {divergence()} plane-wave checks, {q} quadrupole tests "
          f"({nonzero} nonzero), {spectral()} spectral integrals, {mean_rate()} mean rates, "
          f"{scattering()} scattering projections, {aligned_limits()} aligned pairs and "
          f"{growth()} growth derivatives, {lensing()} endpoint integrals and "
          f"{adjacent_power()} adjacent-mode projections, {frame_modes()} frame projections, "
          f"{frame_quadrupole()} dipole substitutions and {frame_residuals()} signed residuals, "
          f"{gaussian_products()} Gaussian products, {gaussian_spectra()} spectral checks and "
          f"{lens_maps()} phase and deformation cases, {discussion_projection()} angular and "
          f"boost projections, {discussion_endpoints()} inverse boosts and "
          f"{discussion_integral()} endpoint integrals, {phase_conversion()} streaming comparisons, "
          f"{constant_curvature()} curvature checks, {pairs} sphere pairings, "
          f"{traces} trace tests and 32 shear counts, 25 band comparisons "
          f"(maximum change {delta:.3g}), two widths and two variance cutoffs, "
          f"{tilts} finite tilts ({nonlinear} nonlinear corrections, {missed} fixed-projector omissions), "
          f"{triples} third derivatives, {waves} tensor modes and {slices} tensor slice tests, "
          f"{gradients} signed derivatives, {segments} finite segments, {joins} ray joins "
          f"and {aligned_bending()} aligned bending tests, "
          f"{maps} map variations, {backgrounds} background paths, {spectra} spectra, "
          f"{cutoffs} energy cutoffs, {receiver_labels()} receiver boosts and "
          f"{scalar} scalar and {tensor} tensor curl tests, "
          f"{foreground()} foreground cases, {potential_split()} cutoff comparisons, "
          f"{source_triangle()} triangle integrals, {source_remapping()} plane and slab tests and 15 Fourier power comparisons, "
          f"{shell_transport()} shell and brightness cases, {variations} commutators "
          f"({reversed_sign} reversed signs, {omitted_term} omitted normalisations detected), "
          f"{lift_variation()} lift tests and {neighbouring_modes()} angular coefficients.")
