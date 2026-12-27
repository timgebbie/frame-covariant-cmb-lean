import CMBLean.BrightnessMean
import CMBLean.ThomsonGain

/-! Paper 1 v5, Eq. (36) and the paragraph following Eq. (38).
At one event σ is the cross-section, N the background electron density,
r = σ N the mean rate and δ the fractional electron density perturbation.
The density is a scalar on the local sphere. -/

noncomputable section
namespace CMBLean
open MeasureTheory Metric

/-- Recover the physical rate from the fractional contrast, even at n = 0. -/
theorem density_rate (σ n N : ℝ) (hN : 0 < N) :
    σ * n = σ * N * (1 + (n-N)/N) := by
  field_simp
  ring

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

def ostrikerVishniac (r δ : ℝ) (v e : V) : ℝ :=
  r * δ * inner (𝕜 := ℝ) v e

def densityRemainder (r δ : ℝ) (τ : V → ℝ) (Q : RestSpaceForm V 2) (e : V) : ℝ :=
  r * δ * ((1/10)*diagonal Q e - τ e)

/-- Exact identity for the supplied linear operator with a variable rate.
Only its density dependence is expanded. -/
theorem density_source_split (r δ : ℝ) (v : V) (τ : V → ℝ) (Q : RestSpaceForm V 2) (e : V) :
    thomsonSource (r*(1+δ)) v τ Q e =
      thomsonSource r v τ Q e + ostrikerVishniac r δ v e + densityRemainder r δ τ Q e ∧
    ostrikerVishniac r δ v e + densityRemainder r δ τ Q e = δ * thomsonSource r v τ Q e := by
  unfold thomsonSource ostrikerVishniac densityRemainder
  constructor <;> ring

theorem density_zero_contrast (r : ℝ) (v : V) (τ : V → ℝ) (Q : RestSpaceForm V 2) :
    thomsonSource (r*(1+0)) v τ Q = thomsonSource r v τ Q ∧
    ostrikerVishniac r 0 v = 0 ∧ densityRemainder r 0 τ Q = 0 := by
  refine ⟨by simp, ?_, ?_⟩
  · funext e
    simp [ostrikerVishniac]
  · funext e
    simp [densityRemainder]

/-- With the remaining gain and loss fixed, a coefficient other than one
can pass the reconstruction test only on a vanishing velocity product. -/
theorem density_ov_unique (r δ c : ℝ) (v : V) (τ : V → ℝ) (Q : RestSpaceForm V 2) (e : V) :
    (thomsonSource (r*(1+δ)) v τ Q e =
      thomsonSource r v τ Q e + c * ostrikerVishniac r δ v e + densityRemainder r δ τ Q e) ↔
      c = 1 ∨ ostrikerVishniac r δ v e = 0 := by
  rw [(density_source_split r δ v τ Q e).1]
  constructor
  · intro h
    have hz : (c-1)*ostrikerVishniac r δ v e = 0 := by linarith
    rcases mul_eq_zero.mp hz with hc | hv
    · exact Or.inl (sub_eq_zero.mp hc)
    · exact Or.inr hv
  · rintro (rfl | hz)
    · rw [one_mul]
    · rw [hz, mul_zero]

/-- The total modulation is quadratic under separate first-order bounds. -/
theorem density_quadratic_bound (r δ : ℝ) (v : V) (τ : V → ℝ) (Q : RestSpaceForm V 2)
    (e : V) {K L ε : ℝ} (hd : |δ| ≤ K*ε) (hc : |thomsonSource r v τ Q e| ≤ L*ε) :
    |ostrikerVishniac r δ v e + densityRemainder r δ τ Q e| ≤ K*L*ε^2 := by
  rw [(density_source_split r δ v τ Q e).2, abs_mul]
  calc
    _ ≤ K*ε*(L*ε) := mul_le_mul hd hc (abs_nonneg _) ((abs_nonneg _).trans hd)
    _ = _ := by ring

/-- If H is a separate second-order source sharing the same density factor,
keeping H at the mean density misses precisely δ H. No formula for H is assumed. -/
theorem density_retained_error (r δ H : ℝ) (v : V) (τ : V → ℝ) (Q : RestSpaceForm V 2)
    (e : V) {K L ε : ℝ} (hd : |δ| ≤ K*ε) (hH : |H| ≤ L*ε^2) :
    |(1+δ)*(thomsonSource r v τ Q e + H) -
      (thomsonSource r v τ Q e + ostrikerVishniac r δ v e + densityRemainder r δ τ Q e + H)|
      ≤ K*L*ε^3 := by
  rw [add_assoc (thomsonSource r v τ Q e) (ostrikerVishniac r δ v e),
    (density_source_split r δ v τ Q e).2]
  have h (C : ℝ) : (1+δ)*(C+H) - (C+δ*C+H) = δ*H := by ring
  rw [h]
  exact brightness_product_error hd hH

private theorem density_rest_eq (r δ : ℝ) (τ : V → ℝ) (Q : RestSpaceForm V 2) :
    densityRemainder r δ τ Q = thomsonSource (r*δ) 0 τ Q := by
  funext e
  simp [densityRemainder, thomsonSource]

