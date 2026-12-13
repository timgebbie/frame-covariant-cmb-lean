import CMBLean.Quartic
import Mathlib.Analysis.SpecialFunctions.Integrals
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-! Angular averages of the retained terms in Appendix C. The integration
variable is the polar angle, with μ = cos θ. No radial limit is taken. -/
noncomputable section
open MeasureTheory Polynomial
open scoped Real Topology

namespace CMBLean

def circleMean (f : ℝ → ℝ) : ℝ :=
  (∫ θ in (0 : ℝ)..(2 * π), f (Real.cos θ)) / (2 * π)

def circleMoment (n : ℕ) : ℝ := circleMean (fun u => u ^ n)

theorem circle_mean_const (a : ℝ) : circleMean (fun _ => a) = a := by
  unfold circleMean
  rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul]
  field_simp [Real.pi_ne_zero]

theorem circle_moment_step (n : ℕ) :
    circleMoment (n + 2) = ((n : ℝ) + 1) / (n + 2 : ℝ) * circleMoment n := by
  unfold circleMoment circleMean
  rw [integral_cos_pow n, Real.sin_two_pi, Real.sin_zero]
  ring

theorem circle_moment_odd (k : ℕ) : circleMoment (2*k+1) = 0 := by
  induction k with
  | zero =>
    simp [circleMoment, circleMean, integral_cos, Real.sin_two_pi]
  | succ k ih =>
    rw [show 2*(k+1)+1 = 2*k+1+2 by omega, circle_moment_step, ih, mul_zero]

theorem circle_moment_two : circleMoment 2 = 1/2 := by
  have h : circleMoment 0 = 1 := by simp [circleMoment, circle_mean_const]
  rw [show 2 = 0 + 2 by rfl, circle_moment_step, h]
  norm_num

theorem circle_moment_four : circleMoment 4 = 3/8 := by
  rw [show 4 = 2 + 2 by rfl, circle_moment_step, circle_moment_two]
  norm_num

private theorem mean_add (f g : ℝ → ℝ) (hf : Continuous f) (hg : Continuous g) :
    circleMean (fun u => f u + g u) = circleMean f + circleMean g := by
  have hi : IntervalIntegrable (fun θ => f (Real.cos θ)) volume 0 (2 * π) :=
    (hf.comp Real.continuous_cos).intervalIntegrable _ _
  have hj : IntervalIntegrable (fun θ => g (Real.cos θ)) volume 0 (2 * π) :=
    (hg.comp Real.continuous_cos).intervalIntegrable _ _
  unfold circleMean
  rw [intervalIntegral.integral_add hi hj, add_div]

private theorem mean_mul (a : ℝ) (f : ℝ → ℝ) :
    circleMean (fun u => a * f u) = a * circleMean f := by
  unfold circleMean
  rw [intervalIntegral.integral_const_mul, mul_div_assoc]

private theorem mean_term (a : ℝ) (n : ℕ) :
    circleMean (fun u => a * u^n) = a * circleMoment n :=
  mean_mul a (fun u => u^n)

theorem kernel_eval_square (l L u : ℝ) :
    (kernel l u).eval L = (l*L*u-L^2)^2 := by
  simp [kernel]
  ring

private theorem second_coeff (l u c0 c1 c2 : ℝ) :
    (kernel l u * taylor l u c0 c1 c2).coeff 2 = l^2*c0*u^2 := by
  rw [Polynomial.coeff_mul]
  have h : Finset.antidiagonal 2 = {(0, 2), (1, 1), (2, 0)} := by decide
  rw [h]
  simp only [kernel, taylor, Polynomial.coeff_add, Polynomial.coeff_sub,
    Polynomial.coeff_C_mul, Polynomial.coeff_X_pow, Polynomial.coeff_X, Polynomial.coeff_C]
  norm_num <;> ring

private theorem third_coeff (l u c0 c1 c2 : ℝ) :
    (kernel l u * taylor l u c0 c1 c2).coeff 3 =
      (-2*l*c0)*u^1 + (-l^2*c1)*u^3 := by
  rw [Polynomial.coeff_mul]
  have h : Finset.antidiagonal 3 = {(0, 3), (1, 2), (2, 1), (3, 0)} := by decide
  rw [h]
  simp only [kernel, taylor, Polynomial.coeff_add, Polynomial.coeff_sub,
    Polynomial.coeff_C_mul, Polynomial.coeff_X_pow, Polynomial.coeff_X, Polynomial.coeff_C]
  norm_num <;> ring

