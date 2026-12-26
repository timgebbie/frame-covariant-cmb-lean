import CMBLean.FiniteVelocity

noncomputable section
namespace CMBLean
open MeasureTheory Metric

-- The high-rank sum drops the monopole. Keep it here and evaluate the
-- dipole test on that term before interchanging the finite sum and integral.
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

private theorem dipole_input_continuous (b : OrthonormalBasis (Fin 3) ℝ V) {i : ℕ}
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

private theorem dipole_sum_test (b : OrthonormalBasis (Fin 3) ℝ V)
    (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm V (i+1))
    (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i) (c : ℝ) (v : V)
    (U : RestSpaceForm V 1) (a d : ℝ) :
    skyModeTest U (fun e => a * (inner (𝕜 := ℝ) v e * finiteTemperatureSky s T c e) +
      d * fderiv ℝ (finiteTemperatureSky s T c) e (screen e v)) =
      (a*c) * U (fun _ => v) + ∑ i ∈ s, skyModeTest U (accelerationSkyTerm v (T i) a d) := by
  let f := fun e => ∑ i ∈ s, accelerationSkyTerm v (T i) a d e
  have hc := fun i (hi : i ∈ s) => dipole_input_continuous b (T i) (hT i hi) v a d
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
  rw [point, common_label_dipole_test b U _ f hf]
  have hscale : U (fun _ => (-(a*c)) • v) = -(a*c) * U (fun _ => v) := by
    change diagonal U ((-(a*c)) • v) = -(a*c) * diagonal U v
    rw [diagonal_smul, pow_one]
  rw [hscale, neg_mul, sub_neg_eq_add, add_comm (skyModeTest U f)]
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

omit [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V] in
/-- The derivative kills the monopole pointwise, independently of its size. -/
theorem velocity_monopole_derivative (c : ℝ) (v e : V) :
    fderiv ℝ (fun _ : V => c) e (screen e v) = 0 := by
  simp

/-- Rank one of the finite velocity projection. Index 1 is the quadrupole.
The product on the monopole survives even when the support is empty. -/
theorem finite_velocity_dipole (b : OrthonormalBasis (Fin 3) ℝ V)
    (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm V (i+1))
    (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i) (c : ℝ) (v : V)
    (U : RestSpaceForm V 1) (a d : ℝ) :
    skyModeTest U (fun e => a * (inner (𝕜 := ℝ) v e * finiteTemperatureSky s T c e) +
      d * fderiv ℝ (finiteTemperatureSky s T c) e (screen e v)) =
      a*c * U (fun _ => v) +
      (if 1 ∈ s then ((a+3*d)*2/5) * tensorPairing b ((T 1).curryLeft v) U else 0) := by
  have hU := tensor_pstf_in_low_rank b (by decide : 1 ≤ 1) U
  rw [dipole_sum_test b s T hT c v U a d]
  have point (i : ℕ) (hi : i ∈ s) : skyModeTest U (accelerationSkyTerm v (T i) a d) =
      if 1 = i then ((a+3*d)*2/5) * tensorPairing b ((T 1).curryLeft v) U else 0 := by
    by_cases h : 1 = i
    · subst i
      rw [acceleration_contracted_mode_test b 1 v (T 1) U (hT 1 hi) hU, if_pos rfl]
      simp only [Nat.cast_one]
      ring
    rw [acceleration_other_mode_test b i v (T i) U (hT i hi) hU (by omega) (by omega), if_neg h]
  rw [Finset.sum_congr rfl point]
  simp only [Finset.sum_ite_eq]

/-- The angular piece alone, before adding the common-label Doppler shift. -/
theorem velocity_angular_dipole (b : OrthonormalBasis (Fin 3) ℝ V)
    (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm V (i+1))
    (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i) (c : ℝ) (v : V)
    (U : RestSpaceForm V 1) :
    skyModeTest U (fun e => fderiv ℝ (finiteTemperatureSky s T c) e (screen e v)) =
      if 1 ∈ s then 6/5 * tensorPairing b ((T 1).curryLeft v) U else 0 := by
  have h := finite_velocity_dipole b s T hT c v U 0 1
  norm_num at h
  exact h

/-- Rank-one mode with diagonal v·e. -/
def velocityDipole (v : V) : RestSpaceForm V 1 :=
  productTensor (n := 1) (fun _ => innerSL ℝ v)

