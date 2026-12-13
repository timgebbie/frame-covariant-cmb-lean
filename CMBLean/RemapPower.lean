import Mathlib.Tactic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Probability.Integration

/-! Equation (88). The polynomial parameter counts perturbative order.
The Fourier wave number in CMBLean.Quartic is a different variable. -/
noncomputable section
open Polynomial MeasureTheory ProbabilityTheory
open scoped ComplexConjugate
namespace CMBLean

private def remapPart (a b c : ℝ) : Polynomial ℝ :=
  C a * X + C b * X^2 + C c * X^3

/-- Squared modulus of the retained complex amplitude. -/
def remapPower (u v w : ℂ) : Polynomial ℝ :=
  remapPart u.re v.re w.re * remapPart u.re v.re w.re +
  remapPart u.im v.im w.im * remapPart u.im v.im w.im

theorem remap_power_eval (u v w : ℂ) (t : ℝ) :
    (remapPower u v w).eval t =
      ‖(t : ℂ)*u + (t : ℂ)^2*v + (t : ℂ)^3*w‖^2 := by
  rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply,
    ← Complex.ofReal_pow, ← Complex.ofReal_pow]
  simp only [remapPower, remapPart, eval_add, eval_mul, eval_C, eval_X, eval_pow,
    Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
    Complex.ofReal_im, zero_mul, add_zero, sub_zero]

private theorem part_cubic (a b c : ℝ) :
    (remapPart a b c * remapPart a b c).coeff 3 = 2*a*b := by
  rw [coeff_mul]
  have h : Finset.antidiagonal 3 = {(0,3), (1,2), (2,1), (3,0)} := by decide
  rw [h]
  simp only [remapPart, coeff_add, coeff_C_mul, coeff_X_pow, coeff_X]
  norm_num
  <;> ring

private theorem part_quartic (a b c : ℝ) :
    (remapPart a b c * remapPart a b c).coeff 4 = b^2 + 2*a*c := by
  rw [coeff_mul]
  have h : Finset.antidiagonal 4 = {(0,4), (1,3), (2,2), (3,1), (4,0)} := by decide
  rw [h]
  simp only [remapPart, coeff_add, coeff_C_mul, coeff_X_pow, coeff_X]
  norm_num
  <;> ring

theorem remap_power_cubic (u v w : ℂ) :
    (remapPower u v w).coeff 3 = 2 * (u * conj v).re := by
  simp only [remapPower, coeff_add, part_cubic, Complex.mul_re, Complex.conj_re, Complex.conj_im]
  ring

theorem remap_power_quartic (u v w : ℂ) :
    (remapPower u v w).coeff 4 = ‖v‖^2 + 2 * (u * conj w).re := by
  rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
  simp only [remapPower, coeff_add, part_quartic, Complex.mul_re, Complex.conj_re, Complex.conj_im]
  ring

variable {n : ℕ}

