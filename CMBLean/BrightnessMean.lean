import CMBLean.SkyTails
import CMBLean.LowVelocity
import CMBLean.BrightnessLiouville

/-! Paper 1 v5, Eqs. (14)–(15) and the linear part of (36)–(37).
Write y = T(e)/T_R and m = ⟨y⟩. The temperature sky is y/m - 1.
The fourth-power law is bolometric. No spectral shape is assumed. -/

noncomputable section
namespace CMBLean
open MeasureTheory Metric

/-- Subtract integrable energy moments before normalising. -/
theorem brightness_energy_contrast (f g : ℝ → ℝ)
    (hf : IntegrableOn (fun E => E^3 * f E) (Set.Ioi (0 : ℝ)))
    (hg : IntegrableOn (fun E => E^3 * g E) (Set.Ioi (0 : ℝ)))
    {a T R : ℝ} (ha : 0 < a) (hr : 0 < R)
    (hT : (∫ E in Set.Ioi (0 : ℝ), E^3 * f E) = a * T^4)
    (hR : (∫ E in Set.Ioi (0 : ℝ), E^3 * g E) = a * R^4) :
    (∫ E in Set.Ioi (0 : ℝ), E^3 * (f E - g E)) / (a * R^4) = (T/R)^4 - 1 := by
  simp only [mul_sub]
  rw [integral_sub hf hg, hT, hR, div_pow]
  field_simp
  ring

