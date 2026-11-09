import CMBLean.Symmetry
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Inv

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Rational unit-sphere curve with initial point e and initial velocity v
when e is unit and v is tangent there. -/
def sphereTangentCurve (e v : V) (t : ℝ) : V :=
  ((1 - t ^ 2 * (inner (𝕜 := ℝ) v v / 4)) /
    (1 + t ^ 2 * (inner (𝕜 := ℝ) v v / 4))) • e +
  (t / (1 + t ^ 2 * (inner (𝕜 := ℝ) v v / 4))) • v

theorem sphere_tangent_curve_unit (e v : V)
    (he : inner (𝕜 := ℝ) e e = 1) (hv : inner (𝕜 := ℝ) e v = 0) (t : ℝ) :
    inner (𝕜 := ℝ) (sphereTangentCurve e v t) (sphereTangentCurve e v t) = 1 := by
  have hv' : inner (𝕜 := ℝ) v e = 0 := by rwa [real_inner_comm]
  have hn := real_inner_self_nonneg (x := v)
  have hd : 1 + t ^ 2 * (inner (𝕜 := ℝ) v v / 4) ≠ 0 := by positivity
  simp [sphereTangentCurve, inner_add_left, inner_add_right, inner_smul_left,
    inner_smul_right, he, hv, hv']
  <;> field_simp [hd] <;> ring

theorem sphere_tangent_curve_velocity (e v : V) :
    HasDerivAt (sphereTangentCurve e v) v 0 := by
  let q := inner (𝕜 := ℝ) v v / 4
  have ht := hasDerivAt_id (0 : ℝ)
  have hq : HasDerivAt (fun t : ℝ => t ^ 2 * q) 0 0 := by
    simpa using ((ht.pow 2).mul_const q)
  have hone := hasDerivAt_const (x := (0 : ℝ)) (c := (1 : ℝ))
  have hd := hone.add hq
  have hne : (1 : ℝ) + 0 ^ 2 * q ≠ 0 := by norm_num
  have ha := ((hone.sub hq).div hd hne).smul_const e
  have hb := (ht.div hd hne).smul_const v
  simpa [sphereTangentCurve, q] using ha.add hb

/-- The derivative along any tangent vector depends only on the restriction
of the differentiable functions to the unit sphere. -/
theorem sphere_restriction_tangent_derivative (f g : V → ℝ) (e v : V)
    (he : inner (𝕜 := ℝ) e e = 1) (hv : inner (𝕜 := ℝ) e v = 0)
    (hf : DifferentiableAt ℝ f e) (hg : DifferentiableAt ℝ g e)
    (h : ∀ x, inner (𝕜 := ℝ) x x = 1 → f x = g x) :
    (fderiv ℝ f e) v = (fderiv ℝ g e) v := by
  have hz : e = sphereTangentCurve e v 0 := by simp [sphereTangentCurve]
  have hf' := hf.hasFDerivAt.comp_hasDerivAt_of_eq 0 (sphere_tangent_curve_velocity e v) hz
  have hg' := hg.hasFDerivAt.comp_hasDerivAt_of_eq 0 (sphere_tangent_curve_velocity e v) hz
  have eqfg : f ∘ sphereTangentCurve e v = g ∘ sphereTangentCurve e v :=
    funext fun t => h _ (sphere_tangent_curve_unit e v he hv t)
  rw [eqfg] at hf'
  exact hf'.unique hg'

theorem sphere_restriction_screen_derivative (f g : V → ℝ) (e K : V)
    (he : inner (𝕜 := ℝ) e e = 1) (hf : DifferentiableAt ℝ f e)
    (hg : DifferentiableAt ℝ g e) (h : ∀ x, inner (𝕜 := ℝ) x x = 1 → f x = g x) :
    (fderiv ℝ f e) (screen e K) = (fderiv ℝ g e) (screen e K) :=
  sphere_restriction_tangent_derivative f g e _ he (screen_tangent e K he) hf hg h

end CMBLean
