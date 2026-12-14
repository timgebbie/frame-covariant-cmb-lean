import CMBLean.SkySqueezed
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic

/-! Exact polar reduction of the convolution in (C1). The angle is relative
to the external wavevector. The angular origin drops out by periodicity. -/
noncomputable section
open MeasureTheory Set
open scoped Real
namespace CMBLean

def skyLensSlice (C P : ℝ → ℝ) (k v : SkyPlane) : ℝ :=
  skyDot (k - v) v ^ 2 * skyRadial P v * skyRadial C (k - v)

def skyPolarSlice (C P : ℝ → ℝ) (l a : ℝ) (p : ℝ × ℝ) : ℝ :=
  let u := Real.cos (p.2 - a)
  p.1 * P p.1 * ((l*p.1*u-p.1^2)^2 * skyAlong C l u p.1)

private theorem direction {k : SkyPlane} {l : ℝ} (hl : 0 < l) (hk : skyDot k k = l^2) :
    ∃ a : ℝ, k 0 = l * Real.cos a ∧ k 1 = l * Real.sin a := by
  let z : ℂ := (k 0 : ℂ) + (k 1 : ℂ) * Complex.I
  have hz : ‖z‖ = l := by
    unfold z
    rw [Complex.norm_def, Complex.normSq_add_mul_I]
    simp only [skyDot, Fin.sum_univ_two, ← sq] at hk
    rw [hk, Real.sqrt_sq hl.le]
  refine ⟨z.arg, ?_, ?_⟩
  · rw [← hz, Complex.norm_mul_cos_arg]
    simp [z]
  · rw [← hz, Complex.norm_mul_sin_arg]
    simp [z]

private theorem change_slice {k : SkyPlane} {l a : ℝ}
    (hk : skyDot k k = l^2) (hx : k 0 = l * Real.cos a) (hy : k 1 = l * Real.sin a)
    (C P : ℝ → ℝ) (p : ℝ × ℝ) (hp : 0 < p.1) :
    p.1 • skyLensSlice C P k (MeasurableEquiv.finTwoArrow.symm (polarCoord.symm p)) =
      skyPolarSlice C P l a p := by
  let v : SkyPlane := MeasurableEquiv.finTwoArrow.symm (polarCoord.symm p)
  have hv : skyDot v v = p.1^2 := by
    rw [skyDot, Fin.sum_univ_two]
    change p.1 * Real.cos p.2 * (p.1 * Real.cos p.2) +
      p.1 * Real.sin p.2 * (p.1 * Real.sin p.2) = _
    linear_combination p.1^2 * Real.cos_sq_add_sin_sq p.2
  have hd : skyDot k v = l * p.1 * Real.cos (p.2 - a) := by
    rw [skyDot, Fin.sum_univ_two, hx, hy, Real.cos_sub]
    change l * Real.cos a * (p.1 * Real.cos p.2) +
      l * Real.sin a * (p.1 * Real.sin p.2) = _
    ring
  have hs : skyDot (k-v) v = skyDot k v - skyDot v v := by
    simp only [skyDot, Fin.sum_univ_two, Pi.sub_apply]
    ring
  have hr : skyDot (k-v) (k-v) = skyDot k k - 2 * skyDot k v + skyDot v v := by
    simp only [skyDot, Fin.sum_univ_two, Pi.sub_apply]
    ring
  change p.1 • skyLensSlice C P k v = _
  unfold skyLensSlice skyRadial skyPolarSlice skyAlong skyDistance
  rw [smul_eq_mul, hs, hr, hd, hv, hk, Real.sqrt_sq hp.le,
    show 2 * (l * p.1 * Real.cos (p.2-a)) = 2*l*Real.cos (p.2-a)*p.1 by ring]
  ring