/-- Polynomial remainder on the nonnegative fourth-root branch. -/
theorem brightness_root_error {y ε : ℝ} (hy : 0 ≤ y) (hx : |y^4 - 1| ≤ ε) :
    0 ≤ 3/4 + (1/4)*y^4 - y ∧ 3/4 + (1/4)*y^4 - y ≤ ε^2 := by
  constructor
  · rw [show 3/4 + (1/4)*y^4 - y = (y-1)^2 * (y^2+2*y+3)/4 by ring]
    positivity
  · refine le_trans ?_ (sq_le_sq' (abs_le.mp hx).1 (abs_le.mp hx).2)
    apply sub_nonneg.mp
    rw [show (y^4-1)^2 - (3/4 + (1/4)*y^4 - y) =
      (y-1)^2 * (y^6+2*y^5+3*y^4+4*y^3+11/4*y^2+3/2*y+1/4) by ring]
    positivity

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

private theorem bm_int {f : sphere (0 : V) 1 → ℝ} (h : Continuous f) :
    Integrable f (sphereArea V) := by
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  exact h.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

/-- The mean temperature and bolometric temperature agree through first order. -/
theorem brightness_mean_gap (b : OrthonormalBasis (Fin 3) ℝ V)
    (y : sphere (0 : V) 1 → ℝ) (hc : Continuous y) {m ε : ℝ}
    (hy : ∀ e, 0 ≤ y e) (hx : ∀ e, |y e ^ 4 - 1| ≤ ε)
    (h4 : (∫ e, y e ^ 4 ∂sphereArea V) = 4 * Real.pi)
    (hm : (∫ e, y e ∂sphereArea V) = 4 * Real.pi * m) :
    0 ≤ 1 - m ∧ 1 - m ≤ ε^2 := by
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  let r := fun e => 3/4 + (1/4)*y e ^ 4 - y e
  have hi := bm_int hc
  have hj : Integrable (fun e => (1/4)*y e ^ 4) (sphereArea V) :=
    (bm_int (hc.pow 4)).const_mul (1/4 : ℝ)
  have hs : Integrable (fun e => 3/4 + (1/4)*y e ^ 4) (sphereArea V) :=
    (integrable_const (3/4 : ℝ)).add hj
  have hk : Integrable r (sphereArea V) := hs.sub hi
  have he : (∫ e, r e ∂sphereArea V) = 4 * Real.pi * (1-m) := by
    unfold r
    rw [integral_sub hs hi, integral_add (integrable_const (3/4 : ℝ)) hj,
      sphere_area_integral_const b, integral_const_mul, h4, hm]
    ring
  have h0 : 0 ≤ ∫ e, r e ∂sphereArea V :=
    integral_nonneg fun e => (brightness_root_error (hy e) (hx e)).1
  have h1 := integral_mono hk (integrable_const (ε^2))
    (fun e => (brightness_root_error (hy e) (hx e)).2)
  rw [he] at h0
  rw [he, sphere_area_integral_const b] at h1
  have hp : 0 < 4 * Real.pi := by positivity
  refine ⟨nonneg_of_mul_nonneg_right h0 hp, ?_⟩
  exact le_of_not_gt fun h => (not_lt_of_ge h1) (mul_lt_mul_of_pos_left h hp)

/-- Pointwise comparison with the brightness normalisation used in Eq. (15). -/
theorem brightness_temperature_error {m y ε : ℝ} (hy : 0 ≤ y)
    (hx : |y^4 - 1| ≤ ε) (hs : ε ≤ 1/2) (hm : 0 ≤ 1-m ∧ 1-m ≤ ε^2) :
    1/2 ≤ m ∧ |y/m - 1 - (y^4-1)/4| ≤ 6*ε^2 := by
  have hn := (abs_nonneg _).trans hx
  have hl : 1/2 ≤ m := by nlinarith [hm.2]
  have hp : 0 < m := by linarith
  have hr := brightness_root_error hy hx
  have hu : 3/4 + (1/4)*y^4 ≤ 2 := by linarith [(abs_le.mp hx).2]
  have hb := mul_nonneg hm.1 (show 0 ≤ 3/4 + (1/4)*y^4 by positivity)
  have hc := mul_le_mul hm.2 hu (by positivity) (sq_nonneg ε)
  have hd := mul_le_mul_of_nonneg_right hl (sq_nonneg ε)
  refine ⟨hl, abs_le.mpr ⟨?_, ?_⟩⟩
  · rw [le_sub_iff_add_le, le_sub_iff_add_le, le_div_iff₀ hp]
    linarith [hr.2, sq_nonneg ε]
  · rw [sub_le_iff_le_add, sub_le_iff_le_add, div_le_iff₀ hp]
    linarith [hr.1]

/-- The constant term drops out against every positive-rank PSTF test.
P denotes directional brightness. Supply the pointwise error with
y⁴ = 4π P/ρ. M bounds the absolute value of the fixed test on the sphere. -/
theorem brightness_projection_error (b : OrthonormalBasis (Fin 3) ℝ V)
    {l : ℕ} (hl : 0 < l) (U : RestSpaceForm V l) (hU : tensorPSTFIn b U = U)
    (τ P : V → ℝ) (ht : Continuous τ) (hp : Continuous P)
    {ρ ε M : ℝ}
    (he : ∀ e : sphere (0 : V) 1, |τ e.val - (4*Real.pi*P e.val/ρ-1)/4| ≤ 6*ε^2)
    (hu : ∀ e : sphere (0 : V) 1, |diagonal U e.val| ≤ M) :
    |skyModeTest U τ - Real.pi/ρ * skyModeTest U P| ≤
      4*Real.pi*(6*ε^2*M) / skyDelta l := by
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  have hd : Continuous (diagonal U) :=
    continuous_iff_continuousAt.mpr fun x => (diagonal_hasFDerivAt U x).continuousAt
  have hc : Continuous (fun e : sphere (0 : V) 1 => diagonal U e.val) :=
    hd.comp continuous_subtype_val
  have hi : Integrable (fun e : sphere (0 : V) 1 => τ e.val * diagonal U e.val)
      (sphereArea V) := bm_int ((ht.comp continuous_subtype_val).mul hc)
  have hj : Integrable (fun e : sphere (0 : V) 1 => Real.pi/ρ * (P e.val * diagonal U e.val))
      (sphereArea V) := (bm_int ((hp.comp continuous_subtype_val).mul hc)).const_mul (Real.pi/ρ)
  have hk : Integrable (fun e : sphere (0 : V) 1 => (1/4)*diagonal U e.val)
      (sphereArea V) := (bm_int hc).const_mul (1/4 : ℝ)
  have hs : Integrable (fun e : sphere (0 : V) 1 =>
      Real.pi/ρ * (P e.val * diagonal U e.val) - (1/4)*diagonal U e.val)
      (sphereArea V) := hj.sub hk
  let r := fun e : sphere (0 : V) 1 => τ e.val * diagonal U e.val -
    (Real.pi/ρ * (P e.val * diagonal U e.val) - (1/4)*diagonal U e.val)
  have hr : Integrable r (sphereArea V) := hi.sub hs
  have bound (e) : |r e| ≤ 6*ε^2*M := by
    rw [show r e = (τ e.val - (4*Real.pi*P e.val/ρ-1)/4)*diagonal U e.val by
      unfold r; ring, abs_mul]
    exact mul_le_mul (he e) (hu e) (abs_nonneg _) (by positivity)
  have h := integral_mono hr.abs (integrable_const (6*ε^2*M)) bound
  rw [sphere_area_integral_const b] at h
  have ha : |∫ e, r e ∂sphereArea V| ≤ 4*Real.pi*(6*ε^2*M) :=
    (abs_integral_le_integral_abs).trans h
  unfold r at ha
  rw [integral_sub hi hs, integral_sub hj hk, integral_const_mul, integral_const_mul,
    sphere_stf_mean_zero b hl U hU, mul_zero, sub_zero] at ha
  unfold skyModeTest
  rw [← mul_div_assoc, ← sub_div, abs_div, abs_of_pos (sky_delta_pos l)]
  exact div_le_div_of_nonneg_right ha (sky_delta_pos l).le

/-- Convert the first two brightness coefficients to flux and stress. -/
theorem brightness_low_factors {ρ : ℝ} (hρ : 0 < ρ) (p q : ℝ) :
    Real.pi/ρ*p = 3*(skyDelta 1*p)/(4*ρ) ∧
    Real.pi/ρ*q = 15*(skyDelta 2*q)/(8*ρ) := by
  rw [sky_delta_succ 1, sky_delta_succ 0, sky_delta_zero]
  constructor <;> push_cast <;> field_simp <;> ring

/-- A first-order kinematic weight makes the discarded error cubic. -/
theorem brightness_product_error {w r K L ε : ℝ}
    (hw : |w| ≤ K*ε) (hr : |r| ≤ L*ε^2) :
    |w*r| ≤ K*L*ε^3 := by
  rw [abs_mul]
  convert mul_le_mul hw hr (abs_nonneg _) ((abs_nonneg _).trans hw) using 1
  ring

/-- Equal-area zones with temperatures 1 ± s have mean one. -/
theorem brightness_two_zones {s : ℝ} (hs : 0 < s) (hu : s < 1) :
    0 < 1-s ∧ ((1+s)+(1-s))/2 = 1 ∧
    ((1+s)^4+(1-s)^4)/2 = 1+6*s^2+s^4 ∧ 1 < 1+6*s^2+s^4 := by
  exact ⟨by linarith, by ring, by ring, by nlinarith [sq_pos_of_pos hs, sq_nonneg (s^2)]⟩

/-- Logarithmic derivative of the bolometric mean along one parameter. -/
theorem brightness_log_rate {R B : ℝ → ℝ} {a t u v : ℝ}
    (ha : 0 < a) (hr : 0 < R t) (h : B = fun x => a * R x ^ 4)
    (hR : HasDerivAt R u t) (hB : HasDerivAt B v t) :
    v / (4 * B t) = u / R t := by
  subst B
  rw [hB.unique ((hR.pow 4).const_mul a)]
  norm_num
  field_simp
  ring

/-- Spatial streaming averaged in a transported orthonormal frame.
D i is the derivative sky along b i. SkyTails supplies the interchange
with the dipole projection under its domination hypotheses. -/
theorem brightness_streaming_mean (b : OrthonormalBasis (Fin 3) ℝ V)
    (D : Fin 3 → V → ℝ) (hc : ∀ i, Continuous (D i)) :
    (∫ e : sphere (0 : V) 1, ∑ i, D i e.val * inner (𝕜 := ℝ) (b i) e.val ∂sphereArea V) =
      (4*Real.pi/3) * ∑ i, skyModeTest (velocityDipole (b i)) (D i) := by
  have hi (i : Fin 3) : Integrable (fun e : sphere (0 : V) 1 =>
      D i e.val * inner (𝕜 := ℝ) (b i) e.val) (sphereArea V) :=
    bm_int (((hc i).comp continuous_subtype_val).mul (continuous_const.inner continuous_subtype_val))
  have hv (i : Fin 3) (x : V) :
      diagonal (velocityDipole (b i)) x = inner (𝕜 := ℝ) (b i) x := by
    rw [velocityDipole, product_tensor_diagonal]
    simp
  rw [integral_finset_sum Finset.univ (fun i _ => hi i), Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  have hδ : skyDelta 1 = 4*Real.pi/3 := by
    rw [sky_delta_succ 0, sky_delta_zero]
    push_cast
    ring
  simp only [skyModeTest, hv, hδ]
  field_simp [Real.pi_pos.ne']
  ring

/-- In the divided, linear balance let Z comprise the zero-mean time
derivative and redshift anisotropies. Keep the collision integral separate. -/
theorem brightness_mean_rate (b : OrthonormalBasis (Fin 3) ℝ V)
    (D : Fin 3 → V → ℝ) (hc : ∀ i, Continuous (D i))
    (Z C : sphere (0 : V) 1 → ℝ) (hz : Integrable Z (sphereArea V))
    (hC : Integrable C (sphereArea V)) (hz0 : (∫ e, Z e ∂sphereArea V) = 0)
    (hC0 : (∫ e, C e ∂sphereArea V) = 0)
    {t θ : ℝ} (h : ∀ e : sphere (0 : V) 1,
      t + θ/3 + (∑ i, D i e.val * inner (𝕜 := ℝ) (b i) e.val) = C e - Z e) :
    t = -θ/3 - (∑ i, skyModeTest (velocityDipole (b i)) (D i))/3 := by
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  let S := fun e : sphere (0 : V) 1 => ∑ i, D i e.val * inner (𝕜 := ℝ) (b i) e.val
  have hi : Integrable S (sphereArea V) := by
    apply bm_int
    exact continuous_finset_sum _ fun i _ =>
      ((hc i).comp continuous_subtype_val).mul (continuous_const.inner continuous_subtype_val)
  have he : (∫ e, (t + θ/3) + S e ∂sphereArea V) = ∫ e, C e - Z e ∂sphereArea V :=
    integral_congr_ae (Filter.Eventually.of_forall h)
  unfold S at he
  rw [integral_add (integrable_const _) hi, sphere_area_integral_const b,
    brightness_streaming_mean b D hc, integral_sub hC hz, hC0, hz0] at he
  apply mul_left_cancel₀ Real.pi_pos.ne'
  linarith

/-- Subtract the monopole from the linear part of Eq. (36).
g and a are the directional log-temperature gradient and acceleration,
s the contracted shear, d the dipole divergence and L the streaming
derivative including the time derivative of the anisotropy. -/
theorem brightness_mean_subtraction {t θ d g a s L C : ℝ}
    (hm : t = -θ/3 - d/3) (h : t + g + L = -θ/3 - a - s + C) :
    L = d/3 - (g+a) - s + C := by
  linarith

end CMBLean
