import CMBLean.AlignedNewtonian
import CMBLean.AngularRaising
import CMBLean.ShearHierarchy

noncomputable section
namespace CMBLean
open MeasureTheory Metric Filter
open scoped Topology

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- With unit axis k, the trace of the aligned shear contributes only along e.
The screen leaves μ times the screened axis, per unit shear amplitude. -/
theorem aligned_cdm_screen (b : OrthonormalBasis (Fin 3) ℝ V) (k e : V)
    (hk : inner (𝕜 := ℝ) k k = 1) (he : inner (𝕜 := ℝ) e e = 1) :
    screen e (shearEndomorphism b (angularPSTF b 2 k) e) =
      (inner (𝕜 := ℝ) k e) • screen e k := by
  have act : shearEndomorphism b (angularPSTF b 2 k) e =
      (inner (𝕜 := ℝ) k e) • k - (1/3 : ℝ) • e := by
    apply ext_inner_left ℝ
    intro y
    rw [shear_endomorphism_inner, rank_two_bilinear_apply, inner_sub_right,
      inner_smul_right, inner_smul_right]
    have h := congrArg (fun T : RestSpaceForm V 1 => T (fun _ => e))
      (angular_raising_slot b 0 k y hk)
    rw [angular_metric_term_slot, tensor_pstf_in_low_rank b (by decide : 0+1 ≤ 1)] at h
    simp only [ContinuousMultilinearMap.smul_apply, ContinuousMultilinearMap.add_apply,
      ContinuousMultilinearMap.curryLeft_apply, smul_eq_mul, Nat.cast_zero] at h
    have tail : (fun _ : Fin 1 => e) = Fin.cons e (fun _ : Fin 0 => e) := by
      funext i; fin_cases i; rfl
    have metric : tensorMetricInsert b (angularPSTF b 0 k) (Fin.cons y (fun _ : Fin 1 => e)) =
        inner (𝕜 := ℝ) y e := by
      rw [tail, tensor_metric_insert_apply]
      simp [angularPSTF, tensor_pstf_in_low_rank b (by decide : 0 ≤ 1),
        productTensor, ContinuousMultilinearMap.compContinuousLinearMap_apply,
        ContinuousMultilinearMap.mkPiAlgebra_apply]
    have dip : angularPSTF b 1 k (fun _ => e) = inner (𝕜 := ℝ) k e := by
      change diagonal (angularPSTF b 1 k) e = _
      rw [angularPSTF, tensor_pstf_in_low_rank b (by decide), product_tensor_diagonal]
      simp
    rw [dip, metric, ← real_inner_comm k y] at h
    linarith
  rw [act]
  simp only [screen, inner_sub_right, inner_smul_right, he, mul_one, sub_smul, smul_sub, smul_smul]
  abel

/-- CDM coefficients for lowering the incoming rank by two and preserving it. -/
def alignedCDMLowering (m : ℝ) : ℝ := (m-1)^2*m^2*(m+1)/((2*m-3)*(2*m-1)^2*(2*m+1))

def alignedCDMPreserving (m : ℝ) : ℝ := m*(m+1)/((2*m-1)*(2*m+3))

private theorem cdm_coefficients (m : ℝ) (hm : 2 ≤ m) :
    let a := m^2*(m+1)/((2*m-1)*(2*m+1))
    a*((m-1)^2/(4*(m-1)^2-1)) = alignedCDMLowering m ∧
    a-m*((m+1)^2/(4*(m+1)^2-1)) = alignedCDMPreserving m := by
  dsimp only [alignedCDMLowering, alignedCDMPreserving]
  have h₁ : 2*m-3 ≠ 0 := by linarith
  have h₂ : 2*m-1 ≠ 0 := by linarith
  have h₃ : 2*m+1 ≠ 0 := by linarith
  have h₄ : 2*m+3 ≠ 0 := by linarith
  rw [show 4*(m-1)^2-1 = (2*m-3)*(2*m-1) by ring,
      show 4*(m+1)^2-1 = (2*m+1)*(2*m+3) by ring]
  constructor <;> field_simp [h₁,h₂,h₃,h₄] <;> ring