theorem sky_circle_shift (f : ℝ → ℝ) (a : ℝ) :
    (∫ θ in Ioo (-π) π, f (Real.cos (θ - a))) = (2 * π) * circleMean f := by
  let g (θ : ℝ) := f (Real.cos θ)
  have hg : Function.Periodic g (2*π) := by
    intro θ
    simp only [g, Real.cos_add_two_pi]
  rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le
    (show -π ≤ π by linarith [Real.pi_pos])]
  change (∫ θ in (-π)..π, g (θ-a)) = _
  rw [intervalIntegral.integral_comp_sub_right g,
    show π-a = (-π-a) + 2*π by ring, hg.intervalIntegral_add_eq _ 0, zero_add]
  unfold circleMean g
  field_simp [Real.pi_ne_zero]

theorem sky_polar_angle (C P : ℝ → ℝ) (l a L : ℝ) :
    (∫ θ in Ioo (-π) π, skyPolarSlice C P l a (L, θ)) =
      (2*π) * (L * P L * skyExactMean C l L) := by
  let f (u : ℝ) := (l*L*u-L^2)^2 * skyAlong C l u L
  change (∫ θ in Ioo (-π) π, L * P L * f (Real.cos (θ - a))) = _
  rw [integral_const_mul, sky_circle_shift]
  change L * P L * (2*π * skyExactMean C l L) = _
  ring

variable {C P : ℝ → ℝ} {l B : ℝ}
  (hl : 0 < l) (hc : Continuous C) (hb : 0 ≤ B)
  (hB : ∀ x : ℝ, 0 ≤ x → |C x| ≤ B) (hp : Measurable P)
  (h3 : IntegrableOn (fun L => L^3 * P L) (Ioi 0))
  (h5 : IntegrableOn (fun L => L^5 * P L) (Ioi 0))

include hl hc hb hB hp h3 h5

/-- A majorant using just the two lens moments of the radial theorem. -/
theorem sky_polar_integrable (a : ℝ) :
    IntegrableOn (skyPolarSlice C P l a) (Ioi 0 ×ˢ Ioo (-π) π) (volume.prod volume) := by
  have hi : IntegrableOn (fun _ : ℝ => (1 : ℝ)) (Ioo (-π) π) :=
    integrableOn_const.mpr (Or.inr (by simp [Real.volume_Ioo]))
  unfold IntegrableOn at hi h3 h5
  have hg := (((h3.abs.const_mul (l^2)).add h5.abs).const_mul (2*B)).mul_prod hi
  rw [Measure.prod_restrict] at hg
  have hm : Measurable (skyPolarSlice C P l a) := by
    unfold skyPolarSlice skyAlong skyDistance
    fun_prop
  refine hg.mono' hm.aestronglyMeasurable ?_
  filter_upwards [ae_restrict_mem (measurableSet_Ioi.prod measurableSet_Ioo)] with p h
  have hL : 0 < p.1 := h.1
  let u := Real.cos (p.2 - a)
  change ‖p.1 * P p.1 * ((l*p.1*u-p.1^2)^2 * skyAlong C l u p.1)‖ ≤
    2 * B * (l^2 * |p.1^3 * P p.1| + |p.1^5 * P p.1|) * 1
  simp only [Real.norm_eq_abs, abs_mul, abs_of_pos hL, abs_of_pos (pow_pos hL 3),
    abs_of_pos (pow_pos hL 5)]
  have hn : |skyAlong C l u p.1| ≤ B := hB _ (Real.sqrt_nonneg _)
  have he : (l+p.1)^2 ≤ 2*(l^2+p.1^2) := by nlinarith [sq_nonneg (l-p.1)]
  calc
    _ ≤ p.1 * |P p.1| * ((l+p.1)^2*p.1^2 * B) :=
      mul_le_mul_of_nonneg_left
        (mul_le_mul (sky_kernel_bound hl hL.le (Real.abs_cos_le_one _)) hn
          (abs_nonneg _) (by positivity)) (by positivity)
    _ ≤ p.1 * |P p.1| * (2*(l^2+p.1^2)*p.1^2 * B) := by gcongr
    _ = _ := by ring

