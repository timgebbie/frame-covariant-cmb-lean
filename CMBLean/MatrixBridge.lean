import CMBLean.PSTF2
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Multilinear.Basis
import Mathlib.Algebra.MvPolynomial.Funext

noncomputable section
namespace CMBLean

abbrev RestVector := EuclideanSpace ℝ (Fin 3)
abbrev RankTwoTensor := ContinuousMultilinearMap ℝ (fun _ : Fin 2 => RestVector) ℝ
def restBasis : OrthonormalBasis (Fin 3) ℝ RestVector := EuclideanSpace.basisFun _ _

/-- A matrix interpreted as a continuous bilinear tensor on the Euclidean rest space. -/
def matrixTensor (A : RestMatrix) : RankTwoTensor :=
  ∑ i : Fin 3, ∑ j : Fin 3, A i j •
    (ContinuousMultilinearMap.mkPiAlgebra ℝ (Fin 2) ℝ).compContinuousLinearMap
      (fun k => if k = 0 then EuclideanSpace.proj i else EuclideanSpace.proj j)

def tensorMatrix (T : RankTwoTensor) : RestMatrix :=
  fun i j => T ![restBasis i, restBasis j]

theorem matrix_tensor_apply (A : RestMatrix) (v : Fin 2 → RestVector) :
    matrixTensor A v = ∑ i : Fin 3, ∑ j : Fin 3, A i j * (v 0) i * (v 1) j := by
  simp [matrixTensor, Fin.prod_univ_two, mul_assoc]

theorem matrix_tensor_components (A : RestMatrix) : tensorMatrix (matrixTensor A) = A := by
  ext i j
  simp [tensorMatrix, matrix_tensor_apply, restBasis, EuclideanSpace.basisFun_apply,
    EuclideanSpace.single_apply]

theorem matrix_tensor_reconstruct (T : RankTwoTensor) : matrixTensor (tensorMatrix T) = T := by
  apply ContinuousMultilinearMap.toMultilinearMap_injective
  apply restBasis.toBasis.ext_multilinear
  intro a
  change matrixTensor (tensorMatrix T) (fun k => restBasis (a k)) = T (fun k => restBasis (a k))
  have hv : (fun k : Fin 2 => restBasis (a k)) = ![restBasis (a 0), restBasis (a 1)] := by
    funext k
    fin_cases k <;> rfl
  rw [hv]
  change tensorMatrix (matrixTensor (tensorMatrix T)) (a 0) (a 1) = tensorMatrix T (a 0) (a 1)
  rw [matrix_tensor_components]

theorem matrix_tensor_injective : Function.Injective matrixTensor := by
  intro A B h
  have hh := congrArg tensorMatrix h
  simpa only [matrix_tensor_components] using hh

theorem matrix_tensor_diagonal (A : RestMatrix) (e : RestVector) :
    diagonal (matrixTensor A) e = tensorPair2 A (rawTensor2 e) := by
  simp [diagonal, matrix_tensor_apply, tensorPair2, rawTensor2,
    Matrix.trace_fin_three, Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_succ] <;> ring

theorem matrix_tensor_polynomial (A : RestMatrix) :
    tensorPolynomial (matrixTensor A) restBasis = quadraticPolynomial A := by
  apply MvPolynomial.funext
  intro x
  let e : RestVector := (EuclideanSpace.equiv (Fin 3) ℝ).symm x
  have hp := tensor_polynomial_basis_eval (matrixTensor A) restBasis.toBasis e
  change MvPolynomial.eval x (tensorPolynomial (matrixTensor A) restBasis) =
    diagonal (matrixTensor A) e at hp
  rw [hp, matrix_tensor_diagonal, quadratic_polynomial_eval]
  rfl

theorem matrix_tensor_symmetric (A : RestMatrix) (hA : A.transpose = A) :
    SlotSymmetric (matrixTensor A) := by
  intro s v
  have hne : s (0 : Fin 2) ≠ s 1 := fun h => (by decide : (0 : Fin 2) ≠ 1) (s.injective h)
  have hs : (s 0 = 0 ∧ s 1 = 1) ∨ (s 0 = 1 ∧ s 1 = 0) := by
    have hs0 : s 0 = 0 ∨ s 0 = 1 := by omega
    have hs1 : s 1 = 0 ∨ s 1 = 1 := by omega
    rcases hs0 with h0 | h0 <;> rcases hs1 with h1 | h1 <;> simp_all
  rcases hs with ⟨h0, h1⟩ | ⟨h0, h1⟩
  · simp only [matrix_tensor_apply, h0, h1]
  · simp only [matrix_tensor_apply, h0, h1]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    have ht : A j i = A i j := congrFun (congrFun hA i) j
    rw [ht]
    ring

theorem matrix_tensor_symmetric_iff (A : RestMatrix) :
    SlotSymmetric (matrixTensor A) ↔ A.transpose = A := by
  constructor
  · intro hA
    ext i j
    have h := hA (Equiv.swap (0 : Fin 2) 1) ![restBasis i, restBasis j]
    have hv : (fun k => ![restBasis i, restBasis j] (Equiv.swap (0 : Fin 2) 1 k)) =
        ![restBasis j, restBasis i] := by
      funext k
      fin_cases k <;> simp [Equiv.swap_apply_def]
    rw [hv] at h
    change tensorMatrix (matrixTensor A) j i = tensorMatrix (matrixTensor A) i j at h
    simpa only [matrix_tensor_components, Matrix.transpose_apply] using h
  · exact matrix_tensor_symmetric A

/-- Rank-two trace as contraction against the standard orthonormal basis. -/
def tensorTrace2 (T : RankTwoTensor) : ℝ := ∑ i : Fin 3, T ![restBasis i, restBasis i]

theorem matrix_tensor_trace (A : RestMatrix) : tensorTrace2 (matrixTensor A) = Matrix.trace A := by
  change (∑ i : Fin 3, tensorMatrix (matrixTensor A) i i) = Matrix.trace A
  rw [matrix_tensor_components]
  rfl

theorem matrix_tensor_pstf_diagonal (T : RestMatrix) (hT : IsSTF2 T) (e : RestVector) :
    diagonal (matrixTensor T) e = tensorPair2 T (pstf2 (rawTensor2 e)) := by
  rw [matrix_tensor_diagonal, pstf2_raw_contraction T hT]

theorem matrix_tensor_derivative (A : RestMatrix) (hA : A.transpose = A) (e v : RestVector) :
    (fderiv ℝ (diagonal (matrixTensor A)) e) v =
      2 • matrixTensor A ![v, e] := by
  rw [symmetric_diagonal_derivative (matrixTensor A) (matrix_tensor_symmetric A hA) e v (0 : Fin 2)]
  congr 2
  funext k
  fin_cases k <;> simp

theorem matrix_tensor_screen_derivative (A : RestMatrix) (hA : A.transpose = A)
    (e K : RestVector) :
    (fderiv ℝ (diagonal (matrixTensor A)) e) (screen e K) =
      2 • matrixTensor A ![K, e] - inner (𝕜 := ℝ) e K * (2 • tensorPair2 A (rawTensor2 e)) := by
  rw [diagonal_fderiv_screen, matrix_tensor_derivative A hA, matrix_tensor_diagonal]

end CMBLean