/-- Apply the aligned recurrence to both outgoing Newtonian modes. The screened
shear has a central channel as well as the two shifts of (80). -/
theorem aligned_cdm_mode (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (k e : V)
    (hk : inner (𝕜 := ℝ) k k = 1) (he : inner (𝕜 := ℝ) e e = 1) :
    let m := (n:ℝ)+2
    shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b (n+2) k) 0 1 e =
      alignedCDMLowering m * alignedLambda b n k e +
      alignedCDMPreserving m * alignedLambda b (n+2) k e - m * alignedLambda b (n+4) k e := by
  let m := (n:ℝ)+2
  let a := m^2*(m+1)/((2*m-1)*(2*m+1))
  let μ := inner (𝕜 := ℝ) k e
  have hm : 2 ≤ m := by dsimp [m]; linarith [Nat.cast_nonneg (α := ℝ) n]
  have hN := aligned_newtonian_mode b (n+1) k e hk he
  have lo := aligned_lambda_recurrence b n k e hk he
  have hi := aligned_lambda_recurrence b (n+2) k e hk he
  have h₁ : ((n+1:ℕ):ℝ)+1 = m := by dsimp [m]; push_cast; ring
  have h₂ : (n:ℝ)+1 = m-1 := by dsimp [m]; ring
  have h₃ : ((n+2:ℕ):ℝ)+1 = m+1 := by dsimp [m]; push_cast; ring
  dsimp only at hN lo hi ⊢
  rw [h₁] at hN
  rw [h₂] at lo
  rw [h₃] at hi
  have lift : shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b (n+2) k) 0 1 e =
      μ * accelerationSkyTerm k (angularPSTF b (n+2) k) 0 1 e := by
    simp only [shearSkyTerm, accelerationSkyTerm, zero_mul, one_mul, zero_add,
      aligned_cdm_screen b k e hk he, map_smul, smul_eq_mul, μ]
  rw [lift, hN]
  change μ * (a * alignedLambda b (n+1) k e - m * alignedLambda b (n+3) k e) =
    alignedCDMLowering m * alignedLambda b n k e + alignedCDMPreserving m * alignedLambda b (n+2) k e -
      m * alignedLambda b (n+4) k e
  obtain ⟨hL,hM⟩ := cdm_coefficients m hm
  rw [← hL, ← hM]
  dsimp only [μ,a]
  linear_combination (m^2*(m+1)/((2*m-1)*(2*m+1))) * lo - m * hi

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

/-- Project all three outgoing modes against the same normalized test. -/
theorem aligned_cdm_mode_test {j : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ)
    (k : V) (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V j) :
    let m := (n:ℝ)+2
    skyModeTest U (shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b (n+2) k) 0 1) =
      alignedCDMLowering m * skyModeTest U (diagonal (angularPSTF b n k)) +
      alignedCDMPreserving m * skyModeTest U (diagonal (angularPSTF b (n+2) k)) -
      m * skyModeTest U (diagonal (angularPSTF b (n+4) k)) := by
  let m := (n:ℝ)+2
  let prodMode := fun (i : ℕ) (e : sphere (0 : V) 1) =>
    diagonal (angularPSTF b i k) e.val * diagonal U e.val
  have point (e : sphere (0 : V) 1) :
      shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b (n+2) k) 0 1 e.val * diagonal U e.val =
      alignedCDMLowering m * prodMode n e + alignedCDMPreserving m * prodMode (n+2) e -
      m * prodMode (n+4) e := by
    have he : inner (𝕜 := ℝ) e.val e.val = 1 := by
      rw [real_inner_self_eq_norm_sq, show ‖e.val‖ = 1 from
        (by simpa only [mem_sphere, dist_zero_right] using e.property), one_pow]
    rw [aligned_cdm_mode b n k e.val hk he]
    have diag (i : ℕ) : alignedLambda b i k e.val = diagonal (angularPSTF b i k) e.val :=
      angular_pstf_pairing b (angularPSTF b i k) (tensor_pstf_in_idempotent b _) e.val
    simp only [diag, prodMode, m]
    ring
  have int (i : ℕ) (c : ℝ) : Integrable (fun e => c * prodMode i e) (sphereArea V) :=
    (sky_mode_product_integrable _ U).const_mul c
  have il := int n (alignedCDMLowering m)
  have im := int (n+2) (alignedCDMPreserving m)
  have ih := int (n+4) m
  have ilm : Integrable (fun e => alignedCDMLowering m * prodMode n e +
      alignedCDMPreserving m * prodMode (n+2) e) (sphereArea V) := il.add im
  unfold skyModeTest
  rw [integral_congr_ae (Filter.Eventually.of_forall point), integral_sub ilm ih, integral_add il im]
  simp only [integral_const_mul, prodMode, m]
  ring

