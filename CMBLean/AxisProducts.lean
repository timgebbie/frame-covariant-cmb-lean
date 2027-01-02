import CMBLean.SmallRanks
import CMBLean.TracePairs

/-! Paper 1 v5 (v1.2.5), App. J. Separate the common direction from the
scalar radial integral. The direction is fixed before the integration. -/

noncomputable section
namespace CMBLean
open MeasureTheory Filter
open scoped Topology

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- One local source, acceleration or shear, with the shifted multipoles.
The moment exists at each rank. No independence of the two factors is needed. -/
structure AxisProfile where
  target : ℝ
  nonneg : 0 ≤ target
  source : ℝ → ℝ
  sky : ℕ → ℝ → ℝ
  finite : ∀ n, IntegrableOn (fun r : ℝ =>
    4 * Real.pi * r^2 / (2 * Real.pi)^3 * source r * sky n |target - r|) (Set.Ici 0)

def AxisProfile.density (p : AxisProfile) (n : ℕ) (r : ℝ) : ℝ :=
  4 * Real.pi * r^2 / (2 * Real.pi)^3 * p.source r * p.sky n |p.target - r|

def AxisProfile.moment (p : AxisProfile) (n : ℕ) : ℝ :=
  ∫ r in Set.Ici (0 : ℝ), p.density n r

/-- The modulus in the shifted amplitude is exact on a common unit ray. -/
theorem axis_product_shift (k : V) (hk : ‖k‖ = 1) (t r : ℝ) :
    ‖t • k - r • k‖ = |t - r| := by
  rw [← sub_smul, norm_smul, hk, mul_one, Real.norm_eq_abs]

/-- Equal radial data do not determine the shift for distinct axes. -/
theorem axis_product_perpendicular (k q : V) (hk : inner (𝕜 := ℝ) k k = 1)
    (hq : inner (𝕜 := ℝ) q q = 1) (ho : inner (𝕜 := ℝ) k q = 0) :
    ‖k - q‖ ^ 2 = 2 ∧ ‖k - k‖ ^ 2 = 0 := by
  constructor
  · rw [← real_inner_self_eq_norm_sq, inner_sub_left, inner_sub_right, inner_sub_right,
      hk, hq, ho, real_inner_comm, ho]
    norm_num
  · simp

