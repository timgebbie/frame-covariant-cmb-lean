import CMBLean.AlignedRecurrence
import CMBLean.AccelerationHierarchy

noncomputable section
namespace CMBLean
open MeasureTheory Metric

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Screened derivative of an aligned incoming multipole in the Newtonian threading,
per unit acceleration amplitude. Its two outgoing modes have ranks n and n+2. -/
theorem aligned_newtonian_mode (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ)
    (k e : V) (hk : inner (𝕜 := ℝ) k k = 1) (he : inner (𝕜 := ℝ) e e = 1) :
    let m := (n : ℝ)+1
    accelerationSkyTerm k (angularPSTF b (n+1) k) 0 1 e =
      m^2*(m+1)/((2*m-1)*(2*m+1)) * alignedLambda b n k e -
      m * alignedLambda b (n+2) k e := by
  let T := angularPSTF b (n+1) k
  have hT : tensorPSTFIn b T = T := tensor_pstf_in_idempotent b _
  have lower : tensorPairing b (angularPSTF b n e) (T.curryLeft k) =
      (((n:ℝ)+1)/(2*(n:ℝ)+1)) * alignedLambda b n k e := by
    rw [angular_pstf_pairing b _ (pstf_curry_left_fixed b T hT k)]
    dsimp only [T]
    rw [angular_single_contraction b n k hk, diagonal_tensor_smul, alignedLambda,
      angular_pstf_pairing b (angularPSTF b n k) (tensor_pstf_in_idempotent b _) e]
  have der := pstf_sky_screen_derivative (n := n) b T hT e k
  rw [lower, ← real_inner_comm e k] at der
  change (fderiv ℝ (diagonal T) e) (screen e k) =
    (n+1) • _ - inner (𝕜 := ℝ) k e * (n+1) • alignedLambda b (n+1) k e at der
  simp only [nsmul_eq_mul, Nat.cast_add, Nat.cast_one] at der
  have rec := aligned_lambda_recurrence b n k e hk he
  dsimp only at rec ⊢
  simp only [accelerationSkyTerm, zero_mul, one_mul, zero_add]
  rw [der]
  let m : ℝ := (n:ℝ)+1
  have hc : m * (m/(2*(n:ℝ)+1) - m^2/(4*m^2-1)) =
      m^2*(m+1)/((2*m-1)*(2*m+1)) := by
    have small : 2*(n:ℝ)+1 = 2*m-1 := by dsimp [m]; ring
    have den : 4*m^2-1 = (2*m-1)*(2*m+1) := by ring
    have h₁ : 2*m-1 ≠ 0 := by rw [← small]; positivity
    have h₂ : 2*m+1 ≠ 0 := by dsimp [m]; positivity
    rw [small, den]
    field_simp [h₁,h₂] <;> ring
  dsimp only [m] at hc
  rw [← hc]
  linear_combination -((n:ℝ)+1) * rec

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

/-- Normalized sphere test of a single aligned angular derivative against any test rank. -/
theorem aligned_newtonian_mode_test {j : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ)
    (k : V) (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V j) :
    let m := (n:ℝ)+1
    skyModeTest U (accelerationSkyTerm k (angularPSTF b (n+1) k) 0 1) =
      m^2*(m+1)/((2*m-1)*(2*m+1)) * skyModeTest U (diagonal (angularPSTF b n k)) -
      m * skyModeTest U (diagonal (angularPSTF b (n+2) k)) := by
  let m := (n:ℝ)+1
  let c := m^2*(m+1)/((2*m-1)*(2*m+1))
  let prodMode := fun {i : ℕ} (F : RestSpaceForm V i) (e : sphere (0 : V) 1) =>
    diagonal F e.val * diagonal U e.val
  have point (e : sphere (0 : V) 1) :
      accelerationSkyTerm k (angularPSTF b (n+1) k) 0 1 e.val * diagonal U e.val =
      c * prodMode (angularPSTF b n k) e - m * prodMode (angularPSTF b (n+2) k) e := by
    have he : inner (𝕜 := ℝ) e.val e.val = 1 := by
      rw [real_inner_self_eq_norm_sq, show ‖e.val‖ = 1 from
        (by simpa only [mem_sphere, dist_zero_right] using e.property), one_pow]
    rw [aligned_newtonian_mode b n k e.val hk he]
    dsimp only [alignedLambda, prodMode, c, m]
    rw [angular_pstf_pairing b (angularPSTF b n k) (tensor_pstf_in_idempotent b _) e.val,
      angular_pstf_pairing b (angularPSTF b (n+2) k) (tensor_pstf_in_idempotent b _) e.val]
    ring
  have il : Integrable (fun e => c * prodMode (angularPSTF b n k) e) (sphereArea V) :=
    (sky_mode_product_integrable _ U).const_mul c
  have ih : Integrable (fun e => m * prodMode (angularPSTF b (n+2) k) e) (sphereArea V) :=
    (sky_mode_product_integrable _ U).const_mul m
  unfold skyModeTest
  rw [integral_congr_ae (Filter.Eventually.of_forall point), integral_sub il ih]
  simp only [integral_const_mul, prodMode]
  dsimp only [c,m]
  ring

/-- Equation (79) for target ℓ=n+2. The adjacent incoming ranks have independent
amplitudes; the common factor is the normalized pairing against the aligned target. -/
theorem aligned_newtonian_coefficient (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ)
    (k : V) (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V (n+2))
    (hU : tensorPSTFIn b U = U) (τminus τplus : ℝ) :
    let l := (n:ℝ)+2
    τplus * skyModeTest U (accelerationSkyTerm k (angularPSTF b (n+3) k) 0 1) +
    τminus * skyModeTest U (accelerationSkyTerm k (angularPSTF b (n+1) k) 0 1) =
      (((l+1)^2*(l+2)/((2*l+1)*(2*l+3)))*τplus - (l-1)*τminus) *
        tensorPairing b (angularPSTF b (n+2) k) U := by
  rw [aligned_newtonian_mode_test b (n+2) k hk U, aligned_newtonian_mode_test b n k hk U]
  rw [sky_mode_test_same_rank b (angularPSTF b (n+2) k) U (tensor_pstf_in_idempotent b _) hU,
    sky_mode_test_distinct_ranks b (angularPSTF b ((n+2)+2) k) U (by omega) (tensor_pstf_in_idempotent b _) hU,
    sky_mode_test_distinct_ranks b (angularPSTF b n k) U (by omega) (tensor_pstf_in_idempotent b _) hU]
  push_cast
  ring

end CMBLean
