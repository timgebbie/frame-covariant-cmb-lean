import CMBLean.AlignedResidual

/-! Paper 1 v5 (v1.2.5), Fig. 3 and Eqs. (69), (70), (72)–(74).
The combined three-input T16 theorem starts at output rank four.
Here the monopole and dipole are treated before assembling the two missing rows.
All calculations are per unit aligned shear, angular term only. -/

noncomputable section
namespace CMBLean
open MeasureTheory Metric

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

theorem small_cdm_monopole (b : OrthonormalBasis (Fin 3) ℝ V) (k : V) :
    shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b 0 k) 0 1 = fun _ => 0 := by
  have h : diagonal (angularPSTF b 0 k) = fun _ : V => (1 : ℝ) := by
    funext e
    rw [← angular_pstf_pairing b (angularPSTF b 0 k) (tensor_pstf_in_idempotent b _) e]
    exact (aligned_lambda_initial b k e).1
  funext e
  simp [shearSkyTerm, h]

/-- The screened derivative of the dipole has two outputs, of ranks one and three. -/
theorem small_cdm_dipole (b : OrthonormalBasis (Fin 3) ℝ V) (k e : V)
    (hk : inner (𝕜 := ℝ) k k = 1) (he : inner (𝕜 := ℝ) e e = 1) :
    shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b 1 k) 0 1 e =
      2/5 * alignedLambda b 1 k e - alignedLambda b 3 k e := by
  have lift : shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b 1 k) 0 1 e =
      inner (𝕜 := ℝ) k e * accelerationSkyTerm k (angularPSTF b 1 k) 0 1 e := by
    simp only [shearSkyTerm, accelerationSkyTerm, zero_mul, one_mul, zero_add,
      aligned_cdm_screen b k e hk he, map_smul, smul_eq_mul]
  have h := aligned_newtonian_mode b 0 k e hk he
  have r := aligned_lambda_recurrence b 1 k e hk he
  norm_num [(aligned_lambda_initial b k e).1] at h
  norm_num at r
  rw [lift, h]
  linear_combination -r - (2/3) * (aligned_lambda_initial b k e).2

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

theorem small_cdm_dipole_test {j : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (k : V) (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V j) :
    skyModeTest U (shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b 1 k) 0 1) =
      2/5 * skyModeTest U (diagonal (angularPSTF b 1 k)) -
      skyModeTest U (diagonal (angularPSTF b 3 k)) := by
  let prodMode := fun (i : ℕ) (e : sphere (0 : V) 1) =>
    diagonal (angularPSTF b i k) e.val * diagonal U e.val
  have point (e : sphere (0 : V) 1) :
      shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b 1 k) 0 1 e.val * diagonal U e.val =
      2/5 * prodMode 1 e - prodMode 3 e := by
    have he : inner (𝕜 := ℝ) e.val e.val = 1 := by
      rw [real_inner_self_eq_norm_sq, show ‖e.val‖ = 1 from
        (by simpa only [mem_sphere, dist_zero_right] using e.property), one_pow]
    rw [small_cdm_dipole b k e.val hk he]
    have diag (i : ℕ) : alignedLambda b i k e.val = diagonal (angularPSTF b i k) e.val :=
      angular_pstf_pairing b (angularPSTF b i k) (tensor_pstf_in_idempotent b _) e.val
    simp only [diag, prodMode]
    ring
  have il : Integrable (fun e => 2/5 * prodMode 1 e) (sphereArea V) :=
    (sky_mode_product_integrable _ U).const_mul (2/5)
  have ih : Integrable (prodMode 3) (sphereArea V) :=
    sky_mode_product_integrable _ U
  unfold skyModeTest
  rw [integral_congr_ae (Filter.Eventually.of_forall point), integral_sub il ih]
  simp only [integral_const_mul, prodMode]
  ring

theorem small_cdm_quadrupole (b : OrthonormalBasis (Fin 3) ℝ V)
    (k : V) (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V 2)
    (hU : tensorPSTFIn b U = U) (τ₀ τ₂ τ₄ : ℝ) :
    let test := fun i => skyModeTest U (shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b i k) 0 1)
    τ₄ * test 4 + τ₀ * test 0 + τ₂ * test 2 =
      (16/49 * τ₄ + 2/7 * τ₂) * tensorPairing b (angularPSTF b 2 k) U := by
  have off (i : ℕ) (hi : i ≠ 2) :=
    sky_mode_test_distinct_ranks b (angularPSTF b i k) U hi (tensor_pstf_in_idempotent b _) hU
  have same := sky_mode_test_same_rank b (angularPSTF b 2 k) U (tensor_pstf_in_idempotent b _) hU
  have zero : skyModeTest U (fun _ => 0) = 0 := by simp [skyModeTest]
  have hi := aligned_cdm_mode_test b 2 k hk U
  have mid := aligned_cdm_mode_test b 0 k hk U
  norm_num [alignedCDMLowering, alignedCDMPreserving, same, off 0 (by decide),
    off 4 (by decide), off 6 (by decide)] at hi mid
  dsimp only
  rw [small_cdm_monopole, zero, hi, mid]
  ring

