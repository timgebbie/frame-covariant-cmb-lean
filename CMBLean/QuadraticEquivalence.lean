import CMBLean.Polarization

noncomputable section
namespace CMBLean
open MvPolynomial

/-- Half the constant coefficient of each ordered second formal derivative.
No symmetry or reconstruction property is assumed in this definition. -/
def quadraticHessianMatrix (p : MvPolynomial (Fin 3) ℝ) : RestMatrix :=
  fun i j => coeff 0 (pderiv j (pderiv i p)) / 2

theorem quadratic_polynomial_homogeneous (A : RestMatrix) :
    (quadraticPolynomial A).IsHomogeneous 2 := by
  rw [← matrix_tensor_polynomial]
  exact tensor_polynomial_homogeneous _ _

theorem quadratic_hessian_reconstruction (p : MvPolynomial (Fin 3) ℝ)
    (hp : p.IsHomogeneous 2) : quadraticPolynomial (quadraticHessianMatrix p) = p := by
  have hc (i j : Fin 3) : pderiv j (pderiv i p) =
      C (coeff 0 (pderiv j (pderiv i p))) := by
    have h : (pderiv j (pderiv i p)).IsHomogeneous 0 := hp.pderiv.pderiv
    exact totalDegree_eq_zero_iff_eq_C.mp
      ((totalDegree_zero_iff_isHomogeneous (Fin 3)).mpr h)
  have h1 (i : Fin 3) : (∑ j : Fin 3, X j * pderiv j (pderiv i p)) = pderiv i p := by
    simpa using (hp.pderiv (i := i)).sum_X_mul_pderiv
  have h2 : (∑ i : Fin 3, ∑ j : Fin 3,
      C (coeff 0 (pderiv j (pderiv i p))) * X i * X j) =
      (2 : MvPolynomial (Fin 3) ℝ) * p := by
    calc
      _ = ∑ i : Fin 3, X i * (∑ j : Fin 3, X j * pderiv j (pderiv i p)) := by
        simp only [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro i _
        apply Finset.sum_congr rfl
        intro j _
        conv_rhs => rw [hc i j]
        ring
      _ = ∑ i : Fin 3, X i * pderiv i p := by simp_rw [h1]
      _ = 2 * p := by simpa only [nsmul_eq_mul, Nat.cast_ofNat] using hp.sum_X_mul_pderiv
  have hcoef (a : ℝ) : C (a / 2) =
      C (1 / 2 : ℝ) * (C a : MvPolynomial (Fin 3) ℝ) := by
    rw [← map_mul]
    congr 1
    ring
  have hhalf : C (1 / 2 : ℝ) * (2 : MvPolynomial (Fin 3) ℝ) = 1 := by
    calc
      _ = C ((1 / 2 : ℝ) * 2) := by rw [map_mul, map_ofNat]
      _ = 1 := by norm_num
  calc
    _ = C (1 / 2 : ℝ) * (∑ i : Fin 3, ∑ j : Fin 3,
        C (coeff 0 (pderiv j (pderiv i p))) * X i * X j) := by
      simp only [quadraticPolynomial, quadraticHessianMatrix, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro j _
      rw [hcoef]
      ring
    _ = p := by rw [h2, ← mul_assoc, hhalf, one_mul]

theorem quadratic_symmetrize (A : RestMatrix) :
    quadraticPolynomial (fun i j => (A i j + A j i) / 2) = quadraticPolynomial A := by
  apply MvPolynomial.funext
  intro x
  simp [quadraticPolynomial, Fin.sum_univ_succ] <;> ring

theorem matrix_from_polynomial_symmetric (p : MvPolynomial (Fin 3) ℝ) :
    (matrixFromPolynomial p).transpose = matrixFromPolynomial p := by
  ext i j
  simp only [Matrix.transpose_apply, matrixFromPolynomial, add_comm (restBasis j)]
  ring

theorem homogeneous_quadratic_reconstruction (p : MvPolynomial (Fin 3) ℝ)
    (hp : p.IsHomogeneous 2) : quadraticPolynomial (matrixFromPolynomial p) = p := by
  let A : RestMatrix := fun i j =>
    (quadraticHessianMatrix p i j + quadraticHessianMatrix p j i) / 2
  have hs : A.transpose = A := by
    ext i j
    simp [A, Matrix.transpose_apply, add_comm]
  have hq : quadraticPolynomial A = p :=
    (quadratic_symmetrize (quadraticHessianMatrix p)).trans (quadratic_hessian_reconstruction p hp)
  rw [← hq, matrix_from_quadratic A hs]

theorem homogeneous_quadratic_unique_matrix (p : MvPolynomial (Fin 3) ℝ)
    (hp : p.IsHomogeneous 2) : ∃! A : RestMatrix,
      A.transpose = A ∧ quadraticPolynomial A = p := by
  refine ⟨matrixFromPolynomial p,
    ⟨matrix_from_polynomial_symmetric p, homogeneous_quadratic_reconstruction p hp⟩, ?_⟩
  intro A hA
  exact quadratic_polynomial_injective A (matrixFromPolynomial p) hA.1
    (matrix_from_polynomial_symmetric p)
    (hA.2.trans (homogeneous_quadratic_reconstruction p hp).symm)

theorem homogeneous_quadratic_unique_tensor (p : MvPolynomial (Fin 3) ℝ)
    (hp : p.IsHomogeneous 2) : ∃! T : RankTwoTensor,
      SlotSymmetric T ∧ tensorPolynomial T restBasis = p := by
  refine ⟨matrixTensor (matrixFromPolynomial p), ⟨?_, ?_⟩, ?_⟩
  · exact matrix_tensor_symmetric _ (matrix_from_polynomial_symmetric p)
  · rw [matrix_tensor_polynomial, homogeneous_quadratic_reconstruction p hp]
  · intro T hT
    have h := matrix_tensor_polynomial (matrixFromPolynomial p)
    rw [homogeneous_quadratic_reconstruction p hp] at h
    exact symmetric_bilinear_polynomial_injective T _ hT.1
      (matrix_tensor_symmetric _ (matrix_from_polynomial_symmetric p))
      restBasis.toBasis (hT.2.trans h.symm)

theorem homogeneous_quadratic_harmonic_iff_recovered_trace (p : MvPolynomial (Fin 3) ℝ)
    (hp : p.IsHomogeneous 2) :
    formalLaplacian p = 0 ↔ Matrix.trace (matrixFromPolynomial p) = 0 := by
  have h := quadratic_harmonic_iff_trace (matrixFromPolynomial p)
  rwa [homogeneous_quadratic_reconstruction p hp] at h

theorem homogeneous_harmonic_unique_stf (p : MvPolynomial (Fin 3) ℝ)
    (hp : p.IsHomogeneous 2) (hh : formalLaplacian p = 0) :
    ∃! A : RestMatrix, IsSTF2 A ∧ quadraticPolynomial A = p := by
  refine ⟨matrixFromPolynomial p, ⟨⟨matrix_from_polynomial_symmetric p,
    (homogeneous_quadratic_harmonic_iff_recovered_trace p hp).mp hh⟩,
    homogeneous_quadratic_reconstruction p hp⟩, ?_⟩
  intro A hA
  exact quadratic_polynomial_injective A (matrixFromPolynomial p) hA.1.1
    (matrix_from_polynomial_symmetric p)
    (hA.2.trans (homogeneous_quadratic_reconstruction p hp).symm)

end CMBLean
