import CMBLean.LowVelocity
import CMBLean.AlignedRecurrence
import CMBLean.MultipoleRelabelling

/-! Paper 1 v5 Eq. (38). The unpolarised baryon-frame kernel is an input.
The gain uses normalised solid angle. The loss is the entire incident sky.
The velocity and the temperature anisotropy are both of first order. -/

noncomputable section
namespace CMBLean
open MeasureTheory Metric Filter
open scoped Topology

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

def thomsonKernel (e n : V) : ℝ := 3 * (1 + inner (𝕜 := ℝ) e n ^ 2) / 4

private theorem tg_fixed (b : OrthonormalBasis (Fin 3) ℝ V) (e : V) :
    tensorPSTFIn b (angularPSTF b 2 e) = angularPSTF b 2 e :=
  tensor_pstf_in_idempotent b _

/-- Both the incoming and outgoing directions have unit length. -/
theorem thomson_kernel_split (b : OrthonormalBasis (Fin 3) ℝ V) (e n : V)
    (he : inner (𝕜 := ℝ) e e = 1) (hn : inner (𝕜 := ℝ) n n = 1) :
    thomsonKernel e n = 1 + (3/4) * diagonal (angularPSTF b 2 e) n := by
  have h := aligned_lambda_quadrupole b e n he hn
  rw [alignedLambda, angular_pstf_pairing b _ (tg_fixed b e) n] at h
  rw [thomsonKernel, h]
  ring

/-- The Doppler factor of a unit-energy ray in a spatial baryon tilt. -/
theorem thomson_doppler_rate {M : Type*} [NormedAddCommGroup M] [NormedSpace ℝ M]
    (g : M →L[ℝ] M →L[ℝ] ℝ) (u e w : M)
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1) (he : g e u = 0) (hw : g w u = 0) :
    let D := fun t : ℝ => photonEnergy g (u+e) (boostedObserver g u (t • w))
    D 0 = 1 ∧ HasDerivAt D (-(g w e)) 0 := by
  intro D
  constructor
  · unfold D
    rw [boosted_photon_energy g (u+e) u e ((0 : ℝ) • w) 1 hs hu he (by simp) (by simp)]
    simp [photonBoostGamma]
  · have h := (photon_boost_first_variation g (u+e) u e w 1 hs hu he hw
      (by norm_num) (by simp)).1
    rw [neg_mul, one_mul] at h
    exact h

/-- Along the same ray, in common background temperature units, take a
joint first variation about isotropy. The incident first variation is p
and d is the directional velocity. The mixed product is absent at zero. -/
theorem thomson_baryon_variation (D T B : ℝ → ℝ) {a d p : ℝ} (ha : 0 < a)
    (hD : D 0 = 1) (hT : T 0 = 1) (hd : HasDerivAt D (-d) 0) (ht : HasDerivAt T p 0)
    (h : ∀ᶠ t in 𝓝 (0 : ℝ), 0 < D t ∧ 0 ≤ T t ∧ 0 ≤ B t ∧
      a * B t ^ 4 = D t ^ 4 * (a * T t ^ 4)) :
    HasDerivAt (fun t => B t - 1) (p-d) 0 := by
  have he : (fun t => B t - 1) =ᶠ[𝓝 (0 : ℝ)] (fun t => D t * T t - 1) := by
    filter_upwards [h] with t H
    rw [(bolometric_temperature_boost (D t) a (T t) (B t) H.1 ha H.2.1 H.2.2.1 H.2.2.2).1]
  have hvar := (((hd.mul ht).sub_const 1).congr_of_eventuallyEq he)
  rw [hD, hT] at hvar
  convert hvar using 1
  ring

private theorem tg_unit (e : sphere (0 : V) 1) : inner (𝕜 := ℝ) e.val e.val = 1 := by
  rw [real_inner_self_eq_norm_sq, show ‖e.val‖ = 1 from
    (by simpa only [mem_sphere, dist_zero_right] using e.property), one_pow]

private theorem tg_diag {l : ℕ} (U : RestSpaceForm V l) : Continuous (diagonal U) :=
  continuous_iff_continuousAt.mpr fun x => (diagonal_hasFDerivAt U x).continuousAt

