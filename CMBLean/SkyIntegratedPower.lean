import CMBLean.SkyEnsemble
import CMBLean.SkyUniqueness

/-! Section VII, integrated power. The exact remapping statement needs a
spectral representation at zero separation. The fourth-order correction
in (90) admits a separate proof directly from its integrable moments. -/
noncomputable section
open MeasureTheory ProbabilityTheory
namespace CMBLean

private theorem synthesis_zero (f : SkyPlane → ℝ) :
    skyInv 0 f = Complex.ofReal (skyWeight * ∫ k, f k) := by
  simp [skyInv, skyWave, skyDot, integral_complex_ofReal]

/-- For integrable spectra, equal zero-lag synthesis is equivalent to
vanishing integrated change. Both use the same Fourier measure. -/
theorem sky_integrated_change_iff {F G : SkyPlane → ℝ}
    (hf : Integrable F) (hg : Integrable G) :
    (∫ k, G k - F k) = 0 ↔ skyInv 0 G = skyInv 0 F := by
  have hw : 0 < skyWeight := by unfold skyWeight; positivity
  rw [integral_sub hg hf, sub_eq_zero, synthesis_zero, synthesis_zero]
  constructor
  · intro he
    rw [he]
  · intro he
    exact mul_left_cancel₀ hw.ne' (Complex.ofReal_injective he)

/-- The spectra need only represent the two variances at zero lag.
Their existence is an extra premise beyond the one-point probability law. -/
theorem sky_sample_integrated_change {Ω Ξ X : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ξ] [MeasurableSpace X]
    {T : Ω → X → ℝ} {B : Ξ → X}
    {μ : Measure Ω} {ν : Measure Ξ} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    {m₁ m₂ : ℝ} (hT : Measurable (fun p : Ω × X => T p.1 p.2)) (hB : Measurable B)
    (hs : ∀ x, Integrable (fun ω => T ω x ^ 2) μ)
    (h₂ : ∀ x, (∫ ω, T ω x ^ 2 ∂μ) = m₂)
    (h₁ : ∀ x, (∫ ω, T ω x ∂μ) = m₁)
    (x : X) {F G : SkyPlane → ℝ} (hf : Integrable F) (hg : Integrable G)
    (hx : skyInv 0 F = Complex.ofReal (variance (fun ω => T ω x) μ))
    (hy : skyInv 0 G = Complex.ofReal (variance (skySample T B) (μ.prod ν))) :
    Integrable (fun k => G k - F k) ∧ (∫ k, G k - F k) = 0 := by
  refine ⟨hg.sub hf, (sky_integrated_change_iff hf hg).mpr ?_⟩
  rw [hy, hx, sky_variance_preserved hT hB hs h₂ h₁ x]

/-- At zero separation the two contributions to (90) cancel componentwise
by the radial identity (89). No small-displacement limit is taken. -/
theorem sky_correction_zero_lag {C : SkyPlane → ℝ} {P : ℝ → ℝ}
    (hc : ∀ i j, Integrable (skyMoment C i j))
    (hp : ∀ i j, Integrable (skyMoment (skyRadial P) i j)) :
    skyInv 0 (skyCorrection C (skyRadial P) (skyR P)) = 0 := by
  rw [sky_correction_inverse hc hp]
  apply Finset.sum_eq_zero
  intro i _
  apply Finset.sum_eq_zero
  intro j _
  rw [sky_radial_zero_lag P hp i j, mul_comm, sub_self]

theorem sky_correction_integral_zero {C : SkyPlane → ℝ} {P : ℝ → ℝ}
    (hc : ∀ i j, Integrable (skyMoment C i j))
    (hp : ∀ i j, Integrable (skyMoment (skyRadial P) i j)) :
    Integrable (skyCorrection C (skyRadial P) (skyR P)) ∧
      (∫ k, skyCorrection C (skyRadial P) (skyR P) k) = 0 := by
  refine ⟨sky_correction_integrable hc hp (skyR P), ?_⟩
  have he := sky_correction_zero_lag hc hp
  rw [synthesis_zero, Complex.ofReal_eq_zero] at he
  have hw : 0 < skyWeight := by unfold skyWeight; positivity
  exact (mul_eq_zero.mp he).resolve_left hw.ne'

/-- The same integral vanishes for any representing density in T18,
since changes on plane null sets do not affect the integral. -/
theorem sky_represented_integral_zero {Ω : Type*} [MeasurableSpace Ω]
    {μ : Measure Ω} [IsProbabilityMeasure μ]
    {X U : SkyScalar Ω} {G A : SkyGrad Ω} {H : SkyHess Ω}
    {P : ℝ → ℝ} {C D : SkyPlane → ℝ}
    (ht : SkyScalarCov μ X G C) (hp : SkyScalarCov μ U A (skyRadial P))
    (hh : SkyHessianDiff μ X G H)
    (hi : ∀ x, IndepFun (skyDeflectionAt A x) (skySourceAt X G H x) μ)
    (hd : SkyRepresents μ X G H A D) :
    (∫ k, D k) = 0 := by
  exact (integral_congr_ae ((sky_spectrum_iff ht hp hh hi D).mp hd)).trans
    (sky_correction_integral_zero ht.second hp.second).2

end CMBLean