/-- Real pointwise coefficients for the temperature, angular gradient and
Hessian in (88). The Taylor factor 1/2 cancels the cross-term factor 2. -/
theorem remap_local_coefficients (T : ℝ) (a g : Fin n → ℝ) (H : Fin n → Fin n → ℝ) :
    let v := ∑ i, a i * g i
    let w := (1/2 : ℝ) * ∑ i, ∑ j, a i * a j * H i j
    (remapPower T v w).coeff 3 = 2 * (T * v) ∧
    (remapPower T v w).coeff 4 =
      ∑ i, ∑ j, a i * a j * (g i * g j + T * H i j) := by
  intro v w
  constructor
  · rw [remap_power_cubic]
    simp [Complex.mul_re]
  · rw [remap_power_quartic, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
    simp only [Complex.ofReal_re, Complex.ofReal_im, Complex.mul_re,
      Complex.conj_re, Complex.conj_im, neg_zero, zero_mul, add_zero, sub_zero]
    unfold v w
    simp only [Finset.sum_mul, Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]

/-- The deflection is independent of the pair (T, gradient T).
No independence between T and its angular derivative is required. -/
theorem remap_cubic_cancellation (a : Ω → Fin n → ℝ) (T : Ω → ℝ) (g : Ω → Fin n → ℝ)
    (hm : Measurable (fun ω => (a ω, T ω, g ω)))
    (hi : IndepFun a (fun ω => (T ω, g ω)) μ)
    (ha : ∀ i, Integrable (fun ω => a ω i) μ)
    (hg : ∀ i, Integrable (fun ω => T ω * g ω i) μ)
    (hz : ∀ i, (∫ ω, a ω i ∂μ) = 0) :
    Measurable (fun ω => T ω * ∑ i, a ω i * g ω i) ∧
    Integrable (fun ω => T ω * ∑ i, a ω i * g ω i) μ ∧
    (∫ ω, T ω * ∑ i, a ω i * g ω i ∂μ) = 0 := by
  have h (i : Fin n) : IndepFun (fun ω => a ω i) (fun ω => T ω * g ω i) μ := by
    exact hi.comp (φ := fun x => x i) (ψ := fun y => y.1 * y.2 i)
      (measurable_pi_apply i) (measurable_fst.mul ((measurable_pi_apply i).comp measurable_snd))
  let f (i : Fin n) (ω : Ω) := a ω i * (T ω * g ω i)
  have hint (i : Fin n) : Integrable (f i) μ := (h i).integrable_mul (ha i) (hg i)
  have he (ω : Ω) : T ω * (∑ i, a ω i * g ω i) = ∑ i, f i ω := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    unfold f
    ring
  simp only [he]
  refine ⟨Finset.measurable_sum Finset.univ (f := f) ?_,
    integrable_finset_sum Finset.univ (f := f) (fun i _ => hint i), ?_⟩
  · intro i _
    exact ((measurable_pi_apply i).comp hm.fst).mul
      (hm.snd.fst.mul ((measurable_pi_apply i).comp hm.snd.snd))
  · rw [integral_finset_sum Finset.univ (f := f) (fun i _ => hint i)]
    apply Finset.sum_eq_zero
    intro i _
    exact ((h i).integral_mul_of_integrable (ha i) (hg i)).trans
      (by rw [hz i, zero_mul])

/-- The local source data needed at fourth order, including second derivatives. -/
abbrev RemapSource (n : ℕ) := ℝ × (Fin n → ℝ) × (Fin n → Fin n → ℝ)

def remapSourcePair (i j : Fin n) (x : RemapSource n) : ℝ :=
  x.2.1 i * x.2.1 j + x.1 * x.2.2 i j

/-- Factor each summand of the fourth-order coefficient under a separate
independence hypothesis involving the Hessian. -/
theorem remap_quartic_factor (a : Ω → Fin n → ℝ) (S : Ω → RemapSource n)
    (hi : IndepFun a S μ) (i j : Fin n)
    (ha : Integrable (fun ω => a ω i * a ω j) μ)
    (hg : Integrable (fun ω => (S ω).2.1 i * (S ω).2.1 j) μ)
    (hh : Integrable (fun ω => (S ω).1 * (S ω).2.2 i j) μ) :
    Integrable (fun ω => a ω i * a ω j * remapSourcePair i j (S ω)) μ ∧
    (∫ ω, a ω i * a ω j * remapSourcePair i j (S ω) ∂μ) =
      (∫ ω, a ω i * a ω j ∂μ) * ∫ ω, remapSourcePair i j (S ω) ∂μ := by
  have hm : Measurable (remapSourcePair i j) := by
    unfold remapSourcePair
    fun_prop
  have h := hi.comp (φ := fun x => x i * x j) (ψ := remapSourcePair i j)
    ((measurable_pi_apply i).mul (measurable_pi_apply j)) hm
  have hs : Integrable (remapSourcePair i j ∘ S) μ := hg.add hh
  exact ⟨h.integrable_mul ha hs, h.integral_mul_of_integrable ha hs⟩

end CMBLean
