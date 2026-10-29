import CMBLean.TensorPolynomial
import Mathlib.Analysis.NormedSpace.Multilinear.Curry

namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

theorem symmetric_curry_left {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 1) => V) ℝ)
    (hT : SlotSymmetric T) (v : V) : SlotSymmetric (T.curryLeft v) := by
  intro s x
  let σ : Equiv.Perm (Fin (n + 1)) :=
    { toFun := Fin.cases 0 (fun i => (s i).succ)
      invFun := Fin.cases 0 (fun i => (s.symm i).succ)
      left_inv := by
        intro i
        refine Fin.cases ?_ (fun j => ?_) i <;> simp
      right_inv := by
        intro i
        refine Fin.cases ?_ (fun j => ?_) i <;> simp }
  have h := hT σ (Fin.cons v x)
  have heq : (fun i : Fin (n + 1) => (Fin.cons v x : Fin (n + 1) → V) (σ i)) =
      (Fin.cons v (fun i : Fin n => x (s i)) : Fin (n + 1) → V) := by
    funext i
    refine Fin.cases ?_ (fun j => ?_) i <;> simp [σ]
  rw [heq] at h
  exact h

theorem symmetric_diagonal_curry {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 1) => V) ℝ)
    (hT : SlotSymmetric T) (x v : V) :
    (fderiv ℝ (diagonal T) x) v = (n + 1) • diagonal (T.curryLeft v) x := by
  have h := symmetric_diagonal_derivative T hT x v (0 : Fin (n + 1))
  have heq : Function.update (fun _ : Fin (n + 1) => x) 0 v =
      Fin.cons v (fun _ : Fin n => x) := by
    funext i
    refine Fin.cases ?_ (fun j => ?_) i <;> simp
  simpa only [heq, diagonal, ContinuousMultilinearMap.curryLeft_apply] using h

theorem rank_zero_diagonal
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin 0 => V) ℝ)
    (x : V) (v : Fin 0 → V) : T v = diagonal T x := by
  unfold diagonal
  congr 1
  exact Subsingleton.elim _ _

theorem rank_one_diagonal
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin 1 => V) ℝ)
    (v : Fin 1 → V) : T v = diagonal T (v 0) := by
  unfold diagonal
  congr 1
  funext i
  have hi : i = 0 := Subsingleton.elim _ _
  rw [hi]

/-- Arbitrary finite rank injectivity; existence for arbitrary homogeneous polynomials is separate. -/
theorem symmetric_tensor_diagonal_injective {n : ℕ}
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hT : SlotSymmetric T) (hS : SlotSymmetric S)
    (h : ∀ x : V, diagonal T x = diagonal S x) : T = S := by
  induction n with
  | zero =>
      ext v
      rw [rank_zero_diagonal T (0 : V) v, rank_zero_diagonal S (0 : V) v, h]
  | succ n ih =>
      have hf : diagonal T = diagonal S := funext h
      have hc (v : V) : T.curryLeft v = S.curryLeft v := by
        apply ih (T.curryLeft v) (S.curryLeft v)
          (symmetric_curry_left T hT v) (symmetric_curry_left S hS v)
        intro x
        have hd := congrArg (fun f : V → ℝ => (fderiv ℝ f x) v) hf
        change (fderiv ℝ (diagonal T) x) v = (fderiv ℝ (diagonal S) x) v at hd
        rw [symmetric_diagonal_curry T hT, symmetric_diagonal_curry S hS] at hd
        simp only [nsmul_eq_mul] at hd
        exact mul_left_cancel₀ (by positivity : ((n + 1 : ℕ) : ℝ) ≠ 0) hd
      ext v
      have he := congrArg (fun A : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ =>
        A (Fin.tail v)) (hc (v 0))
      simpa only [ContinuousMultilinearMap.curryLeft_apply, Fin.cons_self_tail] using he

theorem symmetric_tensor_polynomial_injective {n d : ℕ}
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hT : SlotSymmetric T) (hS : SlotSymmetric S) (b : Basis (Fin d) ℝ V)
    (h : tensorPolynomial T b = tensorPolynomial S b) : T = S := by
  apply symmetric_tensor_diagonal_injective T S hT hS
  intro x
  have he := congrArg (MvPolynomial.eval (b.repr x)) h
  simpa only [tensor_polynomial_basis_eval] using he

end CMBLean
