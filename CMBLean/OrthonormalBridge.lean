import CMBLean.QuadraticEquivalence

noncomputable section
namespace CMBLean

/-- Columns are the vectors of the new orthonormal basis in standard coordinates. -/
def basisChange (b : OrthonormalBasis (Fin 3) ℝ RestVector) : RestMatrix :=
  fun i j => b j i

def tensorComponentsIn (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) : RestMatrix := fun i j => T ![b i, b j]

def tensorFromBasis (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (A : RestMatrix) : RankTwoTensor :=
  matrixTensor (basisChange b * A * (basisChange b).transpose)

/-- The previously constructed Euclidean matrix projection transported to actual bilinear tensors. -/
def tensorPSTF2 (T : RankTwoTensor) : RankTwoTensor :=
  matrixTensor (pstf2 (tensorMatrix T))

theorem rest_basis_inner (x : RestVector) (i : Fin 3) :
    inner (𝕜 := ℝ) (restBasis i) x = x i := by
  exact (restBasis.repr_apply_apply x i).symm

theorem basis_change_left (b : OrthonormalBasis (Fin 3) ℝ RestVector) :
    (basisChange b).transpose * basisChange b = 1 := by
  ext i j
  have hr (x : RestVector) (k : Fin 3) : inner (𝕜 := ℝ) x (restBasis k) = x k := by
    rw [real_inner_comm, rest_basis_inner]
  have h := restBasis.sum_inner_mul_inner (b i) (b j)
  simpa only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.one_apply, basisChange,
    rest_basis_inner, hr, orthonormal_iff_ite.mp b.orthonormal] using h

theorem basis_change_right (b : OrthonormalBasis (Fin 3) ℝ RestVector) :
    basisChange b * (basisChange b).transpose = 1 := by
  ext i j
  have hr (x : RestVector) (k : Fin 3) : inner (𝕜 := ℝ) x (restBasis k) = x k := by
    rw [real_inner_comm, rest_basis_inner]
  have h := b.sum_inner_mul_inner (restBasis i) (restBasis j)
  rw [orthonormal_iff_ite.mp restBasis.orthonormal i j] at h
  simpa only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.one_apply, basisChange,
    rest_basis_inner, hr, orthonormal_iff_ite.mp restBasis.orthonormal] using h

theorem tensor_components_change_basis (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) :
    tensorComponentsIn b T = (basisChange b).transpose * tensorMatrix T * basisChange b := by
  ext i j
  have h := congrArg (fun S : RankTwoTensor => S ![b i, b j]) (matrix_tensor_reconstruct T)
  change matrixTensor (tensorMatrix T) ![b i, b j] = T ![b i, b j] at h
  change T ![b i, b j] = _
  rw [← h, matrix_tensor_apply]
  simp [Matrix.mul_apply, Matrix.transpose_apply, basisChange, Fin.sum_univ_succ] <;> ring

theorem tensor_components_reconstruct (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) :
    basisChange b * tensorComponentsIn b T * (basisChange b).transpose = tensorMatrix T := by
  rw [tensor_components_change_basis]
  calc
    _ = (basisChange b * (basisChange b).transpose) * tensorMatrix T *
        (basisChange b * (basisChange b).transpose) := by simp only [Matrix.mul_assoc]
    _ = tensorMatrix T := by rw [basis_change_right]; simp

theorem tensor_trace_basis_independent (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) : (∑ i : Fin 3, T ![b i, b i]) = tensorTrace2 T := by
  change Matrix.trace (tensorComponentsIn b T) = tensorTrace2 T
  rw [tensor_components_change_basis, Matrix.trace_mul_cycle, basis_change_right, Matrix.one_mul]
  have h := matrix_tensor_trace (tensorMatrix T)
  rw [matrix_tensor_reconstruct] at h
  exact h.symm

theorem tensor_components_symmetric_iff (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) :
    (tensorComponentsIn b T).transpose = tensorComponentsIn b T ↔ SlotSymmetric T := by
  constructor
  · intro h
    have hs : (tensorMatrix T).transpose = tensorMatrix T := by
      calc
        _ = (basisChange b * tensorComponentsIn b T * (basisChange b).transpose).transpose :=
          congrArg Matrix.transpose (tensor_components_reconstruct b T).symm
        _ = basisChange b * tensorComponentsIn b T * (basisChange b).transpose := by
          simp only [Matrix.transpose_mul, Matrix.transpose_transpose, h, Matrix.mul_assoc]
        _ = tensorMatrix T := tensor_components_reconstruct b T
    have ht := matrix_tensor_symmetric (tensorMatrix T) hs
    simpa only [matrix_tensor_reconstruct] using ht
  · intro h
    have hs : (tensorMatrix T).transpose = tensorMatrix T := by
      apply (matrix_tensor_symmetric_iff (tensorMatrix T)).mp
      simpa only [matrix_tensor_reconstruct] using h
    simp only [tensor_components_change_basis, Matrix.transpose_mul,
      Matrix.transpose_transpose, hs, Matrix.mul_assoc]

theorem tensor_components_stf_iff (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) :
    IsSTF2 (tensorComponentsIn b T) ↔ SlotSymmetric T ∧ tensorTrace2 T = 0 := by
  have ht : Matrix.trace (tensorComponentsIn b T) = tensorTrace2 T :=
    tensor_trace_basis_independent b T
  simp only [IsSTF2, tensor_components_symmetric_iff, ht]

theorem tensor_from_basis_components (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) : tensorFromBasis b (tensorComponentsIn b T) = T := by
  rw [tensorFromBasis, tensor_components_reconstruct, matrix_tensor_reconstruct]

theorem tensor_pstf_components (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) :
    tensorComponentsIn b (tensorPSTF2 T) = pstf2 (tensorComponentsIn b T) := by
  simp only [tensor_components_change_basis, tensorPSTF2, matrix_tensor_components]
  symm
  apply pstf2_orthogonal_equivariant (tensorMatrix T) (basisChange b).transpose
  · simpa only [Matrix.transpose_transpose] using basis_change_right b
  · simpa only [Matrix.transpose_transpose] using basis_change_left b

theorem tensor_pstf_basis_independent (b : OrthonormalBasis (Fin 3) ℝ RestVector)
    (T : RankTwoTensor) :
    tensorFromBasis b (pstf2 (tensorComponentsIn b T)) = tensorPSTF2 T := by
  rw [← tensor_pstf_components, tensor_from_basis_components]

end CMBLean
