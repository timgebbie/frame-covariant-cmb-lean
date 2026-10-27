import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic
import CMBLean.TensorPolynomial

noncomputable section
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

theorem tensorPair2_definite (A : RestMatrix) (h : tensorPair2 A A = 0) : A = 0 := by
  have hs : (∑ i : Fin 3, ∑ j : Fin 3, (A j i) ^ 2) = 0 := by
    simpa [tensorPair2, Matrix.trace, Matrix.diag, Matrix.mul_apply,
      Matrix.transpose_apply, pow_two] using h
  have hi (i : Fin 3) : (∑ j : Fin 3, (A j i) ^ 2) = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg
      (fun k _ => Finset.sum_nonneg (fun j _ => sq_nonneg (A j k)))).mp hs i
      (Finset.mem_univ i)
  ext i j
  exact sq_eq_zero_iff.mp ((Finset.sum_eq_zero_iff_of_nonneg
    (fun k _ => sq_nonneg (A k j))).mp (hi j) i (Finset.mem_univ i))

/-- The independent orthogonal-projection property for rank-two Euclidean tensors. -/
def IsSTFProjection2 (A P : RestMatrix) : Prop :=
  IsSTF2 P ∧ ∀ T : RestMatrix, IsSTF2 T → tensorPair2 T (A - P) = 0

theorem pstf2_is_projection (A : RestMatrix) : IsSTFProjection2 A (pstf2 A) :=
  ⟨pstf2_mem A, fun T hT => pstf2_residual_orthogonal T A hT⟩

theorem pstf2_projection_unique (A P : RestMatrix) (hP : IsSTFProjection2 A P) :
    P = pstf2 A := by
  have hD : IsSTF2 (P - pstf2 A) := by
    constructor
    · rw [Matrix.transpose_sub, hP.1.1, pstf2_symmetric]
    · rw [Matrix.trace_sub, hP.1.2, pstf2_trace, sub_self]
  have ha := hP.2 (P - pstf2 A) hD
  have hb := pstf2_residual_orthogonal (P - pstf2 A) A hD
  have hh : tensorPair2 (P - pstf2 A) (P - pstf2 A) = 0 := by
    simp only [tensorPair2, mul_sub, Matrix.trace_sub] at ha hb ⊢
    linarith
  exact sub_eq_zero.mp (tensorPair2_definite _ hh)

noncomputable def quadraticPolynomial (A : RestMatrix) : MvPolynomial (Fin 3) ℝ :=
  ∑ i : Fin 3, ∑ j : Fin 3,
    MvPolynomial.C (A i j) * MvPolynomial.X i * MvPolynomial.X j

noncomputable def formalLaplacian (p : MvPolynomial (Fin 3) ℝ) :
    MvPolynomial (Fin 3) ℝ := ∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i p)

theorem quadratic_polynomial_eval (A : RestMatrix) (e : Fin 3 → ℝ) :
    MvPolynomial.eval e (quadraticPolynomial A) = tensorPair2 A (rawTensor2 e) := by
  simp [quadraticPolynomial, tensorPair2, rawTensor2, Matrix.trace_fin_three,
    Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_succ] <;> ring

theorem quadratic_laplacian (A : RestMatrix) :
    formalLaplacian (quadraticPolynomial A) = MvPolynomial.C (2 * Matrix.trace A) := by
  have htwo : MvPolynomial.C (2 : ℝ) = (2 : MvPolynomial (Fin 3) ℝ) := by
    exact map_ofNat MvPolynomial.C 2
  simp [formalLaplacian, quadraticPolynomial, Fin.sum_univ_succ,
    MvPolynomial.pderiv_mul, Matrix.trace_fin_three, map_add, map_mul, htwo] <;> ring

theorem quadratic_harmonic_iff_trace (A : RestMatrix) :
    formalLaplacian (quadraticPolynomial A) = 0 ↔ Matrix.trace A = 0 := by
  rw [quadratic_laplacian]
  constructor
  · intro h
    have hv := congrArg (MvPolynomial.eval (fun _ : Fin 3 => (0 : ℝ))) h
    simp at hv
    linarith
  · intro h
    simp [h]

end CMBLean
