import CMBLean.SkySpectrum
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls

/-! Equation (89). Use Euclidean radius on the screen, not the norm
of the coordinate function space. -/
noncomputable section
open MeasureTheory Set Metric
open scoped Real
namespace CMBLean

def skyRadial (P : ℝ → ℝ) (k : SkyPlane) : ℝ := P (Real.sqrt (skyDot k k))

def skyR (P : ℝ → ℝ) : ℝ := (1 / (4 * π)) * ∫ L in Ioi (0 : ℝ), L^3 * P L

private theorem sky_area :
    (volume : Measure (EuclideanSpace ℝ (Fin 2))).real (ball 0 1) = π := by
  have h : Module.finrank ℝ (EuclideanSpace ℝ (Fin 2)) = 2 * 1 := by simp
  rw [Measure.real, InnerProductSpace.volume_ball_of_dim_even h]
  simp [Real.pi_nonneg]

/-- The Jacobian and the angular integral on the two-dimensional plane.
The integral equality uses the Bochner convention. -/
theorem sky_polar_trace (P : ℝ → ℝ) :
    (∫ k : SkyPlane, skyDot k k * skyRadial P k) =
      2 * π * ∫ L in Ioi (0 : ℝ), L^3 * P L := by
  rw [← (EuclideanSpace.volume_preserving_measurableEquiv (Fin 2)).integral_comp']
  have hd (v : EuclideanSpace ℝ (Fin 2)) :
      skyDot (EuclideanSpace.measurableEquiv (Fin 2) v)
        (EuclideanSpace.measurableEquiv (Fin 2) v) = ‖v‖^2 := by
    change (∑ i, v i * v i) = ‖v‖^2
    simp only [PiLp.norm_sq_eq_of_L2, Real.norm_eq_abs, sq_abs]
    simp only [sq]
  have e := integral_fun_norm_addHaar
    (volume : Measure (EuclideanSpace ℝ (Fin 2))) (fun L : ℝ => L^2 * P L)
  simp only [skyRadial, hd, Real.sqrt_sq (norm_nonneg _)]
  rw [e, sky_area]
  simp only [finrank_euclideanSpace, Fintype.card_fin, Nat.reduceSub, pow_one,
    smul_eq_mul, nsmul_eq_mul, Nat.cast_ofNat]
  rw [mul_assoc (2 : ℝ) π]
  congr 2
  apply integral_congr_ae
  filter_upwards with L
  ring

private theorem plane_product :
    MeasurePreserving (MeasurableEquiv.finTwoArrow : SkyPlane ≃ᵐ ℝ × ℝ).symm volume volume :=
  MeasurePreserving.symm _ (volume_preserving_finTwoArrow ℝ)

private theorem diagonal_equal (P : ℝ → ℝ) :
    (∫ k, skyMoment (skyRadial P) 0 0 k) = ∫ k, skyMoment (skyRadial P) 1 1 k := by
  let f (p : ℝ × ℝ) := p.1 * p.1 * P (Real.sqrt (p.1 * p.1 + p.2 * p.2))
  rw [← plane_product.integral_comp',
    ← plane_product.integral_comp' (skyMoment (skyRadial P) 1 1)]
  simp only [skyMoment, skyRadial, skyDot, Fin.sum_univ_two]
  change (∫ p, f p) = ∫ p : ℝ × ℝ, p.2 * p.2 * P (Real.sqrt (p.1 * p.1 + p.2 * p.2))
  have he : (∫ p : ℝ × ℝ, f p.swap) = ∫ p, f p :=
    integral_prod_swap (μ := volume) (ν := volume) f
  rw [← he]
  apply integral_congr_ae
  filter_upwards with p
  simp [f, add_comm]

private theorem mixed_zero (P : ℝ → ℝ)
    (hi : Integrable (skyMoment (skyRadial P) 0 1)) :
    (∫ k, skyMoment (skyRadial P) 0 1 k) = 0 := by
  let f (p : ℝ × ℝ) := skyMoment (skyRadial P) 0 1 (MeasurableEquiv.finTwoArrow.symm p)
  have hf : Integrable f :=
    (plane_product.integrable_comp_emb
      MeasurableEquiv.finTwoArrow.symm.measurableEmbedding).mpr hi
  rw [← plane_product.integral_comp']
  change (∫ p, f p ∂(volume.prod volume)) = 0
  rw [integral_prod f hf]
  apply integral_eq_zero_of_ae
  filter_upwards with x
  change (∫ y, f (x,y)) = 0
  have he (y : ℝ) : f (x,-y) = -f (x,y) := by
    simp only [f, skyMoment, skyRadial, skyDot, Fin.sum_univ_two]
    change x * -y * P (Real.sqrt (x*x + -y * -y)) = -(x*y * P (Real.sqrt (x*x + y*y)))
    simp <;> ring
  have h := integral_neg_eq_self (fun y => f (x,y)) volume
  simp only [he, integral_neg] at h
  linarith

/-- Isotropy eliminates the mixed entry and identifies both diagonal entries
with the radial integral in (89). -/
theorem sky_radial_zero_lag (P : ℝ → ℝ)
    (hi : ∀ i j, Integrable (skyMoment (skyRadial P) i j)) (i j : Fin 2) :
    skyInv 0 (skyMoment (skyRadial P) i j) = (skyDiag (skyR P) i j : ℂ) := by
  have ht := sky_polar_trace P
  have he (k : SkyPlane) : skyDot k k * skyRadial P k =
      skyMoment (skyRadial P) 0 0 k + skyMoment (skyRadial P) 1 1 k := by
    simp [skyDot, Fin.sum_univ_two, skyMoment, add_mul]
  simp_rw [he] at ht
  rw [integral_add (hi 0 0) (hi 1 1), diagonal_equal P] at ht
  have hd : skyWeight * (∫ k, skyMoment (skyRadial P) 1 1 k) = skyR P := by
    unfold skyWeight skyR
    have hx : (∫ k, skyMoment (skyRadial P) 1 1 k) = π * ∫ L in Ioi (0 : ℝ), L^3 * P L := by
      linarith only [ht]
    rw [hx]
    field_simp [Real.pi_ne_zero]
    ring
  have hm : skyMoment (skyRadial P) 1 0 = skyMoment (skyRadial P) 0 1 := by
    funext k
    unfold skyMoment
    rw [mul_comm (k 1) (k 0)]
  have hr : skyWeight * (∫ k, skyMoment (skyRadial P) i j k) = skyDiag (skyR P) i j := by
    fin_cases i <;> fin_cases j <;>
      simp [skyDiag, hm, mixed_zero P (hi 0 1), diagonal_equal P, hd]
  rw [← hr]
  simp [skyInv, skyWave, skyDot, integral_complex_ofReal]

end CMBLean
