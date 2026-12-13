import CMBLean.RemapPower
import Mathlib.Analysis.Convolution
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Haar.Unique

/-! Flat-sky synthesis with positive phase and d²k/(2π)².
The coordinates are orthonormal. Squared lengths use the explicit dot
product below, independently of the norm on the function space. -/
noncomputable section
open MeasureTheory
open scoped Real Convolution
namespace CMBLean

abbrev SkyPlane := Fin 2 → ℝ

def skyDot (k r : SkyPlane) : ℝ := ∑ i, k i * r i

def skyWeight : ℝ := 1 / (2 * π)^2

def skyWave (r k : SkyPlane) : ℂ := Complex.exp ((skyDot k r : ℂ) * Complex.I)

def skyInv (r : SkyPlane) (f : SkyPlane → ℝ) : ℂ :=
  (skyWeight : ℂ) * ∫ k, skyWave r k * (f k : ℂ)

def skyConv (f g : SkyPlane → ℝ) (k : SkyPlane) : ℝ :=
  skyWeight * ∫ p, f p * g (k - p)

private theorem wave_integrable (r : SkyPlane) {f : SkyPlane → ℝ} (hf : Integrable f) :
    Integrable (fun k => skyWave r k * (f k : ℂ)) := by
  have hc : Continuous (skyWave r) := by
    unfold skyWave skyDot
    fun_prop
  refine hf.norm.mono' (hc.aestronglyMeasurable.mul hf.ofReal.aestronglyMeasurable) ?_
  filter_upwards with k
  simp [norm_mul, skyWave, Complex.norm_exp]

private theorem wave_split (r k p : SkyPlane) :
    skyWave r k = skyWave r p * skyWave r (k - p) := by
  have hd : skyDot (k - p) r = skyDot k r - skyDot p r := by
    simp [skyDot, sub_mul, Finset.sum_sub_distrib]
  unfold skyWave
  rw [← Complex.exp_add, hd, Complex.ofReal_sub]
  congr 1
  ring

private theorem conv_integrable {f g : SkyPlane → ℝ} (hf : Integrable f) (hg : Integrable g) :
    Integrable (skyConv f g) := by
  exact (hf.integrable_convolution (ContinuousLinearMap.mul ℝ ℝ) hg).const_mul skyWeight

/-- Fubini and translation invariance for the two modulated L¹ spectra. -/
theorem sky_inverse_convolution (r : SkyPlane) {f g : SkyPlane → ℝ}
    (hf : Integrable f) (hg : Integrable g) :
    skyInv r (skyConv f g) = skyInv r f * skyInv r g := by
  let F (k : SkyPlane) := skyWave r k * (f k : ℂ)
  let G (k : SkyPlane) := skyWave r k * (g k : ℂ)
  have h (k : SkyPlane) : skyWave r k * (skyConv f g k : ℂ) =
      (skyWeight : ℂ) * ∫ p, F p * G (k - p) := by
    unfold skyConv
    rw [Complex.ofReal_mul, ← integral_complex_ofReal, mul_left_comm, ← integral_const_mul (skyWave r k)]
    congr 1
    apply integral_congr_ae
    filter_upwards with p
    unfold F G
    rw [wave_split r k p, Complex.ofReal_mul]
    ring
  have hc : (∫ k, ∫ p, F p * G (k - p)) = (∫ k, F k) * ∫ k, G k :=
    integral_convolution (ContinuousLinearMap.mul ℂ ℂ) (wave_integrable r hf) (wave_integrable r hg)
  unfold skyInv
  simp_rw [h]
  rw [integral_const_mul, hc]
  unfold F G
  ring

private theorem inv_sub (r : SkyPlane) {f g : SkyPlane → ℝ}
    (hf : Integrable f) (hg : Integrable g) :
    skyInv r (fun k => f k - g k) = skyInv r f - skyInv r g := by
  unfold skyInv
  simp only [Complex.ofReal_sub, mul_sub]
  rw [integral_sub (wave_integrable r hf) (wave_integrable r hg), mul_sub]

private theorem inv_scale (r : SkyPlane) (a : ℝ) (f : SkyPlane → ℝ) :
    skyInv r (fun k => a * f k) = (a : ℂ) * skyInv r f := by
  unfold skyInv
  simp only [Complex.ofReal_mul, mul_left_comm (skyWave r _) (a : ℂ)]
  rw [integral_const_mul]
  ring

private theorem inv_sum (r : SkyPlane) (f : Fin 2 → SkyPlane → ℝ)
    (hf : ∀ i, Integrable (f i)) :
    skyInv r (fun k => ∑ i, f i k) = ∑ i, skyInv r (f i) := by
  unfold skyInv
  simp only [Complex.ofReal_sum, Finset.mul_sum]
  rw [integral_finset_sum Finset.univ (f := fun i k => skyWave r k * (f i k : ℂ))
    (fun i _ => wave_integrable r (hf i)), Finset.mul_sum]

