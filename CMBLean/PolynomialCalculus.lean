import CMBLean.TraceLaplacian
import CMBLean.PSTF2

noncomputable section
namespace CMBLean
open MvPolynomial
variable {V : Type*} [NormedAddCommGroup V]

section Normed
variable [NormedSpace ℝ V]

theorem polynomial_linear_eval_hasFDerivAt {d : ℕ} (p : MvPolynomial (Fin d) ℝ)
    (L : Fin d → V →L[ℝ] ℝ) (x : V) :
    HasFDerivAt (fun y => eval (fun i => L i y) p)
      (∑ i, eval (fun j => L j x) (pderiv i p) • L i) x := by
  classical
  induction p using MvPolynomial.induction_on with
  | C a => simpa using (hasFDerivAt_const a x (𝕜 := ℝ))
  | add p q hp hq =>
      simpa only [map_add, add_smul, Finset.sum_add_distrib] using hp.add hq
  | mul_X p j hp =>
      have hx (i : Fin d) :
          eval (fun k => L k x) (pderiv i (X j : MvPolynomial (Fin d) ℝ)) =
            if i = j then 1 else 0 := by
        by_cases h : i = j
        · subst i
          simp
        · simp [pderiv_X, Pi.single_apply, h, Ne.symm h]
      have hd : (∑ i, eval (fun k => L k x) (pderiv i (p * X j)) • L i) =
          eval (fun k => L k x) p • L j +
            L j x • (∑ i, eval (fun k => L k x) (pderiv i p) • L i) := by
        ext v
        simp only [pderiv_mul, map_add, map_mul, eval_X, hx,
          ContinuousLinearMap.sum_apply, ContinuousLinearMap.add_apply,
          ContinuousLinearMap.smul_apply, smul_eq_mul]
        simp [Finset.sum_add_distrib, Finset.sum_mul,
          Finset.mul_sum, add_mul, mul_add, mul_comm, mul_left_comm, mul_assoc, add_comm]
      rw [hd]
      simpa only [eval_mul, eval_X] using hp.mul (L j).hasFDerivAt
end Normed

/-- Formal coordinate Laplacian in any finite dimension. -/
def coordinateLaplacian {d : ℕ} (p : MvPolynomial (Fin d) ℝ) :
    MvPolynomial (Fin d) ℝ := ∑ i, pderiv i (pderiv i p)

theorem coordinate_laplacian_three (p : MvPolynomial (Fin 3) ℝ) :
    coordinateLaplacian p = formalLaplacian p := rfl

theorem coordinate_laplacian_degree_zero {d : ℕ} (p : MvPolynomial (Fin d) ℝ)
    (hp : p.IsHomogeneous 0) : coordinateLaplacian p = 0 := by
  have hc : p = C (coeff 0 p) := totalDegree_eq_zero_iff_eq_C.mp
    ((totalDegree_zero_iff_isHomogeneous (Fin d)).mpr hp)
  rw [hc]
  simp [coordinateLaplacian]

theorem coordinate_laplacian_degree_one {d : ℕ} (p : MvPolynomial (Fin d) ℝ)
    (hp : p.IsHomogeneous 1) : coordinateLaplacian p = 0 := by
  have hc (i : Fin d) : pderiv i p = C (coeff 0 (pderiv i p)) :=
    totalDegree_eq_zero_iff_eq_C.mp
      ((totalDegree_zero_iff_isHomogeneous (Fin d)).mpr hp.pderiv)
  unfold coordinateLaplacian
  apply Finset.sum_eq_zero
  intro i hi
  rw [hc i]
  simp

section Inner
variable [InnerProductSpace ℝ V]

