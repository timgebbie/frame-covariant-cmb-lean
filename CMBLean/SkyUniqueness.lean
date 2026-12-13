import CMBLean.SkyScalarPower
import Mathlib.MeasureTheory.Measure.CharacteristicFunction
import Mathlib.MeasureTheory.Function.AEEqOfLIntegral

/-! Spectral identification in (90). Synthesis uses exp(i k·r) and d²k/(2π)².
The correction can change sign. All densities are identified modulo plane
volume null sets. -/
noncomputable section
open MeasureTheory ProbabilityTheory
open scoped ENNReal
namespace CMBLean

private def skyPairing : SkyPlane →ₗ[ℝ] SkyPlane →ₗ[ℝ] ℝ :=
  LinearMap.mk₂ ℝ skyDot
    (by intros; simp [skyDot, add_mul, Finset.sum_add_distrib])
    (by intros; simp [skyDot, Fin.sum_univ_two, mul_add, mul_assoc])
    (by intros; simp [skyDot, mul_add, Finset.sum_add_distrib])
    (by intros; simp [skyDot, Fin.sum_univ_two, mul_add, mul_left_comm])

private theorem separating_pairing (k : SkyPlane) (hk : k ≠ 0) : skyPairing k ≠ 0 := by
  intro h
  apply hk
  funext i
  have hi : skyDot k (Pi.single i 1) = 0 := DFunLike.congr_fun h (Pi.single i 1)
  fin_cases i <;> simp [skyDot, Fin.sum_univ_two, Pi.single_apply] at hi ⊢ <;> exact hi

/-- With the positive phase, tests at all separations distinguish finite
measures. The coordinate pairing avoids any change of plane measure. -/
theorem sky_wave_measure_unique {M N : Measure SkyPlane}
    [IsFiniteMeasure M] [IsFiniteMeasure N]
    (h : ∀ r, (∫ k, skyWave r k ∂M) = ∫ k, skyWave r k ∂N) : M = N := by
  have hc : Continuous (fun p : SkyPlane × SkyPlane => skyPairing p.1 p.2) := by
    change Continuous (fun p : SkyPlane × SkyPlane => skyDot p.1 p.2)
    unfold skyDot
    fun_prop
  exact ext_of_integral_char_eq Real.continuous_probChar Real.probChar_ne_one
    (L := skyPairing) separating_pairing hc h

private def skyMass (f : SkyPlane → ℝ) : Measure SkyPlane :=
  volume.withDensity (fun k => ENNReal.ofReal (f k))

private theorem finite_mass {f : SkyPlane → ℝ} (hf : Integrable f) (hp : ∀ k, 0 ≤ f k) :
    IsFiniteMeasure (skyMass f) :=
  isFiniteMeasure_withDensity
    ((lintegral_ofReal_ne_top_iff_integrable hf.aestronglyMeasurable
      (Filter.Eventually.of_forall hp)).mpr hf)

private theorem wave_mass {f : SkyPlane → ℝ} (hf : Integrable f) (hp : ∀ k, 0 ≤ f k)
    (r : SkyPlane) :
    (∫ k, skyWave r k ∂skyMass f) = ∫ k, skyWave r k * (f k : ℂ) := by
  unfold skyMass
  rw [integral_withDensity_eq_integral_toReal_smul₀ hf.aemeasurable.ennreal_ofReal
    (Filter.Eventually.of_forall fun k => ENNReal.ofReal_lt_top)]
  apply integral_congr_ae
  filter_upwards with k
  rw [ENNReal.toReal_ofReal (hp k), Complex.real_smul, mul_comm]

private theorem nonneg_unique {f g : SkyPlane → ℝ} (hf : Integrable f) (hg : Integrable g)
    (hp : ∀ k, 0 ≤ f k) (hq : ∀ k, 0 ≤ g k) (h : ∀ r, skyInv r f = skyInv r g) :
    f =ᵐ[volume] g := by
  letI : IsFiniteMeasure (skyMass f) := finite_mass hf hp
  letI : IsFiniteMeasure (skyMass g) := finite_mass hg hq
  have hw : (skyWeight : ℂ) ≠ 0 := by
    have hw' : 0 < skyWeight := by unfold skyWeight; positivity
    exact_mod_cast hw'.ne'
  have hm : skyMass f = skyMass g := by
    apply sky_wave_measure_unique
    intro r
    rw [wave_mass hf hp, wave_mass hg hq]
    exact mul_left_cancel₀ hw (h r)
  have hae := (withDensity_eq_iff_of_sigmaFinite
    hf.aemeasurable.ennreal_ofReal hg.aemeasurable.ennreal_ofReal).mp hm
  filter_upwards [hae] with k hk
  simpa only [ENNReal.toReal_ofReal (hp k), ENNReal.toReal_ofReal (hq k)] using
    congrArg ENNReal.toReal hk

