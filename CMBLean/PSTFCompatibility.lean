import CMBLean.IntrinsicPSTF
import CMBLean.OrthonormalBridge

noncomputable section
namespace CMBLean

theorem tensor_rank_two_coordinates (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) (a : Fin 2 → Fin 3) :
    tensorCoordinates b T a = tensorComponentsIn b T (a 0) (a 1) := by
  change T (fun i => b (a i)) = T ![b (a 0), b (a 1)]
  congr 1
  funext i
  fin_cases i <;> rfl

theorem tensor_rank_two_pairing (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T S : RankTwoTensor) :
    tensorPairing b T S = tensorPair2 (tensorComponentsIn b T) (tensorComponentsIn b S) := by
  calc
    _ = ∑ p : Fin 3 × Fin 3,
        tensorComponentsIn b T p.1 p.2 * tensorComponentsIn b S p.1 p.2 := by
      unfold tensorPairing
      apply Fintype.sum_equiv (finTwoArrowEquiv (Fin 3))
      intro a
      rw [tensor_rank_two_coordinates, tensor_rank_two_coordinates]
      rfl
    _ = _ := by
      simp [Fintype.sum_prod_type, tensorPair2, Matrix.trace, Matrix.diag,
        Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_succ] <;> ring

theorem tensor_rank_two_metric_trace (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) (x : Fin 0 → RestVector) :
    tensorMetricTrace b T x = tensorTrace2 T := by
  rw [tensor_metric_trace_apply, ← tensor_trace_basis_independent b T]
  apply Finset.sum_congr rfl
  intro i hi
  congr 1
  funext k
  fin_cases k <;> rfl

theorem tensor_rank_two_trace_zero_iff (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) : tensorMetricTrace b T = 0 ↔ tensorTrace2 T = 0 := by
  constructor
  · intro h
    have he := congrArg (fun U : ContinuousMultilinearMap ℝ (fun _ : Fin 0 => RestVector) ℝ =>
      U Fin.elim0) h
    simpa only [tensor_rank_two_metric_trace, ContinuousMultilinearMap.zero_apply] using he
  · intro h
    ext x
    rw [tensor_rank_two_metric_trace, h]
    rfl

theorem tensor_rank_two_stf_iff (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) :
    (CoordinateSymmetric (tensorCoordinates b T) ∧ CoordinateTraceFree (tensorCoordinates b T)) ↔
      SlotSymmetric T ∧ tensorTrace2 T = 0 := by
  constructor
  · intro h
    have hs := (tensor_coordinates_symmetric_iff b T).1 h.1
    exact ⟨hs, (tensor_rank_two_trace_zero_iff b T).1
      ((tensor_coordinates_tracefree_iff b T hs).1 h.2)⟩
  · intro h
    exact ⟨(tensor_coordinates_symmetric_iff b T).2 h.1,
      (tensor_coordinates_tracefree_iff b T h.1).2
        ((tensor_rank_two_trace_zero_iff b T).2 h.2)⟩

/-- The all-rank construction agrees with the earlier explicit three-dimensional projector. -/
theorem tensor_pstf_rank_two_agrees (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) : tensorPSTFIn b T = tensorPSTF2 T := by
  have hm : tensorMatrix (tensorPSTFIn restBasis T) = pstf2 (tensorMatrix T) := by
    apply pstf2_projection_unique
    constructor
    · apply (tensor_components_stf_iff restBasis _).2
      exact ⟨tensor_pstf_in_symmetric restBasis T,
        (tensor_rank_two_trace_zero_iff restBasis _).1 (tensor_pstf_in_trace_zero restBasis T)⟩
    · intro A hA
      have hs : tensorPSTFIn restBasis (matrixTensor A) = matrixTensor A := by
        apply (tensor_pstf_in_fixed_iff restBasis _).2
        refine ⟨matrix_tensor_symmetric A hA.1, ?_⟩
        apply (tensor_rank_two_trace_zero_iff restBasis _).2
        rw [matrix_tensor_trace, hA.2]
      have h : tensorPairing restBasis (matrixTensor A) (T - tensorPSTFIn restBasis T) = 0 := by
        rw [tensor_pairing_eq_inner, real_inner_comm, ← tensor_pairing_eq_inner]
        exact tensor_pstf_residual_orthogonal restBasis restBasis T (matrixTensor A) hs
      rw [tensor_rank_two_pairing] at h
      change tensorPair2 (tensorMatrix (matrixTensor A))
        (tensorMatrix T - tensorMatrix (tensorPSTFIn restBasis T)) = 0 at h
      rw [matrix_tensor_components] at h
      exact h
  calc
    tensorPSTFIn b T = tensorPSTFIn restBasis T := tensor_pstf_in_basis_independent b restBasis T
    _ = matrixTensor (tensorMatrix (tensorPSTFIn restBasis T)) := (matrix_tensor_reconstruct _).symm
    _ = tensorPSTF2 T := by rw [hm]; rfl

theorem tensor_pstf_rank_two_components (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) :
    tensorComponentsIn b (tensorPSTFIn b T) = pstf2 (tensorComponentsIn b T) := by
  rw [tensor_pstf_rank_two_agrees, tensor_pstf_components]

theorem matrix_tensor_pstf_apply (A : RestMatrix) (x : Fin 2 → RestVector) :
    matrixTensor (pstf2 A) x =
      (1 / 2 : ℝ) * (matrixTensor A x + matrixTensor A ![x 1, x 0]) -
        (Matrix.trace A / 3) * inner (𝕜 := ℝ) (x 0) (x 1) := by
  simp [matrix_tensor_apply, pstf2, Matrix.trace_fin_three, Matrix.add_apply,
    Matrix.sub_apply, Matrix.smul_apply, Matrix.transpose_apply, Matrix.one_apply,
    PiLp.inner_apply, Fin.sum_univ_succ] <;> ring

theorem tensor_pstf_rank_two_apply (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) (x : Fin 2 → RestVector) :
    tensorPSTFIn b T x = (1 / 2 : ℝ) * (T x + T ![x 1, x 0]) -
      (tensorTrace2 T / 3) * inner (𝕜 := ℝ) (x 0) (x 1) := by
  rw [tensor_pstf_rank_two_agrees]
  change matrixTensor (pstf2 (tensorMatrix T)) x = _
  rw [matrix_tensor_pstf_apply, matrix_tensor_reconstruct]
  have ht := matrix_tensor_trace (tensorMatrix T)
  rw [matrix_tensor_reconstruct] at ht
  rw [← ht]

end CMBLean