private theorem axis_comm {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (T S : RestSpaceForm V n) : tensorPairing b T S = tensorPairing b S T := by
  simp only [tensor_pairing_eq_inner]
  exact real_inner_comm _ _

private theorem axis_scale {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (c : ℝ) (T S : RestSpaceForm V n) :
    tensorPairing b (c • T) S = c * tensorPairing b T S := by
  simp only [tensorPairing, tensorCoordinates, WithLp.equiv_symm_pi_apply,
    ContinuousMultilinearMap.smul_apply, smul_eq_mul, Finset.mul_sum, mul_assoc]

private theorem axis_shear_action (b : OrthonormalBasis (Fin 3) ℝ V) (k e : V)
    (hk : inner (𝕜 := ℝ) k k = 1) :
    shearEndomorphism b (angularPSTF b 2 k) e =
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

private def axisSlot {n : ℕ} (k : V) (T : RestSpaceForm V n) : RestSpaceForm V (n+1) :=
  ((innerSL ℝ k).smulRight T).uncurryLeft

private theorem axis_slot_pair {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (k : V) (T : RestSpaceForm V n) (U : RestSpaceForm V (n+1))
    (hU : tensorPSTFIn b U = U) :
    tensorPairing b (axisSlot k T) U = tensorPairing b T (U.curryLeft k) := by
  have hs : SlotSymmetric U := by simpa only [hU] using tensor_pstf_in_symmetric b U
  have h := acceleration_raised_pairing b k T U hU
  rw [axis_comm b U, accelerationRaised, tensor_pstf_contraction b b _ _ hU,
    tensor_symmetrize_pairing b _ _ hs] at h
  exact h

/-- Symmetrising the two axis slots removes precisely the metric correction
when paired with a PSTF test, also for rank zero and one input. -/
private theorem axis_top {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (k : V) (hk : inner (𝕜 := ℝ) k k = 1) (T : RestSpaceForm V n)
    (U : RestSpaceForm V (n+2)) (hU : tensorPSTFIn b U = U) :
    tensorPairing b (tensorPSTFIn b (shearSymProduct b (angularPSTF b 2 k) T)) U =
      tensorPairing b T ((U.curryLeft k).curryLeft k) := by
  let σ := angularPSTF b 2 k
  have rep : shearSymProduct b σ T =
      tensorSymmetrize (axisSlot k (axisSlot k T) - (1/3 : ℝ) • tensorMetricInsert b T) := by
    have hs : SlotSymmetric (shearSymProduct b σ T) :=
      (shear_product_representative b σ T).exists.choose_spec.1
    apply symmetric_tensor_diagonal_injective _ _ hs (tensor_symmetrize_symmetric _)
    intro x
    have h := shear_endomorphism_inner b σ x x
    rw [show shearEndomorphism b σ x = _ from axis_shear_action b k x hk,
      inner_sub_right, inner_smul_right, inner_smul_right, show inner (𝕜 := ℝ) x k = inner (𝕜 := ℝ) k x from real_inner_comm _ _,
      rank_two_bilinear_apply] at h
    have hv : (fun _ : Fin 2 => x) = Fin.cons x (fun _ : Fin 1 => x) := by
      funext i
      exact Fin.cases rfl (fun _ => rfl) i
    have hd : diagonal σ x = inner (𝕜 := ℝ) k x * inner (𝕜 := ℝ) k x -
        (1/3 : ℝ) * inner (𝕜 := ℝ) x x := by
      rw [diagonal, hv, ← h]
    have ht : (fun _ : Fin (n+2) => x) = Fin.cons x (Fin.cons x (fun _ : Fin n => x)) := by
      funext i
      exact Fin.cases rfl (fun j => Fin.cases rfl (fun _ => rfl) j) i
    rw [shear_sym_product_diagonal, hd, tensor_symmetrize_diagonal]
    have hm : diagonal (tensorMetricInsert b T) x = inner (𝕜 := ℝ) x x * diagonal T x := by
      unfold diagonal
      rw [ht, tensor_metric_insert_apply]
    change _ = inner (𝕜 := ℝ) k x * (inner (𝕜 := ℝ) k x * diagonal T x) -
      (1/3 : ℝ) * diagonal (tensorMetricInsert b T) x
    rw [hm]
    ring
  have hs : SlotSymmetric U := by simpa only [hU] using tensor_pstf_in_symmetric b U
  have ht : tensorMetricTrace b U = 0 := by simpa only [hU] using tensor_pstf_in_trace_zero b U
  have sub (A B : RestSpaceForm V (n+2)) :
      tensorPairing b (A-B) U = tensorPairing b A U - tensorPairing b B U := by
    simp only [tensorPairing, tensorCoordinates, WithLp.equiv_symm_pi_apply,
      ContinuousMultilinearMap.sub_apply, sub_mul, Finset.sum_sub_distrib]
  rw [tensor_pstf_contraction b b _ _ hU, rep, tensor_symmetrize_pairing b _ _ hs,
    sub, axis_scale, tensor_metric_insert_tracefree_pairing b T U ht, mul_zero, sub_zero,
    axis_slot_pair b k _ U hU, axis_slot_pair b k T _ (pstf_curry_left_fixed b U hU k)]

private theorem axis_bottom {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (k : V) (hk : inner (𝕜 := ℝ) k k = 1) (T : RestSpaceForm V (n+2))
    (hT : tensorPSTFIn b T = T) :
    shearDouble b (shearEndomorphism b (angularPSTF b 2 k)) T =
      (T.curryLeft k).curryLeft k := by
  have ht : tensorMetricTrace b T = 0 := by simpa only [hT] using tensor_pstf_in_trace_zero b T
  have ex : (T.curryLeft k).curryLeft k =
      ∑ i, inner (𝕜 := ℝ) k (b i) • (T.curryLeft k).curryLeft (b i) := by
    have h := congrArg (T.curryLeft k).curryLeft (b.sum_repr' k)
    simpa only [map_sum, map_smul, real_inner_comm k] using h.symm
  have slot (i : Fin 3) :
      (T.curryLeft (shearEndomorphism b (angularPSTF b 2 k) (b i))).curryLeft (b i) =
        inner (𝕜 := ℝ) k (b i) • (T.curryLeft k).curryLeft (b i) -
        (1/3 : ℝ) • (T.curryLeft (b i)).curryLeft (b i) := by
    rw [axis_shear_action b k _ hk, map_sub, map_smul, map_smul]
    ext x
    rfl
  unfold tensorMetricTrace at ht
  unfold shearDouble
  simp_rw [slot]
  rw [Finset.sum_sub_distrib, ← Finset.smul_sum, ht, smul_zero, sub_zero, ← ex]

/-- J2. The source of rank n produces a unit raising weight at n+1. -/
theorem axis_product_accel_up (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (k : V)
    (U : RestSpaceForm V (n+1)) (hU : tensorPSTFIn b U = U) (p : AxisProfile) :
    (∫ r in Set.Ici (0 : ℝ), tensorPairing b U (accelerationRaised b k (angularPSTF b n k)) *
      p.density n r) = tensorPairing b (angularPSTF b (n+1) k) U * p.moment n := by
  unfold AxisProfile.moment
  rw [integral_const_mul, acceleration_raised_pairing b k _ U hU,
    angular_pstf_pairing b _ (pstf_curry_left_fixed b U hU k),
    angular_pstf_pairing b U hU]
  have h : (fun _ : Fin (n+1) => k) = Fin.cons k (fun _ : Fin n => k) := by
    funext i; exact Fin.cases rfl (fun _ => rfl) i
  unfold diagonal
  rw [ContinuousMultilinearMap.curryLeft_apply, ← h]

/-- J1 and J3. Lower the incoming rank n+1 before integrating. -/
theorem axis_product_accel_down (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (k : V)
    (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V n) (p : AxisProfile) :
    (∫ r in Set.Ici (0 : ℝ), tensorPairing b ((angularPSTF b (n+1) k).curryLeft k) U *
      p.density (n+1) r) = (((n:ℝ)+1)/(2*n+1)) *
        tensorPairing b (angularPSTF b n k) U * p.moment (n+1) := by
  unfold AxisProfile.moment
  rw [integral_const_mul, angular_single_contraction b n k hk, axis_scale]

/-- J4. A rank-two PSTF shear raises by two with unit weight. -/
theorem axis_product_shear_up (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (k : V)
    (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V (n+2))
    (hU : tensorPSTFIn b U = U) (p : AxisProfile) :
    (∫ r in Set.Ici (0 : ℝ), tensorPairing b
      (tensorPSTFIn b (shearSymProduct b (angularPSTF b 2 k) (angularPSTF b n k))) U *
      p.density n r) = tensorPairing b (angularPSTF b (n+2) k) U * p.moment n := by
  unfold AxisProfile.moment
  rw [integral_const_mul, axis_top b k hk _ U hU, angular_pstf_pairing b _
    (pstf_curry_left_fixed b _ (pstf_curry_left_fixed b U hU k) k), angular_pstf_pairing b U hU]
  have h : (fun _ : Fin (n+2) => k) = Fin.cons k (Fin.cons k (fun _ : Fin n => k)) := by
    funext i
    exact Fin.cases rfl (fun j => Fin.cases rfl (fun _ => rfl) j) i
  unfold diagonal
  rw [ContinuousMultilinearMap.curryLeft_apply, ContinuousMultilinearMap.curryLeft_apply, ← h]

/-- J1 and J5. The trace part of the shear vanishes on the incoming PSTF tensor. -/
theorem axis_product_shear_down (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (k : V)
    (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V n) (p : AxisProfile) :
    (∫ r in Set.Ici (0 : ℝ), tensorPairing b
      (shearDouble b (shearEndomorphism b (angularPSTF b 2 k)) (angularPSTF b (n+2) k)) U *
      p.density (n+2) r) = (((n:ℝ)+1)*(n+2)/((2*n+1)*(2*n+3))) *
        tensorPairing b (angularPSTF b n k) U * p.moment (n+2) := by
  unfold AxisProfile.moment
  rw [integral_const_mul, axis_bottom b k hk (angularPSTF b (n+2) k) (tensor_pstf_in_idempotent b _),
    angular_double_contraction b n k hk, axis_scale]

def axisAccelWeight (l : ℝ) := (l+1)*(l+2)/(2*l+3) * ((l+1)/(2*l+1))
def axisShearWeight (l : ℝ) :=
  (l+3)*((l+1)*(l+2)/((2*l+3)*(2*l+5))) * ((l+1)*(l+2)/((2*l+1)*(2*l+3)))

/-- J6. The two factors distinguish hierarchy and direction contractions. -/
theorem axis_product_factorise (l : ℝ) :
    axisAccelWeight l = (l+1)^2*(l+2)/((2*l+1)*(2*l+3)) ∧
    axisShearWeight l = (l+1)^2*(l+2)^2*(l+3)/((2*l+1)*(2*l+3)^2*(2*l+5)) := by
  simp only [axisAccelWeight, axisShearWeight, div_eq_mul_inv, mul_inv_rev, pow_two]
  constructor <;> ring

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

/-- Check the longitudinal mixed contribution directly against the App. B
count. The angular source below uses the full screened combination. -/
theorem axis_product_mixed (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (k : V)
    (U : RestSpaceForm V (n+2)) (hU : tensorPSTFIn b U = U)
    (u : Fin (n+2+1) → ℝ) (w : Fin (n+2+1) → Fin (n+2+1) → ℝ)
    (hs : u 0 = 0)
    (hu : ∀ j : Fin (n+2), u j.succ = tensorPairing b
      (shearMixed b (shearEndomorphism b (angularPSTF b 2 k)) (angularPSTF b (n+2) k)) U)
    (hw : ∀ j : Fin (n+2), w 0 j.succ = u j.succ)
    (ht : ∀ i j : Fin (n+2), i < j → w i.succ j.succ = 0) :
    let l := ((n+2 : ℕ) : ℝ)
    skyModeTest U (shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b (n+2) k) 1 0) =
      l/(2*l+1) * u (Fin.succ (0 : Fin (n+2))) + (l+1)/(2*l+3) *
        ((∑ i, u i)/(l+1) - l/(2*l+1) *
          (tracePairSum (n+2+1) w / tracePairSum (n+2+1) (fun _ _ => 1))) := by
  dsimp only
  rw [hu, trace_pair_shear_weight (n := n+2) (by omega) u w _ hs hu
    (fun j => (hw j).trans (hu j)) ht, shear_mixed_mode_test b n
    (angularPSTF b 2 k) (angularPSTF b (n+2) k) U
    (tensor_pstf_in_idempotent b _) (tensor_pstf_in_idempotent b _) hU 1 0]
  norm_num

/-- Eqs. (68) and (J6), with both shifted radial amplitudes. -/
theorem axis_product_newtonian (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (k : V)
    (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V (n+2))
    (hU : tensorPSTFIn b U = U) (p : AxisProfile) :
    let l := (n:ℝ)+2
    p.moment (n+3) * skyModeTest U (accelerationSkyTerm k (angularPSTF b (n+3) k) 0 1) +
    p.moment (n+1) * skyModeTest U (accelerationSkyTerm k (angularPSTF b (n+1) k) 0 1) =
      (axisAccelWeight l * p.moment (n+3) - (l-1)*p.moment (n+1)) *
        tensorPairing b (angularPSTF b (n+2) k) U := by
  dsimp only
  rw [(axis_product_factorise _).1]
  exact aligned_newtonian_coefficient b n k hk U hU _ _

/-- Eqs. (69), (74) and (J6), including both low rows and the diagonal. -/
theorem axis_product_cdm (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (k : V)
    (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V (n+2))
    (hU : tensorPSTFIn b U = U) (p : AxisProfile) :
    let l := (n:ℝ)+2
    let test := fun i => skyModeTest U (shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b i k) 0 1)
    p.moment (n+4) * test (n+4) + p.moment n * test n + p.moment (n+2) * test (n+2) =
      (axisShearWeight l * p.moment (n+4) - (l-2)*p.moment n +
        alignedCDMPreserving l * p.moment (n+2)) * tensorPairing b (angularPSTF b (n+2) k) U := by
  dsimp only
  rw [(axis_product_factorise _).2]
  match n with
  | 0 =>
    have h := small_cdm_quadrupole b k hk U hU (p.moment 0) (p.moment 2) (p.moment 4)
    norm_num [alignedCDMPreserving] at h ⊢
    linarith
  | 1 =>
    have h := small_cdm_octupole b k hk U hU (p.moment 1) (p.moment 3) (p.moment 5)
    norm_num [alignedCDMPreserving] at h ⊢
    linarith
  | m+2 =>
    have h := aligned_cdm_coefficient b m k hk U hU (p.moment (m+2)) (p.moment (m+4)) (p.moment (m+6))
    dsimp only at h
    rw [show ((m+2 : ℕ):ℝ)+2 = (m:ℝ)+4 by push_cast; ring]
    exact h

/-- The common-axis upper weights per target rank, before any integral limit. -/
theorem axis_product_limits :
    Tendsto (fun n : ℕ => axisAccelWeight n / (n:ℝ)) atTop (𝓝 (1/4 : ℝ)) ∧
    Tendsto (fun n : ℕ => axisShearWeight n / (n:ℝ)) atTop (𝓝 (1/16 : ℝ)) := by
  have ratio (a b : ℝ) (d : ℝ) (hd : d ≠ 0) :
      Tendsto (fun n : ℕ => (a+1*(n:ℝ))/(b+d*(n:ℝ))) atTop (𝓝 (1/d)) :=
    RCLike.tendsto_add_mul_div_add_mul_atTop_nhds a b 1 hd
  have a := (ratio 1 3 2 (by norm_num)).mul (ratio 2 0 1 (by norm_num))
  have s := ((ratio 1 3 2 (by norm_num)).mul (ratio 2 5 2 (by norm_num))).mul
    (ratio 3 0 1 (by norm_num))
  constructor
  · convert a.mul angular_contraction_coefficient_limits.1 using 1
    · funext n
      simp only [axisAccelWeight, div_eq_mul_inv, mul_inv_rev]
      ring
    · norm_num
  · convert s.mul angular_contraction_coefficient_limits.2 using 1
    · funext n
      simp only [axisShearWeight, div_eq_mul_inv, mul_inv_rev]
      ring
    · norm_num

end CMBLean