private theorem tg_velocity (v : V) :
    (fun e => inner (𝕜 := ℝ) v e) = diagonal (velocityDipole v) := by
  funext e
  rw [velocityDipole, product_tensor_diagonal]
  simp

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

def thomsonGain (f : V → ℝ) (e : V) : ℝ :=
  (∫ n : sphere (0 : V) 1, thomsonKernel e n.val * f n.val ∂sphereArea V) / (4*Real.pi)

private theorem tg_int {f : V → ℝ} (h : Continuous f) :
    Integrable (fun n : sphere (0 : V) 1 => f n.val) (sphereArea V) := by
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  exact (h.comp continuous_subtype_val).integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)

/-- An arbitrary continuous incident sky contributes only its mean and
the rank-two test. The factor is (3/4) Δ₂/(4π). -/
theorem thomson_gain_projection (b : OrthonormalBasis (Fin 3) ℝ V)
    (f : V → ℝ) (hf : Continuous f) (e : sphere (0 : V) 1) :
    thomsonGain f e.val = (∫ n : sphere (0 : V) 1, f n.val ∂sphereArea V)/(4*Real.pi) +
      (1/10) * skyModeTest (angularPSTF b 2 e.val) f := by
  let U := angularPSTF b 2 e.val
  have hj : Integrable (fun n : sphere (0 : V) 1 => (3/4)*(f n.val * diagonal U n.val))
      (sphereArea V) := (tg_int (hf.mul (tg_diag U))).const_mul (3/4 : ℝ)
  have eqn (n : sphere (0 : V) 1) :
      thomsonKernel e.val n.val * f n.val = f n.val + (3/4)*(f n.val * diagonal U n.val) := by
    rw [thomson_kernel_split b _ _ (tg_unit e) (tg_unit n)]
    unfold U
    ring
  have hδ : skyDelta 2 = 8*Real.pi/15 := by
    rw [sky_delta_succ 1, sky_delta_succ 0, sky_delta_zero]
    push_cast
    ring
  unfold thomsonGain skyModeTest
  simp only [eqn]
  rw [integral_add (tg_int hf) hj, integral_const_mul, hδ]
  unfold U
  field_simp [Real.pi_pos.ne']
  ring

theorem thomson_gain_constant (b : OrthonormalBasis (Fin 3) ℝ V)
    (c : ℝ) (e : sphere (0 : V) 1) :
    thomsonGain (fun _ => c) e.val = c := by
  rw [thomson_gain_projection b _ continuous_const e, sphere_area_integral_const b,
    skyModeTest, integral_const_mul, sphere_stf_mean_zero b (by decide : 0 < 2) _
      (tg_fixed b e.val)]
  simp only [mul_zero, zero_div, add_zero]
  field_simp [Real.pi_pos.ne']

/-- Zero gain for the dipole and every rank above two. -/
theorem thomson_gain_other (b : OrthonormalBasis (Fin 3) ℝ V) {l : ℕ}
    (hl : 0 < l) (hne : l ≠ 2) (U : RestSpaceForm V l) (hU : tensorPSTFIn b U = U)
    (e : sphere (0 : V) 1) : thomsonGain (diagonal U) e.val = 0 := by
  rw [thomson_gain_projection b _ (tg_diag U) e, sphere_stf_mean_zero b hl U hU,
    sky_mode_test_distinct_ranks b U _ hne hU (tg_fixed b e.val)]
  ring

theorem thomson_gain_quadrupole (b : OrthonormalBasis (Fin 3) ℝ V)
    (Q : RestSpaceForm V 2) (hQ : tensorPSTFIn b Q = Q) (e : sphere (0 : V) 1) :
    thomsonGain (diagonal Q) e.val = (1/10)*diagonal Q e.val ∧
    thomsonGain (diagonal Q) e.val - diagonal Q e.val = -(9/10)*diagonal Q e.val := by
  have h : tensorPairing b Q (angularPSTF b 2 e.val) = diagonal Q e.val := by
    rw [← angular_pstf_pairing b Q hQ e.val]
    unfold tensorPairing
    exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  rw [thomson_gain_projection b _ (tg_diag Q) e, sphere_stf_mean_zero b (by decide) Q hQ,
    sky_mode_test_same_rank b Q _ hQ (tg_fixed b e.val), h]
  constructor <;> ring

/-- A unit axial quadrupole evaluated on its own axis rules out unit damping. -/
theorem thomson_damping_witness (b : OrthonormalBasis (Fin 3) ℝ V)
    (e : sphere (0 : V) 1) :
    let f := diagonal (angularPSTF b 2 e.val)
    thomsonGain f e.val - f e.val = -(3/5) ∧ thomsonGain f e.val - f e.val ≠ -f e.val := by
  have h := aligned_lambda_quadrupole b e.val e.val (tg_unit e) (tg_unit e)
  rw [alignedLambda, angular_pstf_pairing b _ (tg_fixed b e.val) e.val,
    tg_unit e] at h
  intro f
  unfold f
  rw [(thomson_gain_quadrupole b _ (tg_fixed b e.val) e).2, h]
  norm_num

/-- The linear source in the original frame, with the mean scattering rate. -/
def thomsonSource (r : ℝ) (v : V) (τ : V → ℝ) (Q : RestSpaceForm V 2) (e : V) : ℝ :=
  r * ((1/10)*diagonal Q e - (τ e - inner (𝕜 := ℝ) v e))

/-- Supply the quadrupole by its T01 tests. A first-order baryon tilt
changes neither these tests nor the monopole. Subtract the tilted sky. -/
theorem thomson_linear_source (b : OrthonormalBasis (Fin 3) ℝ V)
    (r : ℝ) (v : V) (τ : V → ℝ) (ht : Continuous τ)
    (h0 : (∫ n : sphere (0 : V) 1, τ n.val ∂sphereArea V) = 0)
    (Q : RestSpaceForm V 2) (hQ : tensorPSTFIn b Q = Q)
    (hq : ∀ U : RestSpaceForm V 2, tensorPSTFIn b U = U →
      skyModeTest U τ = skyModeTest U (diagonal Q)) (e : sphere (0 : V) 1) :
    r * (thomsonGain (fun n => τ n - inner (𝕜 := ℝ) v n) e.val -
      (τ e.val - inner (𝕜 := ℝ) v e.val)) = thomsonSource r v τ Q e.val := by
  have hv : Continuous (fun n => inner (𝕜 := ℝ) v n) := continuous_const.inner continuous_id
  have hz : (∫ n : sphere (0 : V) 1, inner (𝕜 := ℝ) v n.val ∂sphereArea V) = 0 := by
    have hz := sphere_stf_mean_zero b (by decide : 0 < 1)
      (velocityDipole v) (tensor_pstf_in_low_rank b (by decide) _)
    rw [← tg_velocity v] at hz
    exact hz
  have hg : thomsonGain (fun n => τ n - inner (𝕜 := ℝ) v n) e.val =
      thomsonGain (diagonal Q) e.val := by
    rw [thomson_gain_projection b _ (ht.sub hv) e, integral_sub (tg_int ht) (tg_int hv),
      h0, hz, common_label_higher_test b 0 _ (tg_fixed b e.val) v τ ht,
      hq _ (tg_fixed b e.val), thomson_gain_projection b _ (tg_diag Q) e,
      sphere_stf_mean_zero b (by decide) Q hQ, sub_zero]
  rw [hg, (thomson_gain_quadrupole b Q hQ e).1, thomsonSource]

/-- This supplies the separate vanishing collision integral in BrightnessMean. -/
theorem thomson_collision_mean (b : OrthonormalBasis (Fin 3) ℝ V)
    (r : ℝ) (v : V) (τ : V → ℝ) (ht : Continuous τ)
    (h0 : (∫ n : sphere (0 : V) 1, τ n.val ∂sphereArea V) = 0)
    (Q : RestSpaceForm V 2) (hQ : tensorPSTFIn b Q = Q) :
    (∫ n : sphere (0 : V) 1, thomsonSource r v τ Q n.val ∂sphereArea V) = 0 := by
  have hv : Continuous (fun n => inner (𝕜 := ℝ) v n) := continuous_const.inner continuous_id
  have hi : Integrable (fun n : sphere (0 : V) 1 => (1/10)*diagonal Q n.val)
      (sphereArea V) := (tg_int (tg_diag Q)).const_mul (1/10 : ℝ)
  have hj : Integrable (fun n : sphere (0 : V) 1 => τ n.val - inner (𝕜 := ℝ) v n.val)
      (sphereArea V) := tg_int (ht.sub hv)
  have hz : (∫ n : sphere (0 : V) 1, inner (𝕜 := ℝ) v n.val ∂sphereArea V) = 0 := by
    have hz := sphere_stf_mean_zero b (by decide : 0 < 1)
      (velocityDipole v) (tensor_pstf_in_low_rank b (by decide) _)
    rw [← tg_velocity v] at hz
    exact hz
  unfold thomsonSource
  rw [integral_const_mul, integral_sub hi hj, integral_const_mul,
    sphere_stf_mean_zero b (by decide) Q hQ, integral_sub (tg_int ht) (tg_int hv), h0, hz]
  ring

private theorem tg_test {l : ℕ} (U : RestSpaceForm V l)
    (r : ℝ) (v : V) (τ : V → ℝ) (ht : Continuous τ) (Q : RestSpaceForm V 2) :
    skyModeTest U (thomsonSource r v τ Q) = r * ((1/10)*skyModeTest U (diagonal Q) -
      skyModeTest U (fun n => τ n - inner (𝕜 := ℝ) v n)) := by
  have hv : Continuous (fun n => inner (𝕜 := ℝ) v n) := continuous_const.inner continuous_id
  have hi : Integrable (fun n : sphere (0 : V) 1 =>
      (1/10)*(diagonal Q n.val * diagonal U n.val)) (sphereArea V) :=
    (sky_mode_product_integrable Q U).const_mul (1/10 : ℝ)
  have hj : Integrable (fun n : sphere (0 : V) 1 =>
      (τ n.val - inner (𝕜 := ℝ) v n.val) * diagonal U n.val) (sphereArea V) :=
    tg_int ((ht.sub hv).mul (tg_diag U))
  have eqn (n : V) : thomsonSource r v τ Q n * diagonal U n =
      r * ((1/10)*(diagonal Q n * diagonal U n) -
        (τ n - inner (𝕜 := ℝ) v n) * diagonal U n) := by
    unfold thomsonSource
    ring
  unfold skyModeTest
  simp only [eqn]
  rw [integral_const_mul, integral_sub hi hj, integral_const_mul]
  ring

theorem thomson_dipole_relaxation (b : OrthonormalBasis (Fin 3) ℝ V)
    (r : ℝ) (v : V) (τ : V → ℝ) (ht : Continuous τ)
    (Q : RestSpaceForm V 2) (hQ : tensorPSTFIn b Q = Q) (U : RestSpaceForm V 1) :
    skyModeTest U (thomsonSource r v τ Q) = r * (U (fun _ => v) - skyModeTest U τ) := by
  rw [tg_test U r v τ ht Q, common_label_dipole_test b U v τ ht,
    sky_mode_test_distinct_ranks b Q U (by decide) hQ (tensor_pstf_in_low_rank b (by decide) U)]
  ring

theorem thomson_quadrupole_damping (b : OrthonormalBasis (Fin 3) ℝ V)
    (r : ℝ) (v : V) (τ : V → ℝ) (ht : Continuous τ)
    (Q U : RestSpaceForm V 2) (hU : tensorPSTFIn b U = U)
    (hq : skyModeTest U τ = skyModeTest U (diagonal Q)) :
    skyModeTest U (thomsonSource r v τ Q) = -(9/10)*r*skyModeTest U τ := by
  rw [tg_test U r v τ ht Q, common_label_higher_test b 0 U hU v τ ht, ← hq]
  ring

theorem thomson_higher_loss (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (r : ℝ) (v : V) (τ : V → ℝ) (ht : Continuous τ)
    (Q : RestSpaceForm V 2) (hQ : tensorPSTFIn b Q = Q)
    (U : RestSpaceForm V (m+3)) (hU : tensorPSTFIn b U = U) :
    skyModeTest U (thomsonSource r v τ Q) = -r*skyModeTest U τ := by
  rw [tg_test U r v τ ht Q, common_label_higher_test b (m+1) U hU v τ ht,
    sky_mode_test_distinct_ranks b Q U (by omega) hQ hU]
  ring

end CMBLean