omit [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V] in
/-- Split the squared radial velocity on the unit sphere, without normalising v.
The raised tensor is the PSTF projection of the symmetrised product. -/
theorem velocity_square_split (b : OrthonormalBasis (Fin 3) ℝ V) (v e : V)
    (he : inner (𝕜 := ℝ) e e = 1) :
    let Q := accelerationRaised b v (velocityDipole v)
    tensorPSTFIn b Q = Q ∧
      (inner (𝕜 := ℝ) v e)^2 = diagonal Q e + inner (𝕜 := ℝ) v v / 3 := by
  intro Q
  have hQ : tensorPSTFIn b Q = Q := tensor_pstf_in_idempotent b _
  refine ⟨hQ, ?_⟩
  have hT := tensor_pstf_in_low_rank b (by decide : 1 ≤ 1) (velocityDipole v)
  have h := acceleration_pstf_reduction b 0 (velocityDipole v) hT v e he
  have hv (x : V) : diagonal (velocityDipole v) x = inner (𝕜 := ℝ) v x := by
    rw [velocityDipole, product_tensor_diagonal]
    simp
  have hc : diagonal ((velocityDipole v).curryLeft v) e = inner (𝕜 := ℝ) v v := by
    rw [← hv v]
    unfold diagonal
    rw [ContinuousMultilinearMap.curryLeft_apply]
    apply congrArg (velocityDipole v)
    funext i
    fin_cases i
    rfl
  rw [angular_pstf_pairing b _ hT, angular_pstf_pairing b _ hQ,
    angular_pstf_pairing b _ (pstf_curry_left_fixed b _ hT v), hv, hc] at h
  rw [pow_two, h]
  simp only [Nat.cast_zero]
  ring

/-- The sphere test of the velocity square extracts exactly that quadrupole. -/
theorem velocity_square_test (b : OrthonormalBasis (Fin 3) ℝ V) (v : V)
    (U : RestSpaceForm V 2) (hU : tensorPSTFIn b U = U) :
    skyModeTest U (fun e => (inner (𝕜 := ℝ) v e)^2) =
      tensorPairing b (accelerationRaised b v (velocityDipole v)) U := by
  have hT := tensor_pstf_in_low_rank b (by decide : 1 ≤ 1) (velocityDipole v)
  have h := acceleration_raised_mode_test b 0 v (velocityDipole v) U hT hU 1 0
  have hv (x : V) : diagonal (velocityDipole v) x = inner (𝕜 := ℝ) v x := by
    rw [velocityDipole, product_tensor_diagonal]
    simp
  have point : accelerationSkyTerm v (velocityDipole v) 1 0 =
      fun e => (inner (𝕜 := ℝ) v e)^2 := by
    funext e
    simp only [accelerationSkyTerm, hv, zero_mul, add_zero, one_mul, pow_two]
  rw [point] at h
  simpa only [zero_mul, sub_zero, one_mul] using h

/-- v5 Eq. (64) and the qualification following (I10). Changing the input
dipole by minus v adds the positive PSTF square to the angular quadrupole. -/
theorem velocity_dipole_shift (b : OrthonormalBasis (Fin 3) ℝ V) (v : V)
    (D : RestSpaceForm V 1) (U : RestSpaceForm V 2) (hU : tensorPSTFIn b U = U) :
    skyModeTest U (fun e => accelerationSkyTerm v (D - velocityDipole v) 0 1 e -
        accelerationSkyTerm v D 0 1 e) =
      tensorPairing b (accelerationRaised b v (velocityDipole v)) U := by
  have hT := tensor_pstf_in_low_rank b (by decide : 1 ≤ 1) (velocityDipole v)
  have h := acceleration_raised_mode_test b 0 v (velocityDipole v) U hT hU 0 1
  have point : (fun e => accelerationSkyTerm v (D - velocityDipole v) 0 1 e -
      accelerationSkyTerm v D 0 1 e) = fun e => -accelerationSkyTerm v (velocityDipole v) 0 1 e := by
    funext e
    simp only [accelerationSkyTerm, zero_mul, one_mul, zero_add, diagonal_fderiv,
      diagonal_deriv_apply, ContinuousMultilinearMap.sub_apply, Finset.sum_sub_distrib]
    ring
  rw [point]
  have negtest (f : V → ℝ) : skyModeTest U (fun e => -f e) = -skyModeTest U f := by
    simp only [skyModeTest, neg_mul, integral_neg, neg_div]
  rw [negtest, h]
  norm_num

/-- The octupole input at rank two distinguishes pure angular relabelling
from the unnormalised brightness combination of v5 App. I. -/
theorem velocity_quadrupole_weights (b : OrthonormalBasis (Fin 3) ℝ V) (v : V)
    (T : RestSpaceForm V 3) (hT : tensorPSTFIn b T = T)
    (U : RestSpaceForm V 2) (hU : tensorPSTFIn b U = U) :
    skyModeTest U (accelerationSkyTerm v T 0 1) = 12/7 * tensorPairing b (T.curryLeft v) U ∧
    skyModeTest U (accelerationSkyTerm v T (-4) 1) = 0 := by
  constructor
  · rw [acceleration_contracted_mode_test b 2 v T U hT hU]
    norm_num
  · rw [acceleration_contracted_mode_test b 2 v T U hT hU]
    norm_num

end CMBLean
