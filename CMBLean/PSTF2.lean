import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic

namespace CMBLean
abbrev RestMatrix := Matrix (Fin 3) (Fin 3) ℝ

/-- Symmetry and vanishing Euclidean trace, independently of any contraction identity. -/
def IsSTF2 (A : RestMatrix) : Prop := A.transpose = A ∧ Matrix.trace A = 0

/-- Rank-two Euclidean symmetric trace-free projection. -/
def pstf2 (A : RestMatrix) : RestMatrix :=
  (1 / 2 : ℝ) • (A + A.transpose) - (Matrix.trace A / 3) • 1

def tensorPair2 (A B : RestMatrix) : ℝ := Matrix.trace (A.transpose * B)

theorem pstf2_symmetric (A : RestMatrix) : (pstf2 A).transpose = pstf2 A := by
  ext i j
  by_cases h : i = j
  · subst j
    rfl
  · simp [pstf2, Matrix.transpose_apply, Matrix.add_apply, Matrix.sub_apply,
      Matrix.smul_apply, Matrix.one_apply, h, Ne.symm h] <;> ring

theorem pstf2_trace (A : RestMatrix) : Matrix.trace (pstf2 A) = 0 := by
  simp [pstf2, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_add,
    Matrix.trace_transpose, Matrix.trace_one] <;> ring

theorem pstf2_mem (A : RestMatrix) : IsSTF2 (pstf2 A) :=
  ⟨pstf2_symmetric A, pstf2_trace A⟩

theorem pstf2_of_stf (A : RestMatrix) (h : IsSTF2 A) : pstf2 A = A := by
  rw [pstf2, h.1, h.2]
  ext i j
  simp [Matrix.add_apply, Matrix.smul_apply] <;> ring

theorem pstf2_idempotent (A : RestMatrix) : pstf2 (pstf2 A) = pstf2 A :=
  pstf2_of_stf _ (pstf2_mem A)

theorem pstf2_residual_orthogonal (T A : RestMatrix) (hT : IsSTF2 T) :
    tensorPair2 T (A - pstf2 A) = 0 := by
  have ht : Matrix.trace (T * A.transpose) = Matrix.trace (T * A) := by
    simpa only [hT.1] using Matrix.trace_transpose_mul T A
  simp only [tensorPair2, hT.1, pstf2, mul_sub, mul_add, Matrix.mul_smul,
    Matrix.mul_one, Matrix.trace_sub, Matrix.trace_add, Matrix.trace_smul,
    smul_eq_mul, ht, hT.2]
  ring

theorem pstf2_contraction (T A : RestMatrix) (hT : IsSTF2 T) :
    tensorPair2 T (pstf2 A) = tensorPair2 T A := by
  have h := pstf2_residual_orthogonal T A hT
  change Matrix.trace (T.transpose * (A - pstf2 A)) = 0 at h
  rw [mul_sub, Matrix.trace_sub] at h
  exact (sub_eq_zero.mp h).symm

/-- Orthogonal changes of Euclidean coordinates preserve the constructed projection. -/
theorem pstf2_orthogonal_equivariant (A U : RestMatrix)
    (hleft : U.transpose * U = 1) (hright : U * U.transpose = 1) :
    pstf2 (U * A * U.transpose) = U * pstf2 A * U.transpose := by
  have htrace : Matrix.trace (U * A * U.transpose) = Matrix.trace A := by
    rw [Matrix.trace_mul_cycle, hleft, Matrix.one_mul]
  simp only [pstf2, htrace, Matrix.transpose_mul, Matrix.transpose_transpose,
    mul_add, add_mul, mul_sub, sub_mul, Matrix.mul_smul, Matrix.smul_mul,
    Matrix.mul_one]
  rw [hright]
  simp only [Matrix.mul_assoc, smul_add]

def rawTensor2 (e : Fin 3 → ℝ) : RestMatrix := fun i j => e i * e j

theorem pstf2_raw_contraction (T : RestMatrix) (hT : IsSTF2 T) (e : Fin 3 → ℝ) :
    tensorPair2 T (pstf2 (rawTensor2 e)) = tensorPair2 T (rawTensor2 e) :=
  pstf2_contraction T _ hT

theorem pstf2_raw_norm (e : Fin 3 → ℝ) :
    tensorPair2 (pstf2 (rawTensor2 e)) (pstf2 (rawTensor2 e)) =
      (2 / 3 : ℝ) * (∑ i : Fin 3, e i ^ 2) ^ 2 := by
  simp [tensorPair2, pstf2, rawTensor2, Matrix.trace_fin_three,
    Matrix.mul_apply, Matrix.transpose_apply, Matrix.add_apply, Matrix.sub_apply,
    Matrix.smul_apply, Matrix.one_apply, Fin.sum_univ_succ] <;> ring

theorem pstf2_raw_norm_unit (e : Fin 3 → ℝ) (he : ∑ i : Fin 3, e i ^ 2 = 1) :
    tensorPair2 (pstf2 (rawTensor2 e)) (pstf2 (rawTensor2 e)) = (2 / 3 : ℝ) := by
  rw [pstf2_raw_norm, he]
  norm_num

end CMBLean