/-- Evaluate a coordinate polynomial using the actual orthonormal coordinates. -/
def basisPolynomial {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (p : MvPolynomial (Fin d) ℝ) (x : V) : ℝ :=
  eval (fun i => inner (𝕜 := ℝ) (b i) x) p

theorem tensor_polynomial_inner_eval {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (x : V) :
    basisPolynomial b (tensorPolynomial T b) x = diagonal T x := by
  unfold basisPolynomial
  rw [tensor_polynomial_eval, b.sum_repr']

theorem polynomial_basis_directional_derivative {d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (p : MvPolynomial (Fin d) ℝ)
    (x : V) (i : Fin d) :
    (fderiv ℝ (basisPolynomial b p) x) (b i) = basisPolynomial b (pderiv i p) x := by
  have h := (polynomial_linear_eval_hasFDerivAt p (fun j => innerSL ℝ (b j)) x).fderiv
  have he := congrArg (fun D : V →L[ℝ] ℝ => D (b i)) h
  simpa [basisPolynomial, ContinuousLinearMap.sum_apply,
    orthonormal_iff_ite.mp b.orthonormal] using he

theorem polynomial_basis_laplacian {d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (p : MvPolynomial (Fin d) ℝ) (x : V) :
    basisLaplacian b (basisPolynomial b p) x = basisPolynomial b (coordinateLaplacian p) x := by
  unfold basisLaplacian
  simp_rw [polynomial_basis_directional_derivative]
  simp [basisPolynomial, coordinateLaplacian]

theorem tensor_polynomial_coordinate_laplacian {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hT : SlotSymmetric T) :
    coordinateLaplacian (tensorPolynomial T b) =
      C (((n + 2 : ℕ) : ℝ) * ((n + 1 : ℕ) : ℝ)) *
        tensorPolynomial (tensorMetricTrace b T) b := by
  apply MvPolynomial.funext
  intro y
  let x := b.toBasis.equivFunL.symm y
  have hx : (fun i => inner (𝕜 := ℝ) (b i) x) = y := by
    calc
      _ = (b.toBasis.repr x : Fin d → ℝ) := by
        funext i
        simp only [b.coe_toBasis_repr_apply, b.repr_apply_apply]
      _ = y := b.toBasis.equivFunL.apply_symm_apply y
  have hf : basisPolynomial b (tensorPolynomial T b) = diagonal T :=
    funext (tensor_polynomial_inner_eval b T)
  have h := diagonal_laplacian_eq_trace b T hT x
  rw [← hf, polynomial_basis_laplacian,
    ← tensor_polynomial_inner_eval b (tensorMetricTrace b T) x] at h
  simpa only [basisPolynomial, hx, eval_mul, eval_C] using h

theorem tensor_formal_harmonic_iff_trace {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hT : SlotSymmetric T) :
    coordinateLaplacian (tensorPolynomial T b) = 0 ↔ tensorMetricTrace b T = 0 := by
  have hf : basisPolynomial b (tensorPolynomial T b) = diagonal T :=
    funext (tensor_polynomial_inner_eval b T)
  constructor
  · intro h
    apply (tensor_metric_trace_zero_iff_laplacian b T hT).2
    intro x
    rw [← hf, polynomial_basis_laplacian, h]
    simp [basisPolynomial]
  · intro h
    rw [tensor_polynomial_coordinate_laplacian b T hT, h]
    simp [tensorPolynomial]

theorem homogeneous_formal_harmonic_unique_tensor {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (p : MvPolynomial (Fin d) ℝ)
    (hp : p.IsHomogeneous (n + 2)) (hh : coordinateLaplacian p = 0) :
    ∃! T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ,
      SlotSymmetric T ∧ tensorPolynomial T b.toBasis = p ∧ tensorMetricTrace b T = 0 := by
  apply homogeneous_harmonic_unique_tracefree_tensor b p hp
  have hf : (fun y => eval (b.toBasis.repr y) p) = basisPolynomial b p := by
    funext y
    unfold basisPolynomial
    have hcoord : (b.toBasis.repr y : Fin d → ℝ) =
        (fun i => inner (𝕜 := ℝ) (b i) y) := by
      funext i
      simp only [b.coe_toBasis_repr_apply, b.repr_apply_apply]
    rw [hcoord]
  intro x
  rw [hf, polynomial_basis_laplacian, hh]
  simp [basisPolynomial]

theorem polynomial_basis_harmonic_low_degree {d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (p : MvPolynomial (Fin d) ℝ)
    (hp : p.IsHomogeneous 0 ∨ p.IsHomogeneous 1) (x : V) :
    basisLaplacian b (basisPolynomial b p) x = 0 := by
  have h : coordinateLaplacian p = 0 := hp.elim
    (coordinate_laplacian_degree_zero p) (coordinate_laplacian_degree_one p)
  rw [polynomial_basis_laplacian, h]
  simp [basisPolynomial]

end Inner
end CMBLean

