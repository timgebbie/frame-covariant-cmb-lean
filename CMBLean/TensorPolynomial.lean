import CMBLean.Symmetry
import Mathlib.LinearAlgebra.Basis.Defs

namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Coordinate polynomial constructed by multilinear expansion, without symmetry assumptions. -/
noncomputable def tensorPolynomial {n d : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (b : Fin d → V) : MvPolynomial (Fin d) ℝ :=
  ∑ a : Fin n → Fin d,
    MvPolynomial.C (T (fun i => b (a i))) * ∏ i : Fin n, MvPolynomial.X (a i)

theorem tensor_polynomial_eval {n d : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (b : Fin d → V) (x : Fin d → ℝ) :
    MvPolynomial.eval x (tensorPolynomial T b) =
      diagonal T (∑ j : Fin d, x j • b j) := by
  classical
  have h := T.map_sum (fun _i : Fin n => fun j : Fin d => x j • b j)
  change T (fun _ : Fin n => ∑ j : Fin d, x j • b j) = _ at h
  rw [diagonal, h]
  simp only [tensorPolynomial, MvPolynomial.eval_sum, MvPolynomial.eval_mul,
    MvPolynomial.eval_C, MvPolynomial.eval_prod, MvPolynomial.eval_X]
  apply Finset.sum_congr rfl
  intro a _
  rw [T.map_smul_univ]
  simp [smul_eq_mul, mul_comm]

theorem tensor_polynomial_homogeneous {n d : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (b : Fin d → V) : (tensorPolynomial T b).IsHomogeneous n := by
  classical
  unfold tensorPolynomial
  apply MvPolynomial.IsHomogeneous.sum
  intro a _
  have hp : (∏ i : Fin n, MvPolynomial.X (R := ℝ) (a i)).IsHomogeneous n := by
    simpa using MvPolynomial.IsHomogeneous.prod Finset.univ
      (fun i : Fin n => MvPolynomial.X (R := ℝ) (a i)) (fun _ => 1)
      (fun i _ => MvPolynomial.isHomogeneous_X ℝ (a i))
  exact hp.C_mul _

theorem tensor_polynomial_basis_eval {n d : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (b : Basis (Fin d) ℝ V) (x : V) :
    MvPolynomial.eval (b.repr x) (tensorPolynomial T b) = diagonal T x := by
  rw [tensor_polynomial_eval, b.sum_repr x]

theorem tensor_polynomial_basis_compatible {n d e : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (b : Basis (Fin d) ℝ V) (c : Basis (Fin e) ℝ V) (x : V) :
    MvPolynomial.eval (b.repr x) (tensorPolynomial T b) =
      MvPolynomial.eval (c.repr x) (tensorPolynomial T c) := by
  rw [tensor_polynomial_basis_eval, tensor_polynomial_basis_eval]

theorem diagonal_smul {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (a : ℝ) (x : V) : diagonal T (a • x) = a ^ n * diagonal T x := by
  unfold diagonal
  rw [T.map_smul_univ (fun _ => a) (fun _ => x)]
  simp

end CMBLean