theorem circle_quadratic (l c0 c1 c2 : ℝ) :
    circleMean (fun u => (kernel l u * taylor l u c0 c1 c2).coeff 2) =
      l^2*c0/2 := by
  simp only [second_coeff]
  rw [mean_term, circle_moment_two]
  ring

theorem circle_cubic (l c0 c1 c2 : ℝ) :
    circleMean (fun u => (kernel l u * taylor l u c0 c1 c2).coeff 3) = 0 := by
  simp only [third_coeff]
  rw [mean_add, mean_term, mean_term] <;> try fun_prop
  have h1 : circleMoment 1 = 0 := circle_moment_odd 0
  have h3 : circleMoment 3 = 0 := circle_moment_odd 1
  rw [h1, h3]
  ring

theorem circle_quartic (l c0 c1 c2 : ℝ) (hl : 0 < l) :
    circleMean (fun u => (kernel l u * taylor l u c0 c1 c2).coeff 4) =
      c0 + (17/16)*l*c1 + (3/16)*l^2*c2 := by
  simp only [fun u => quartic_coefficient l u c0 c1 c2 hl.ne']
  rw [mean_add, mean_add,
    circle_mean_const, mean_term, mean_term] <;> try fun_prop
  exact quartic_moment_substitution l c0 c1 c2 _ _ circle_moment_two circle_moment_four

/-- The sum through degree four in L in (C4), with arbitrary Taylor data. -/
theorem circle_retained (l L c0 c1 c2 : ℝ) (hl : 0 < l) :
    circleMean (fun u =>
      L^2 * (kernel l u * taylor l u c0 c1 c2).coeff 2 +
      L^3 * (kernel l u * taylor l u c0 c1 c2).coeff 3 +
      L^4 * (kernel l u * taylor l u c0 c1 c2).coeff 4) =
    l^2*L^2/2*c0 + L^4*(3/16*l^2*c2 + 17/16*l*c1 + c0) := by
  rw [mean_add, mean_add, mean_mul, mean_mul, mean_mul,
    circle_quadratic, circle_cubic, circle_quartic l _ _ _ hl]
  · ring
  all_goals
    simp only [second_coeff, third_coeff, fun u => quartic_coefficient l u c0 c1 c2 hl.ne']
    fun_prop

/-- Differentiate the power law on the positive half-line before averaging. -/
theorem circle_quartic_power_law (l A n : ℝ) (hl : 0 < l) :
    let f : ℝ → ℝ := fun x => A * x^(-n)
    circleMean (fun u => (kernel l u * taylor l u (f l) (deriv f l)
      (deriv (deriv f) l)).coeff 4) = (n-2)*(3*n-8)*(f l)/16 := by
  let f : ℝ → ℝ := fun x => A * x^(-n)
  let g : ℝ → ℝ := fun x => A * ((-n) * x^(-n-1))
  have h1 (x : ℝ) (hx : 0 < x) : deriv f x = g x :=
    ((Real.hasDerivAt_rpow_const (x := x) (p := -n) (Or.inl hx.ne')).const_mul A).deriv
  have he : deriv f =ᶠ[𝓝 l] g := by
    filter_upwards [Ioi_mem_nhds hl] with x hx
    exact h1 x hx
  have h2 : deriv g l = A * ((-n) * ((-n-1) * l^(-n-1-1))) :=
    (((Real.hasDerivAt_rpow_const (x := l) (p := -n-1)
      (Or.inl hl.ne')).const_mul (-n)).const_mul A).deriv
  change circleMean (fun u => (kernel l u * taylor l u (f l) (deriv f l)
    (deriv (deriv f) l)).coeff 4) = (n-2)*(3*n-8)*(f l)/16
  rw [circle_quartic l _ _ _ hl, he.deriv_eq, h2, h1 l hl]
  unfold f g
  rw [Real.rpow_sub_one hl.ne' (-n-1), Real.rpow_sub_one hl.ne' (-n)]
  field_simp [hl.ne']
  <;> ring

end CMBLean