private theorem wave_l1 (r : SkyPlane) {f : SkyPlane → ℝ} (hf : Integrable f) :
    Integrable (fun k => skyWave r k * (f k : ℂ)) := by
  have hc : Continuous (skyWave r) := by
    unfold skyWave skyDot
    fun_prop
  refine hf.norm.mono' (hc.aestronglyMeasurable.mul hf.ofReal.aestronglyMeasurable) ?_
  filter_upwards with k
  simp [skyWave, Complex.norm_exp]

private theorem inv_add (r : SkyPlane) {f g : SkyPlane → ℝ}
    (hf : Integrable f) (hg : Integrable g) :
    skyInv r (fun k => f k + g k) = skyInv r f + skyInv r g := by
  unfold skyInv
  simp only [Complex.ofReal_add, mul_add]
  rw [integral_add (wave_l1 r hf) (wave_l1 r hg), mul_add]

/-- A common integrable shift makes both densities nonnegative. -/
theorem sky_synthesis_unique {f g : SkyPlane → ℝ} (hf : Integrable f) (hg : Integrable g)
    (h : ∀ r, skyInv r f = skyInv r g) : f =ᵐ[volume] g := by
  let u (k : SkyPlane) := |f k| + |g k|
  have hu : Integrable u := hf.abs.add hg.abs
  have hp (k : SkyPlane) : 0 ≤ u k + f k := by
    unfold u
    linarith [neg_le_abs (f k), abs_nonneg (g k)]
  have hq (k : SkyPlane) : 0 ≤ u k + g k := by
    unfold u
    linarith [neg_le_abs (g k), abs_nonneg (f k)]
  have he (r : SkyPlane) :
      skyInv r (fun k => u k + f k) = skyInv r (fun k => u k + g k) := by
    rw [inv_add r hu hf, inv_add r hu hg, h r]
  filter_upwards [nonneg_unique (hu.add'' hf) (hu.add'' hg) hp hq he] with k hk
  exact add_left_cancel hk

theorem sky_synthesis_eq_iff {f g : SkyPlane → ℝ} (hf : Integrable f) (hg : Integrable g) :
    (∀ r, skyInv r f = skyInv r g) ↔ f =ᵐ[volume] g := by
  refine ⟨sky_synthesis_unique hf hg, ?_⟩
  intro he r
  unfold skyInv
  congr 1
  apply integral_congr_ae
  filter_upwards [he] with k hk
  rw [hk]

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
  {X U : SkyScalar Ω} {G A : SkyGrad Ω} {H : SkyHess Ω}
  {P : ℝ → ℝ} {C : SkyPlane → ℝ}

/-- An integrable density represents the fourth-order two-position mean
if its synthesis gives that mean for every pair of screen positions. -/
def SkyRepresents (μ : Measure Ω) (X : SkyScalar Ω) (G : SkyGrad Ω)
    (H : SkyHess Ω) (A : SkyGrad Ω) (D : SkyPlane → ℝ) : Prop :=
  Integrable D ∧ ∀ x : Fin 2 → SkyPlane,
    Complex.ofReal (∫ ω, skyPairPower (skyDeflectionAt A x ω) (skySourceAt X G H x ω) ∂μ) =
      skyInv (x 0 - x 1) D

variable [IsProbabilityMeasure μ] (ht : SkyScalarCov μ X G C)
  (hp : SkyScalarCov μ U A (skyRadial P)) (hh : SkyHessianDiff μ X G H)
  (hi : ∀ x, IndepFun (skyDeflectionAt A x) (skySourceAt X G H x) μ)

include ht hp hh hi

theorem sky_correction_represents :
    SkyRepresents μ X G H A (skyCorrection C (skyRadial P) (skyR P)) :=
  ⟨sky_correction_integrable ht.second hp.second (skyR P),
    fun x => (sky_scalar_remapping x ht hp hh (hi x)).2⟩

/-- Identification of (90) up to almost-everywhere equality. For any
separation r we can use the pair (r, 0). -/
theorem sky_spectrum_iff (D : SkyPlane → ℝ) :
    SkyRepresents μ X G H A D ↔ D =ᵐ[volume] skyCorrection C (skyRadial P) (skyR P) := by
  have hs := sky_correction_represents ht hp hh hi
  constructor
  · intro hd
    apply sky_synthesis_unique hd.1 hs.1
    intro r
    simpa using (hd.2 ![r, 0]).symm.trans (hs.2 ![r, 0])
  · intro he
    have hd := hs.1.congr he.symm
    refine ⟨hd, fun x => ?_⟩
    exact (hs.2 x).trans (((sky_synthesis_eq_iff hd hs.1).mpr he) (x 0 - x 1)).symm

/-- The same density expressed in the lens variable of Appendix C. -/
theorem sky_lens_spectrum_ae {D : SkyPlane → ℝ} (hd : SkyRepresents μ X G H A D) :
    ∀ᵐ k : SkyPlane, D k =
      skyWeight * (∫ L, skyDot (k - L) L ^ 2 * skyRadial P L * C (k - L)) -
        skyDot k k * skyR P * C k := by
  filter_upwards [(sky_spectrum_iff ht hp hh hi D).mp hd] with k hk
  exact hk.trans (sky_lens_variable C (skyRadial P) (skyR P) k)

end CMBLean