theorem sky_exact_mean_integrable :
    IntegrableOn (fun L => L * P L * skyExactMean C l L) (Ioi 0) := by
  have hi := sky_polar_integrable hl hc hb hB hp h3 h5 0
  rw [IntegrableOn, ← Measure.prod_restrict] at hi
  have hj := hi.integral_prod_left.div_const (2 * π)
  simp only [sky_polar_angle] at hj
  refine hj.congr (Filter.Eventually.of_forall fun L => ?_)
  field_simp [Real.pi_ne_zero] <;> ring

omit hl hc hb hB hp h3 h5 in
private theorem plane_equiv :
    MeasurePreserving (MeasurableEquiv.finTwoArrow : SkyPlane ≃ᵐ ℝ × ℝ).symm volume volume :=
  MeasurePreserving.symm _ (volume_preserving_finTwoArrow ℝ)

/-- The plane slice is absolutely integrable at the specified wavevector.
The factor 2π comes from using a normalised circle mean. -/
theorem sky_lens_polar {k : SkyPlane} (hk : skyDot k k = l^2) :
    Integrable (skyLensSlice C P k) ∧
    (∫ v, skyLensSlice C P k v) =
      (2 * π) * ∫ L in Ioi (0 : ℝ), L * P L * skyExactMean C l L := by
  obtain ⟨a, hx, hy⟩ := direction hl hk
  let f (v : ℝ × ℝ) := skyLensSlice C P k (MeasurableEquiv.finTwoArrow.symm v)
  have hi := sky_polar_integrable hl hc hb hB hp h3 h5 a
  have hj : IntegrableOn (skyPolarSlice C P l a) polarCoord.target := hi
  have he : EqOn (fun p : ℝ × ℝ => p.1 • f (polarCoord.symm p))
      (skyPolarSlice C P l a) polarCoord.target :=
    fun p h => change_slice hk hx hy C P p h.1
  constructor
  · have hf : IntegrableOn f (polarCoord.symm '' polarCoord.symm.source) := by
      apply (integrableOn_image_iff_integrableOn_abs_det_fderiv_smul volume
        polarCoord.symm.open_source.measurableSet
        (fun p _ => (hasFDerivAt_polarCoord_symm p).hasFDerivWithinAt)
        polarCoord.symm.injOn f).mpr
      refine hj.congr_fun ?_ polarCoord.open_target.measurableSet
      intro p h
      change skyPolarSlice C P l a p = |(fderivPolarCoordSymm p).det| • f (polarCoord.symm p)
      rw [det_fderivPolarCoordSymm, abs_of_pos (show 0 < p.1 from h.1)]
      exact (he h).symm
    rw [polarCoord.symm.image_source_eq_target, PartialHomeomorph.symm_target] at hf
    have hu : Integrable f := integrableOn_univ.mp
      (hf.congr_set_ae polarCoord_source_ae_eq_univ.symm)
    exact (plane_equiv.integrable_comp_emb
      MeasurableEquiv.finTwoArrow.symm.measurableEmbedding).mp hu
  · rw [← plane_equiv.integral_comp']
    change (∫ v, f v) = _
    rw [← integral_comp_polarCoord_symm f, setIntegral_congr_fun
      polarCoord.open_target.measurableSet he]
    refine (setIntegral_prod _ hi).trans ?_
    simp only [sky_polar_angle, integral_const_mul]

/-- Pointwise identity for the explicit representative in (90). -/
theorem sky_correction_polar {k : SkyPlane} (hk : skyDot k k = l^2) :
    skyCorrection (skyRadial C) (skyRadial P) (skyR P) k =
      skyRadialChange P (skyExactMean C l) l (C l) := by
  rw [sky_lens_variable]
  change skyWeight * (∫ v, skyLensSlice C P k v) - skyDot k k * skyR P * skyRadial C k = _
  rw [(sky_lens_polar hl hc hb hB hp h3 h5 hk).2, skyRadial, hk, Real.sqrt_sq hl.le]
  unfold skyWeight skyRadialChange
  field_simp [Real.pi_ne_zero]
  ring

end CMBLean
