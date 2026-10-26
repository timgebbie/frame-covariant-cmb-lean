import Mathlib.Tactic

/-! UNCOMPILED DRAFT. L is the polynomial variable. C0, C1, C2 are arbitrary
real Taylor data. This defines neither an actual spectrum nor circle measure. -/
namespace CMBLean
open Polynomial

noncomputable def kernel (l mu : ℝ) : Polynomial ℝ :=
  C (l^2 * mu^2) * X^2 - C (2*l*mu) * X^3 + X^4

noncomputable def taylor (l mu c0 c1 c2 : ℝ) : Polynomial ℝ :=
  C c0 - C (mu*c1) * X +
    C ((1-mu^2)*c1/(2*l) + mu^2*c2/2) * X^2

theorem quartic_coefficient (l mu c0 c1 c2 : ℝ) (hl : l ≠ 0) :
    ((kernel l mu) * (taylor l mu c0 c1 c2)).coeff 4 =
      c0 + (5*l*c1/2)*mu^2 + (l^2*c2/2-l*c1/2)*mu^4 := by
  rw [Polynomial.coeff_mul]
  have h : Finset.antidiagonal 4 = {(0, 4), (1, 3), (2, 2), (3, 1), (4, 0)} := by decide
  rw [h]
  simp only [kernel, taylor, Polynomial.coeff_add, Polynomial.coeff_sub,
    Polynomial.coeff_C_mul, Polynomial.coeff_X_pow, Polynomial.coeff_X, Polynomial.coeff_C]
  norm_num
  field_simp [hl]
  <;> ring

/-- The two moments are hypotheses, not a proved circle-average calculation. -/
theorem quartic_moment_substitution (l c0 c1 c2 m2 m4 : ℝ)
    (h2 : m2 = 1/2) (h4 : m4 = 3/8) :
    c0 + (5*l*c1/2)*m2 + (l^2*c2/2-l*c1/2)*m4 =
      c0 + (17/16)*l*c1 + (3/16)*l^2*c2 := by
  rw [h2, h4]
  ring

end CMBLean