def skyMoment (C : SkyPlane → ℝ) (i j : Fin 2) (k : SkyPlane) : ℝ :=
  k i * k j * C k

def skyDiag (R : ℝ) (i j : Fin 2) : ℝ := if i = j then R else 0

def skyComponent (C P : SkyPlane → ℝ) (R : ℝ) (i j : Fin 2) (k : SkyPlane) : ℝ :=
  skyConv (skyMoment C i j) (skyMoment P i j) k - skyDiag R i j * skyMoment C i j k

/-- Equation (90) in Cartesian coordinates. C and P are respectively the
temperature and potential spectral densities, radial in the isotropic case. -/
def skyCorrection (C P : SkyPlane → ℝ) (R : ℝ) (k : SkyPlane) : ℝ :=
  skyWeight * (∫ p, skyDot p (k - p) ^ 2 * P (k - p) * C p) -
    skyDot k k * R * C k

theorem sky_lens_variable (C P : SkyPlane → ℝ) (R : ℝ) (k : SkyPlane) :
    skyCorrection C P R k =
      skyWeight * (∫ L, skyDot (k - L) L ^ 2 * P L * C (k - L)) -
        skyDot k k * R * C k := by
  unfold skyCorrection
  rw [← integral_sub_left_eq_self (fun p => skyDot p (k - p) ^ 2 * P (k - p) * C p)
    volume k]
  simp only [sub_sub_cancel]

variable {C P : SkyPlane → ℝ}
  (hC : ∀ i j, Integrable (skyMoment C i j))
  (hP : ∀ i j, Integrable (skyMoment P i j))

include hC hP

private theorem component_integrable (R : ℝ) (i j : Fin 2) :
    Integrable (skyComponent C P R i j) :=
  (conv_integrable (hC i j) (hP i j)).sub ((hC i j).const_mul (skyDiag R i j))

/-- L¹ moments give integrable convolution slices almost everywhere.
There is no pointwise finiteness assumption at exceptional wavevectors. -/
theorem sky_component_sum (R : ℝ) :
    skyCorrection C P R =ᵐ[volume] fun k => ∑ i, ∑ j, skyComponent C P R i j k := by
  have ha (i j : Fin 2) : ∀ᵐ k : SkyPlane,
      Integrable (fun p => skyMoment C i j p * skyMoment P i j (k - p)) :=
    (hC i j).ae_convolution_exists (ContinuousLinearMap.mul ℝ ℝ) (hP i j)
  filter_upwards [ha 0 0, ha 0 1, ha 1 0, ha 1 1] with k h00 h01 h10 h11
  let t (i j : Fin 2) (p : SkyPlane) := skyMoment C i j p * skyMoment P i j (k - p)
  have he (p : SkyPlane) : skyDot p (k - p)^2 * P (k - p) * C p =
      (t 0 0 p + t 0 1 p) + (t 1 0 p + t 1 1 p) := by
    simp only [t, skyMoment, skyDot, Fin.sum_univ_two]
    ring
  unfold skyCorrection
  simp_rw [he]
  unfold t
  rw [integral_add (h00.add'' h01) (h10.add'' h11), integral_add h00 h01, integral_add h10 h11]
  simp [skyComponent, skyConv, skyMoment, skyDot, skyDiag, Fin.sum_univ_two]
  <;> ring

theorem sky_correction_integrable (R : ℝ) : Integrable (skyCorrection C P R) := by
  refine Integrable.congr ?_ (sky_component_sum hC hP R).symm
  exact integrable_finset_sum Finset.univ (f := fun i k => ∑ j, skyComponent C P R i j k)
    (fun i _ => integrable_finset_sum Finset.univ (f := skyComponent C P R i)
      (fun j _ => component_integrable hC hP R i j))

theorem sky_correction_inverse (R : ℝ) (r : SkyPlane) :
    skyInv r (skyCorrection C P R) =
      ∑ i, ∑ j, (skyInv r (skyMoment C i j) * skyInv r (skyMoment P i j) -
        (skyDiag R i j : ℂ) * skyInv r (skyMoment C i j)) := by
  have he : skyInv r (skyCorrection C P R) =
      skyInv r (fun k => ∑ i, ∑ j, skyComponent C P R i j k) := by
    unfold skyInv
    congr 1
    apply integral_congr_ae
    filter_upwards [sky_component_sum hC hP R] with k hk
    rw [hk]
  rw [he, inv_sum r (fun i k => ∑ j, skyComponent C P R i j k)
    (fun i => integrable_finset_sum Finset.univ (f := skyComponent C P R i)
      (fun j _ => component_integrable hC hP R i j))]
  apply Finset.sum_congr rfl
  intro i _
  rw [inv_sum r (skyComponent C P R i) (component_integrable hC hP R i)]
  apply Finset.sum_congr rfl
  intro j _
  unfold skyComponent
  rw [inv_sub r (conv_integrable (hC i j) (hP i j)) ((hC i j).const_mul (skyDiag R i j)),
    inv_scale, sky_inverse_convolution r (hC i j) (hP i j)]

end CMBLean