theorem small_cdm_octupole (b : OrthonormalBasis (Fin 3) ℝ V)
    (k : V) (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V 3)
    (hU : tensorPSTFIn b U = U) (τ₁ τ₃ τ₅ : ℝ) :
    let test := fun i => skyModeTest U (shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b i k) 0 1)
    τ₅ * test 5 + τ₁ * test 1 + τ₃ * test 3 =
      (800/2079 * τ₅ - τ₁ + 4/15 * τ₃) * tensorPairing b (angularPSTF b 3 k) U := by
  have off (i : ℕ) (hi : i ≠ 3) :=
    sky_mode_test_distinct_ranks b (angularPSTF b i k) U hi (tensor_pstf_in_idempotent b _) hU
  have same := sky_mode_test_same_rank b (angularPSTF b 3 k) U (tensor_pstf_in_idempotent b _) hU
  have hi := aligned_cdm_mode_test b 3 k hk U
  have mid := aligned_cdm_mode_test b 1 k hk U
  have lo := small_cdm_dipole_test b k hk U
  norm_num [alignedCDMLowering, alignedCDMPreserving, same, off 1 (by decide),
    off 5 (by decide), off 7 (by decide)] at hi mid lo
  dsimp only
  rw [hi, mid, lo]
  ring

/-- Convert the three independent monic input amplitudes to unit-pole amplitudes. -/
theorem small_cdm_beta (b : OrthonormalBasis (Fin 3) ℝ V)
    (k : V) (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V 3)
    (hU : tensorPSTFIn b U = U) (τ : ℕ → ℝ) :
    let f := fun i => angularNormSq b i k * τ i
    let test := fun i => skyModeTest U (shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b i k) 0 1)
    angularNormSq b 3 k * (τ 5 * test 5 + τ 1 * test 1 + τ 3 * test 3) =
      (40/33 * f 5 - 2/5 * f 1 + 4/15 * f 3) * tensorPairing b (angularPSTF b 3 k) U := by
  dsimp only
  rw [small_cdm_octupole b k hk U hU]
  have step (n : ℕ) := angular_norm_sq_succ b n k hk
  have a := step 1
  have c := step 2
  have d := step 3
  have g := step 4
  norm_num at a c d g
  rw [g, d, c, a]
  ring

/-- Actual sphere tests with unit Legendre amplitudes. CDM less Newtonian is
the sign in the inset. Setting the dipole to zero gives a different ordinate. -/
theorem small_cdm_inset (b : OrthonormalBasis (Fin 3) ℝ V)
    (k : V) (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V 3)
    (hU : tensorPSTFIn b U = U) :
    let τ := fun i => (angularNormSq b i k)⁻¹
    let N := fun i => τ i * skyModeTest U (accelerationSkyTerm k (angularPSTF b i k) 0 1)
    let C := fun i => τ i * skyModeTest U (shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b i k) 0 1)
    let p := tensorPairing b (angularPSTF b 3 k) U
    let scale := angularNormSq b 3 k
    scale * (C 5 + C 1 + C 3 - (N 4 + N 2)) = 28/495 * p ∧
    scale * (C 5 + C 3 - (N 4 + N 2)) = 226/495 * p := by
  let τ := fun i => (angularNormSq b i k)⁻¹
  have hN := aligned_newtonian_beta_coefficient b 1 k hk U hU τ
  have hC := small_cdm_beta b k hk U hU τ
  have hD := small_cdm_beta b k hk U hU (fun i => if i = 1 then 0 else τ i)
  have one (i : ℕ) : angularNormSq b i k * τ i = 1 :=
    mul_inv_cancel₀ (angular_norm_sq_pos b i k hk).ne'
  norm_num [alignedNewtonianPlus, alignedNewtonianMinus, one] at hN hC hD
  dsimp only
  constructor
  · rw [mul_sub, hC, hN]
    ring
  · rw [mul_sub, hD, hN]
    ring

theorem small_cdm_figure :
    let gap := alignedNewtonianResidual 3 - alignedCDMResidual 3
    let keep := alignedCDMPreserving 3
    gap = 104/495 ∧ keep = 4/15 ∧ keep - gap = 28/495 ∧
    keep - gap + alignedCDMMinus 3 = 226/495 ∧ 0 < keep - gap := by
  norm_num [alignedNewtonianResidual, alignedCDMResidual, alignedNewtonianPlus,
    alignedNewtonianMinus, alignedCDMPlus, alignedCDMMinus, alignedCDMPreserving]

end CMBLean
