import CMBLean.MatrixBridge

noncomputable section
namespace CMBLean

section Bilinear
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

theorem bilinear_polarization
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (hT : SlotSymmetric T) (x y : V) :
    T ![x, y] = (diagonal T (x + y) - diagonal T x - diagonal T y) / 2 := by
  have h0 (a b c : V) : Function.update ![a, b] 0 c = ![c, b] := by
    funext k
    fin_cases k <;> simp
  have h1 (a b c : V) : Function.update ![a, b] 1 c = ![a, c] := by
    funext k
    fin_cases k <;> simp
  have hx := T.map_update_add ![x, x] 1 x y
  have hy := T.map_update_add ![y, x] 1 x y
  have hxy := T.map_update_add ![x, x + y] 0 x y
  simp only [h0, h1] at hx hy hxy
  have hs := hT (Equiv.swap (0 : Fin 2) 1) ![x, y]
  have hv : (fun k => ![x, y] (Equiv.swap (0 : Fin 2) 1 k)) = ![y, x] := by
    funext k
    fin_cases k <;> simp [Equiv.swap_apply_def]
  rw [hv] at hs
  have hd (z : V) : diagonal T z = T ![z, z] := by
    unfold diagonal
    congr 1
    funext k
    fin_cases k <;> rfl
  rw [hd, hd, hd]
  linarith

theorem symmetric_bilinear_diagonal_injective
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (hT : SlotSymmetric T) (hS : SlotSymmetric S)
    (h : ∀ x : V, diagonal T x = diagonal S x) : T = S := by
  ext v
  have hv : v = ![v 0, v 1] := by
    funext k
    fin_cases k <;> rfl
  rw [hv, bilinear_polarization T hT, bilinear_polarization S hS, h, h, h]

theorem symmetric_bilinear_polynomial_injective {d : ℕ}
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (hT : SlotSymmetric T) (hS : SlotSymmetric S) (b : Basis (Fin d) ℝ V)
    (h : tensorPolynomial T b = tensorPolynomial S b) : T = S := by
  apply symmetric_bilinear_diagonal_injective T S hT hS
  intro x
  have he := congrArg (MvPolynomial.eval (b.repr x)) h
  simpa only [tensor_polynomial_basis_eval] using he
end Bilinear

/-- Recover a symmetric coefficient matrix from its coordinate quadratic polynomial.
For an arbitrary polynomial this formula is defined, but no quadratic reconstruction is assumed. -/
def matrixFromPolynomial (p : MvPolynomial (Fin 3) ℝ) : RestMatrix := fun i j =>
  (MvPolynomial.eval (fun k => (restBasis i + restBasis j) k) p -
    MvPolynomial.eval (fun k => restBasis i k) p -
    MvPolynomial.eval (fun k => restBasis j k) p) / 2

theorem matrix_from_quadratic (A : RestMatrix) (hA : A.transpose = A) :
    matrixFromPolynomial (quadraticPolynomial A) = A := by
  ext i j
  have h := bilinear_polarization (matrixTensor A) (matrix_tensor_symmetric A hA)
    (restBasis i) (restBasis j)
  simp only [matrix_tensor_diagonal] at h
  change (MvPolynomial.eval (fun k => (restBasis i + restBasis j) k) (quadraticPolynomial A) -
    MvPolynomial.eval (fun k => restBasis i k) (quadraticPolynomial A) -
    MvPolynomial.eval (fun k => restBasis j k) (quadraticPolynomial A)) / 2 = A i j
  simp only [quadratic_polynomial_eval]
  rw [← h]
  change tensorMatrix (matrixTensor A) i j = A i j
  rw [matrix_tensor_components]

theorem quadratic_polynomial_injective (A B : RestMatrix)
    (hA : A.transpose = A) (hB : B.transpose = B)
    (h : quadraticPolynomial A = quadraticPolynomial B) : A = B := by
  have hh := congrArg matrixFromPolynomial h
  simpa only [matrix_from_quadratic A hA, matrix_from_quadratic B hB] using hh

theorem matrix_from_tensor_polynomial (T : RankTwoTensor) (hT : SlotSymmetric T) :
    matrixFromPolynomial (tensorPolynomial T restBasis) = tensorMatrix T := by
  have hs : (tensorMatrix T).transpose = tensorMatrix T := by
    apply (matrix_tensor_symmetric_iff (tensorMatrix T)).mp
    simpa only [matrix_tensor_reconstruct] using hT
  have hp := matrix_tensor_polynomial (tensorMatrix T)
  rw [matrix_tensor_reconstruct] at hp
  rw [hp, matrix_from_quadratic _ hs]

theorem reconstruct_from_tensor_polynomial (T : RankTwoTensor) (hT : SlotSymmetric T) :
    matrixTensor (matrixFromPolynomial (tensorPolynomial T restBasis)) = T := by
  rw [matrix_from_tensor_polynomial T hT, matrix_tensor_reconstruct]

theorem quadratic_requires_symmetry :
    ∃ A : RestMatrix, A ≠ 0 ∧ quadraticPolynomial A = 0 := by
  refine ⟨!![0, 1, 0; -1, 0, 0; 0, 0, 0], ?_, ?_⟩
  · intro h
    have hh := congrFun (congrFun h (0 : Fin 3)) (1 : Fin 3)
    norm_num at hh
  · simp [quadraticPolynomial, Fin.sum_univ_succ] <;> ring

end CMBLean