/-- Equations (80) and (85) at a common target ℓ=n+4 with three independent
input amplitudes and an arbitrary rank-ℓ PSTF test. -/
theorem aligned_cdm_coefficient (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ)
    (k : V) (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V (n+4))
    (hU : tensorPSTFIn b U = U) (τminus τsame τplus : ℝ) :
    let l := (n:ℝ)+4
    let test := fun (i : ℕ) => skyModeTest U (shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b i k) 0 1)
    τplus * test (n+6) + τminus * test (n+2) + τsame * test (n+4) =
      (((l+1)^2*(l+2)^2*(l+3)/((2*l+1)*(2*l+3)^2*(2*l+5)))*τplus -
       (l-2)*τminus + alignedCDMPreserving l*τsame) * tensorPairing b (angularPSTF b (n+4) k) U := by
  dsimp only
  rw [aligned_cdm_mode_test b (n+4) k hk U, aligned_cdm_mode_test b n k hk U,
      aligned_cdm_mode_test b (n+2) k hk U]
  have off (i : ℕ) (hi : i ≠ n+4) :=
    sky_mode_test_distinct_ranks b (angularPSTF b i k) U hi (tensor_pstf_in_idempotent b _) hU
  simp only [sky_mode_test_same_rank b (angularPSTF b (n+4) k) U (tensor_pstf_in_idempotent b _) hU,
    off _ (show n+4+2 ≠ n+4 by omega), off _ (show n+4+4 ≠ n+4 by omega),
    off _ (show n ≠ n+4 by omega), off _ (show n+2 ≠ n+4 by omega),
    off _ (show n+2+4 ≠ n+4 by omega), mul_zero, add_zero, zero_add, sub_zero, zero_sub]
  simp only [alignedCDMLowering, alignedCDMPreserving, Nat.cast_add, Nat.cast_ofNat]
  ring

/-- The finite-rank identity in (85). -/
theorem aligned_cdm_preserving_identity (n : ℕ) (hn : 2 ≤ n) :
    let m := (n:ℝ)
    m*(m/(2*m-1) - (m+1)^2/(4*(m+1)^2-1) - m^2/(4*m^2-1)) = alignedCDMPreserving m := by
  dsimp only [alignedCDMPreserving]
  have hm : (2:ℝ) ≤ n := by exact_mod_cast hn
  have h₁ : 2*(n:ℝ)-1 ≠ 0 := by linarith
  have h₂ : 2*(n:ℝ)+1 ≠ 0 := by linarith
  have h₃ : 2*(n:ℝ)+3 ≠ 0 := by linarith
  rw [show 4*((n:ℝ)+1)^2-1 = (2*(n:ℝ)+1)*(2*(n:ℝ)+3) by ring,
      show 4*(n:ℝ)^2-1 = (2*(n:ℝ)-1)*(2*(n:ℝ)+1) by ring]
  field_simp [h₁,h₂,h₃] <;> ring

theorem aligned_cdm_preserving_limit :
    Tendsto (fun n : ℕ => alignedCDMPreserving (n:ℝ)) atTop (𝓝 (1/4 : ℝ)) := by
  have h := RCLike.tendsto_add_mul_div_add_mul_atTop_nhds (0:ℝ) (-1) 1 (d := 2) (by norm_num)
  have k := RCLike.tendsto_add_mul_div_add_mul_atTop_nhds (1:ℝ) 3 1 (d := 2) (by norm_num)
  convert h.mul k using 1
  · funext n
    simp only [alignedCDMPreserving, div_mul_div_comm]
    ring
  · norm_num

end CMBLean
