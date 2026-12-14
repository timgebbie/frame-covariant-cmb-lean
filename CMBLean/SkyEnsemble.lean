import Mathlib.Probability.Variance
import Mathlib.MeasureTheory.Integral.Prod

/-! Section VII, "Power is conserved". The field and the random position
live on separate probability spaces. Only their product law is used.
The position space has no distinguished measure. -/
noncomputable section
open MeasureTheory ProbabilityTheory
namespace CMBLean

variable {Ω Ξ X : Type*}

/-- Evaluate a real field at an independently sampled position. -/
def skySample (T : Ω → X → ℝ) (B : Ξ → X) (p : Ω × Ξ) : ℝ :=
  T p.1 (B p.2)

variable [MeasurableSpace Ω] [MeasurableSpace Ξ] [MeasurableSpace X]
  {T : Ω → X → ℝ} {B : Ξ → X}
  (hT : Measurable (fun p : Ω × X => T p.1 p.2)) (hB : Measurable B)

include hT hB

theorem sky_sample_measurable : Measurable (skySample T B) := by
  have h : Measurable (fun p : Ω × Ξ => (p.1, B p.2)) :=
    measurable_fst.prodMk (hB.comp measurable_snd)
  exact hT.comp h

variable {μ : Measure Ω} {ν : Measure Ξ} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
  {m₂ : ℝ} (hs : ∀ x, Integrable (fun ω => T ω x ^ 2) μ)
  (h₂ : ∀ x, (∫ ω, T ω x ^ 2 ∂μ) = m₂)

include hs h₂

/-- Each squared section is integrable and its L¹ norm is constant.
These two facts justify product integrability before applying Fubini. -/
theorem sky_sample_memLp : MemLp (skySample T B) 2 (μ.prod ν) := by
  have hm := sky_sample_measurable hT hB
  apply (memLp_two_iff_integrable_sq hm.aestronglyMeasurable).mpr
  have hq : Measurable (fun p => skySample T B p ^ 2) := hm.pow_const 2
  apply (integrable_prod_iff' hq.aestronglyMeasurable).mpr
  refine ⟨Filter.Eventually.of_forall (fun b => hs (B b)), ?_⟩
  have he (b : Ξ) : (∫ ω, ‖skySample T B (ω, b) ^ 2‖ ∂μ) = m₂ := by
    have hsq (z : ℝ) : ‖z^2‖ = z^2 := by
      rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg z)]
    simp only [hsq]
    exact h₂ (B b)
  simp_rw [he]
  exact integrable_const _

/-- The common second moment suffices for preservation of mean square. -/
theorem sky_sample_second :
    (∫ p, skySample T B p ^ 2 ∂μ.prod ν) = m₂ := by
  have h := sky_sample_memLp (ν := ν) hT hB hs h₂
  rw [integral_prod_symm _ h.integrable_sq]
  have he (b : Ξ) : (∫ ω, skySample T B (ω, b) ^ 2 ∂μ) = m₂ := h₂ (B b)
  simp_rw [he]
  simp

variable {m₁ : ℝ} (h₁ : ∀ x, (∫ ω, T ω x ∂μ) = m₁)

include h₁

theorem sky_sample_mean :
    (∫ p, skySample T B p ∂μ.prod ν) = m₁ := by
  have h := sky_sample_memLp (ν := ν) hT hB hs h₂
  rw [integral_prod_symm _ (h.integrable one_le_two)]
  have he (b : Ξ) : (∫ ω, skySample T B (ω, b) ∂μ) = m₁ := h₁ (B b)
  simp_rw [he]
  simp

theorem sky_sample_variance :
    variance (skySample T B) (μ.prod ν) = m₂ - m₁^2 := by
  rw [variance_def' (sky_sample_memLp (ν := ν) hT hB hs h₂)]
  change (∫ p, skySample T B p ^ 2 ∂μ.prod ν) -
    (∫ p, skySample T B p ∂μ.prod ν)^2 = _
  rw [sky_sample_second hT hB hs h₂, sky_sample_mean hT hB hs h₂ h₁]

/-- Compare with any fixed position, even when B has atoms or is constant. -/
theorem sky_variance_preserved (x : X) :
    variance (skySample T B) (μ.prod ν) = variance (fun ω => T ω x) μ := by
  have hm : Measurable (fun ω => T ω x) :=
    hT.comp (measurable_prodMk_right (y := x))
  have hx : MemLp (fun ω => T ω x) 2 μ :=
    (memLp_two_iff_integrable_sq hm.aestronglyMeasurable).mpr (hs x)
  rw [sky_sample_variance hT hB hs h₂ h₁, variance_def' hx]
  change m₂ - m₁^2 = (∫ ω, T ω x ^ 2 ∂μ) - (∫ ω, T ω x ∂μ)^2
  rw [h₂ x, h₁ x]

end CMBLean
