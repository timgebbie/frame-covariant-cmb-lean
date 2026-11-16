import CMBLean.AngularNorm

noncomputable section
namespace CMBLean

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Equation (24) at scalar input rank: the product with the direction
is exactly the dipole, evaluated at an arbitrary distinguished vector. -/
theorem angular_raising_zero {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) (e v : V) :
    inner (𝕜 := ℝ) e v • angularPSTF b 0 e = (angularPSTF b 1 e).curryLeft v := by
  ext x
  simp only [angularPSTF, tensor_pstf_in_low_rank b (by decide : 1 ≤ 1),
    tensor_pstf_in_low_rank b (by decide : 0 ≤ 1), ContinuousMultilinearMap.curryLeft_apply]
  simp [productTensor, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    ContinuousMultilinearMap.mkPiAlgebra_apply, Fin.prod_univ_succ]

end CMBLean
