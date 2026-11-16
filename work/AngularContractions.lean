import CMBLean.AngularNorm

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

end CMBLean
