import CMBLean.MultipoleRelabelling

noncomputable section
namespace CMBLean
open MeasureTheory Metric Filter
open scoped Topology

/-- The coefficient of the contraction of the input of rank l+1 in
Paper 1 v5 Eq. (40). The algebraic function is defined at every natural rank. -/
def velocityUpperWeight (l : ℕ) : ℝ := ((l : ℝ) + 1) / (2 * (l : ℝ) + 3)

theorem velocity_upper_deficit (l : ℕ) :
    0 < velocityUpperWeight l ∧ velocityUpperWeight l < 1/2 ∧
    1/2 - velocityUpperWeight l = 1 / (4 * (l : ℝ) + 6) := by
  unfold velocityUpperWeight
  have h : 0 < 2 * (l : ℝ) + 3 := by positivity
  refine ⟨by positivity, (div_lt_iff₀ h).2 (by linarith), ?_⟩
  have k : 0 < 4 * (l : ℝ) + 6 := by positivity
  field_simp [h.ne', k.ne'] <;> ring

theorem velocity_upper_limit :
    Tendsto velocityUpperWeight atTop (𝓝 (1/2)) := by
  have h : Tendsto (fun n : ℕ => (1 + 1 * (n : ℝ)) / (3 + 2 * (n : ℝ)))
      atTop (𝓝 (1/2)) :=
    RCLike.tendsto_add_mul_div_add_mul_atTop_nhds (1 : ℝ) 3 1 (d := 2) (by norm_num)
  convert h using 1
  funext n
  unfold velocityUpperWeight
  rw [one_mul, add_comm (n : ℝ) 1, add_comm (2 * (n : ℝ)) 3]

theorem velocity_upper_four : velocityUpperWeight 4 = 5/11 := by
  norm_num [velocityUpperWeight]

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

private theorem velocity_mode_continuous (b : OrthonormalBasis (Fin 3) ℝ V) {i : ℕ}
    (T : RestSpaceForm V (i+1)) (hT : tensorPSTFIn b T = T) (v : V) (a d : ℝ) :
    Continuous (accelerationSkyTerm v T a d) := by
  have hc {n : ℕ} (A : RestSpaceForm V n) : Continuous (diagonal A) :=
    continuous_iff_continuousAt.mpr fun e => (diagonal_hasFDerivAt A e).continuousAt
  have heq : accelerationSkyTerm v T a d = fun e =>
      a * (inner (𝕜 := ℝ) v e * diagonal T e) +
      d * ((i+1) • diagonal (T.curryLeft v) e -
        inner (𝕜 := ℝ) e v * ((i+1) • diagonal T e)) := by
    funext e
    simp only [accelerationSkyTerm, pstf_sky_screen_derivative b T hT,
      angular_pstf_pairing b T hT, angular_pstf_pairing b _ (pstf_curry_left_fixed b T hT v)]
  rw [heq]
  simp only [nsmul_eq_mul]
  exact (continuous_const.mul ((continuous_const.inner continuous_id).mul (hc T))).add
    (continuous_const.mul ((continuous_const.mul (hc _)).sub
      ((continuous_id.inner continuous_const).mul (continuous_const.mul (hc T)))))

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

-- T i is the coefficient of rank i+1. Multiplying the constant by v·e
-- gives only a dipole, which disappears against every test of rank m+2.
private theorem velocity_sum_test (b : OrthonormalBasis (Fin 3) ℝ V)
    (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm V (i+1))
    (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i) (c : ℝ) (v : V)
    (m : ℕ) (U : RestSpaceForm V (m+2)) (hU : tensorPSTFIn b U = U) (a d : ℝ) :
    skyModeTest U (fun e => a * (inner (𝕜 := ℝ) v e * finiteTemperatureSky s T c e) +
      d * fderiv ℝ (finiteTemperatureSky s T c) e (screen e v)) =
      ∑ i ∈ s, skyModeTest U (accelerationSkyTerm v (T i) a d) := by
  let f := fun e => ∑ i ∈ s, accelerationSkyTerm v (T i) a d e
  have hc := fun i (hi : i ∈ s) => velocity_mode_continuous b (T i) (hT i hi) v a d
  have hf : Continuous f := continuous_finset_sum s hc
  have point : (fun e => a * (inner (𝕜 := ℝ) v e * finiteTemperatureSky s T c e) +
      d * fderiv ℝ (finiteTemperatureSky s T c) e (screen e v)) =
      fun e => f e - inner (𝕜 := ℝ) ((-(a*c)) • v) e := by
    funext e
    have hd := HasFDerivAt.sum (u := s) (fun i _ => diagonal_hasFDerivAt (T i) e)
    have h := hd.const_add c
    unfold finiteTemperatureSky
    rw [h.fderiv, ContinuousLinearMap.sum_apply, real_inner_smul_left]
    simp only [f, accelerationSkyTerm, diagonal_fderiv, Finset.sum_add_distrib,
      mul_add, Finset.mul_sum]
    ring
  rw [point, common_label_higher_test b m U hU _ f hf]
  have hu : Continuous (diagonal U) :=
    continuous_iff_continuousAt.mpr fun x => (diagonal_hasFDerivAt U x).continuousAt
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  have hi (i : ℕ) (h : i ∈ s) : Integrable (fun e : sphere (0 : V) 1 =>
      accelerationSkyTerm v (T i) a d e.val * diagonal U e.val) (sphereArea V) :=
    (((hc i h).comp continuous_subtype_val).mul
      (hu.comp continuous_subtype_val)).integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _)
  simp only [f, skyModeTest, Finset.sum_mul]
  rw [integral_finset_sum s hi, Finset.sum_div]

