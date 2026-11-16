import CMBLean.AngularNorm
import Mathlib.Analysis.SpecificLimits.RCLike

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Scalar output of the first identity in (7). -/
theorem angular_single_contraction_zero (b : OrthonormalBasis (Fin 3) ℝ V) (e : V)
    (he : inner (𝕜 := ℝ) e e = 1) :
    (angularPSTF b 1 e).curryLeft e = angularPSTF b 0 e := by
  ext x
  simp only [angularPSTF, tensor_pstf_in_low_rank b (by decide : 1 ≤ 1),
    tensor_pstf_in_low_rank b (by decide : 0 ≤ 1), ContinuousMultilinearMap.curryLeft_apply]
  simp [productTensor, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    ContinuousMultilinearMap.mkPiAlgebra_apply, Fin.prod_univ_succ, he]

private theorem diagonal_first_direction {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ) (e : V) :
    diagonal (T.curryLeft e) e = diagonal T e := by
  change T (Fin.cons e (fun _ => e)) = T (fun _ => e)
  congr 1
  funext i
  exact Fin.cases rfl (fun _ => rfl) i

/-- The first line of (7), as a tensor equality on every remaining slot. -/
theorem angular_single_contraction (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (e : V)
    (he : inner (𝕜 := ℝ) e e = 1) :
    (angularPSTF b (n+1) e).curryLeft e =
      (((n : ℝ)+1)/(2*(n : ℝ)+1)) • angularPSTF b n e := by
  cases n with
  | zero => simpa using angular_single_contraction_zero b e he
  | succ m =>
    let S := angularPSTF b (m+2) e
    let O := angularPSTF b (m+1) e
    have hs : tensorPSTFIn b S = S := tensor_pstf_in_idempotent b _
    have hL := pstf_curry_left_fixed b S hs e
    have symL : SlotSymmetric (S.curryLeft e) := by
      simpa only [hL] using tensor_pstf_in_symmetric b (S.curryLeft e)
    apply symmetric_tensor_diagonal_injective _ _ symL
      (slot_symmetric_smul _ (tensor_pstf_in_symmetric b _) _)
    intro x
    let T := angularPSTF b (m+1) x
    have hT : tensorPSTFIn b T = T := tensor_pstf_in_idempotent b _
    have h := acceleration_pstf_reduction b m T hT e e he
    rw [he, one_mul, acceleration_raised_pairing b e T S hs, angular_pstf_pairing b _
      (pstf_curry_left_fixed b T hT e), diagonal_first_direction, ← angular_pstf_pairing b T hT] at h
    have hswap : tensorPairing b O T = tensorPairing b T O := by
      simp only [tensor_pairing_eq_inner]
      exact real_inner_comm _ _
    change tensorPairing b O T = tensorPairing b T (S.curryLeft e) +
      _ * tensorPairing b O T at h
    rw [hswap, angular_pstf_pairing b O (tensor_pstf_in_idempotent b _) x,
      angular_pstf_pairing b _ hL x] at h
    rw [diagonal_tensor_smul]
    change diagonal (S.curryLeft e) x = _ * diagonal O x
    push_cast
    have hd : 2*(m : ℝ)+3 ≠ 0 := by positivity
    field_simp [hd] at h
    rw [show 2*((m : ℝ)+1)+1 = 2*(m : ℝ)+3 by ring]
    field_simp [hd]
    linear_combination -h

/-- The second line of (7) follows by contracting adjacent ranks in succession. -/
theorem angular_double_contraction (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (e : V)
    (he : inner (𝕜 := ℝ) e e = 1) :
    ((angularPSTF b (n+2) e).curryLeft e).curryLeft e =
      ((((n : ℝ)+1)*((n : ℝ)+2))/((2*(n : ℝ)+1)*(2*(n : ℝ)+3))) • angularPSTF b n e := by
  rw [angular_single_contraction b (n+1) e he]
  ext x
  change _ * (angularPSTF b (n+1) e).curryLeft e x = _ * angularPSTF b n e x
  rw [angular_single_contraction b n e he]
  simp only [ContinuousMultilinearMap.smul_apply, smul_eq_mul, Nat.cast_add, Nat.cast_one]
  rw [show 2*((n : ℝ)+1)+1 = 2*(n : ℝ)+3 by ring]
  simp only [div_eq_mul_inv, mul_inv_rev]
  ring

/-- The quadrupole contracts twice to two thirds of the scalar angular tensor. -/
theorem angular_double_contraction_zero (b : OrthonormalBasis (Fin 3) ℝ V) (e : V)
    (he : inner (𝕜 := ℝ) e e = 1) :
    ((angularPSTF b 2 e).curryLeft e).curryLeft e = (2/3 : ℝ) • angularPSTF b 0 e := by
  simpa only [Nat.cast_zero, mul_zero, zero_add, one_mul] using angular_double_contraction b 0 e he

open Filter Topology in
/-- The high-rank limits stated after (7), for the actual contraction coefficients. -/
theorem angular_contraction_coefficient_limits :
    Tendsto (fun n : ℕ => ((n : ℝ)+1)/(2*(n : ℝ)+1)) atTop (𝓝 (1/2 : ℝ)) ∧
    Tendsto (fun n : ℕ => (((n : ℝ)+1)*((n : ℝ)+2))/((2*(n : ℝ)+1)*(2*(n : ℝ)+3)))
      atTop (𝓝 (1/4 : ℝ)) := by
  have h := RCLike.tendsto_add_mul_div_add_mul_atTop_nhds (1 : ℝ) 1 1 (d := 2) (by norm_num)
  have k := RCLike.tendsto_add_mul_div_add_mul_atTop_nhds (2 : ℝ) 3 1 (d := 2) (by norm_num)
  constructor
  · simpa only [one_mul, add_comm (1 : ℝ)] using h
  · convert h.mul k using 1
    · funext n
      simp only [one_mul]
      rw [div_mul_div_comm]
      ring
    · norm_num

end CMBLean