private theorem density_velocity_eq (r δ : ℝ) (v : V) :
    ostrikerVishniac r δ v = fun e => r*δ * diagonal (velocityDipole v) e := by
  funext e
  rw [ostrikerVishniac, velocityDipole, product_tensor_diagonal]
  simp

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

/-- Start with rest-frame gain minus loss at the actual electron density.
The first-order temperature and baryon conventions are those of ThomsonGain. -/
theorem density_kernel_reconstruction (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ n N : ℝ) (hN : 0 < N) (v : V) (τ : V → ℝ) (ht : Continuous τ)
    (h0 : (∫ u : sphere (0 : V) 1, τ u.val ∂sphereArea V) = 0)
    (Q : RestSpaceForm V 2) (hQ : tensorPSTFIn b Q = Q)
    (hq : ∀ U : RestSpaceForm V 2, tensorPSTFIn b U = U →
      skyModeTest U τ = skyModeTest U (diagonal Q)) (e : sphere (0 : V) 1) :
    σ*n * (thomsonGain (fun u => τ u - inner (𝕜 := ℝ) v u) e.val -
      (τ e.val - inner (𝕜 := ℝ) v e.val)) =
    thomsonSource (σ*N) v τ Q e.val + ostrikerVishniac (σ*N) ((n-N)/N) v e.val +
      densityRemainder (σ*N) ((n-N)/N) τ Q e.val := by
  rw [thomson_linear_source b (σ*n) v τ ht h0 Q hQ hq e, density_rate σ n N hN]
  exact (density_source_split _ _ _ _ _ _).1

/-- Neither part supplies a local collision monopole. -/
theorem density_collision_means (b : OrthonormalBasis (Fin 3) ℝ V)
    (r δ : ℝ) (v : V) (τ : V → ℝ) (ht : Continuous τ)
    (h0 : (∫ u : sphere (0 : V) 1, τ u.val ∂sphereArea V) = 0)
    (Q : RestSpaceForm V 2) (hQ : tensorPSTFIn b Q = Q) :
    (∫ e : sphere (0 : V) 1, ostrikerVishniac r δ v e.val ∂sphereArea V) = 0 ∧
    (∫ e : sphere (0 : V) 1, densityRemainder r δ τ Q e.val ∂sphereArea V) = 0 := by
  constructor
  · rw [density_velocity_eq, integral_const_mul, sphere_stf_mean_zero b (by decide : 0 < 1)
      (velocityDipole v) (tensor_pstf_in_low_rank b (by decide) _), mul_zero]
  · rw [density_rest_eq]
    exact thomson_collision_mean b _ _ τ ht h0 Q hQ

private theorem density_ov_test {l : ℕ} (r δ : ℝ) (v : V) (U : RestSpaceForm V l) :
    skyModeTest U (ostrikerVishniac r δ v) =
      r*δ * skyModeTest U (diagonal (velocityDipole v)) := by
  rw [density_velocity_eq]
  unfold skyModeTest
  simp only [mul_assoc (r*δ)]
  rw [integral_const_mul, mul_div_assoc]

/-- The two local dipole tests cancel at velocity equilibrium. -/
theorem density_dipole_tests (b : OrthonormalBasis (Fin 3) ℝ V)
    (r δ : ℝ) (v : V) (τ : V → ℝ) (ht : Continuous τ)
    (Q : RestSpaceForm V 2) (hQ : tensorPSTFIn b Q = Q) (U : RestSpaceForm V 1) :
    skyModeTest U (ostrikerVishniac r δ v) = r*δ * U (fun _ => v) ∧
    skyModeTest U (densityRemainder r δ τ Q) = -(r*δ) * skyModeTest U τ := by
  constructor
  · rw [density_ov_test, sky_mode_test_same_rank b (velocityDipole v) U
      (tensor_pstf_in_low_rank b (by decide) _) (tensor_pstf_in_low_rank b (by decide) _),
      velocityDipole, tensor_pairing_test_covectors b (fun _ => v) U]
  · have hz := common_label_dipole_test b U 0 τ ht
    simp only [inner_zero_left, sub_zero] at hz
    rw [density_rest_eq, thomson_dipole_relaxation b _ _ τ ht Q hQ U]
    have hu : U (fun _ => (0 : V)) = 0 := by linarith
    rw [hu]
    ring

/-- A density times a velocity remains a local dipole. This says nothing
about multipoles of the integrated signal along different sight lines. -/
theorem density_ov_higher (b : OrthonormalBasis (Fin 3) ℝ V) (r δ : ℝ) (v : V)
    {l : ℕ} (hl : 2 ≤ l) (U : RestSpaceForm V l) (hU : tensorPSTFIn b U = U) :
    skyModeTest U (ostrikerVishniac r δ v) = 0 := by
  rw [density_ov_test, sky_mode_test_distinct_ranks b (velocityDipole v) U (by omega)
    (tensor_pstf_in_low_rank b (by decide) _) hU, mul_zero]

end CMBLean