/-- Joint projection of radial multiplication and screened differentiation.
The two neighbouring ranks can enter or leave the finite set independently. -/
theorem finite_velocity_projection (b : OrthonormalBasis (Fin 3) ℝ V)
    (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm V (i+1))
    (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i) (c : ℝ) (v : V)
    (m : ℕ) (U : RestSpaceForm V (m+2)) (hU : tensorPSTFIn b U = U) (a d : ℝ) :
    let l := (m : ℝ) + 2
    skyModeTest U (fun e => a * (inner (𝕜 := ℝ) v e * finiteTemperatureSky s T c e) +
      d * fderiv ℝ (finiteTemperatureSky s T c) e (screen e v)) =
      (if m ∈ s then (a-d*(l-1)) * tensorPairing b (accelerationRaised b v (T m)) U else 0) +
      (if m+2 ∈ s then (a+d*(l+2)) * velocityUpperWeight (m+2) *
        tensorPairing b ((T (m+2)).curryLeft v) U else 0) := by
  intro l
  let lo := (a-d*(l-1)) * tensorPairing b (accelerationRaised b v (T m)) U
  let hi := (a+d*(l+2)) * velocityUpperWeight (m+2) * tensorPairing b ((T (m+2)).curryLeft v) U
  have point (i : ℕ) (hs : i ∈ s) : skyModeTest U (accelerationSkyTerm v (T i) a d) =
      (if m = i then lo else 0) + (if m+2 = i then hi else 0) := by
    by_cases h : m = i
    · subst i
      rw [acceleration_raised_mode_test b m v (T m) U (hT m hs) hU, if_pos rfl,
        if_neg (show m+2 ≠ m by omega)]
      dsimp only [lo, l]
      ring
    by_cases k : m+2 = i
    · subst i
      rw [acceleration_contracted_mode_test b (m+2) v (T (m+2)) U (hT _ hs) hU,
        if_neg h, if_pos rfl]
      simp only [hi, l, velocityUpperWeight, Nat.cast_add, Nat.cast_ofNat, div_eq_mul_inv]
      ring
    rw [acceleration_other_mode_test b i v (T i) U (hT i hs) hU (by omega) (by omega),
      if_neg h, if_neg k, add_zero]
  rw [velocity_sum_test b s T hT c v m U hU a d, Finset.sum_congr rfl point,
    Finset.sum_add_distrib]
  simp only [Finset.sum_ite_eq, lo, hi]

/-- Angular factor of the explicit velocity products in v5 Eq. (40), l=m+4.
The collision law and the prefactor are separate inputs. -/
theorem finite_velocity_product (b : OrthonormalBasis (Fin 3) ℝ V)
    (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm V (i+1))
    (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i) (c : ℝ) (v : V)
    (m : ℕ) (U : RestSpaceForm V (m+4)) (hU : tensorPSTFIn b U = U) :
    skyModeTest U (fun e => inner (𝕜 := ℝ) v e * finiteTemperatureSky s T c e) =
      (if m+2 ∈ s then tensorPairing b (accelerationRaised b v (T (m+2))) U else 0) +
      (if m+4 ∈ s then velocityUpperWeight (m+4) *
        tensorPairing b ((T (m+4)).curryLeft v) U else 0) := by
  simpa only [zero_mul, sub_zero, add_zero, one_mul] using
    finite_velocity_projection b s T hT c v (m+2) U hU 1 0

end CMBLean
