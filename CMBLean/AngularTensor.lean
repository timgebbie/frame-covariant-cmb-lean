import CMBLean.SphereRestriction
import CMBLean.RaisingRankFactor

noncomputable section
namespace CMBLean
open MvPolynomial
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Every differentiable extension of the same symmetric tensor sky gives the
screened angular derivative of its restriction at the unit direction. -/
theorem sphere_restriction_symmetric_diagonal {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hT : SlotSymmetric T) (f : V → ℝ) (e K : V) (j : Fin n)
    (he : inner (𝕜 := ℝ) e e = 1) (hf : DifferentiableAt ℝ f e)
    (h : ∀ x, inner (𝕜 := ℝ) x x = 1 → f x = diagonal T x) :
    (fderiv ℝ f e) (screen e K) =
      n • T (Function.update (fun _ => e) j K) -
        inner (𝕜 := ℝ) e K * (n • diagonal T e) := by
  rw [sphere_restriction_screen_derivative f (diagonal T) e K he hf
    (diagonal_hasFDerivAt T e).differentiableAt h]
  exact symmetric_diagonal_screen T hT e K j

/-- Actual tensor equality, not only an equality of polynomial evaluations.
The symmetric linear-product representative A is the one whose existence was
proved in harmonic_raise_projector_exists. -/
theorem harmonic_raise_projector_tensor {n : ℕ}
    (b : OrthonormalBasis (Fin 3) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 1) => V) ℝ)
    (hT : SlotSymmetric T) (hh : coordinateLaplacian (tensorPolynomial T b) = 0)
    (v : V)
    (A : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hA : SlotSymmetric A)
    (hAp : tensorPolynomial A b =
      linearPolynomial (fun i => inner (𝕜 := ℝ) (b i) v) * tensorPolynomial T b) :
    tensorPSTFIn b A = A - ((n + 1 : ℝ) / (2 * (n : ℝ) + 3)) •
      tensorSymmetrize (tensorMetricInsert b (T.curryLeft v)) := by
  apply symmetric_tensor_diagonal_injective
  · exact tensor_pstf_in_symmetric b A
  · intro s x
    change A (fun i => x (s i)) - _ = A x - _
    rw [hA s x]
    congr 1
    change _ * tensorSymmetrize (tensorMetricInsert b (T.curryLeft v)) (fun i => x (s i)) = _
    rw [tensor_symmetrize_symmetric _ s x]
    rfl
  · intro x
    rw [tensor_raise_projector_rank_factor b T hT hh v x A hA hAp]
    have hslot : Function.update (fun _ : Fin (n + 1) => x) 0 v =
        Fin.cons v (fun _ : Fin n => x) := by
      funext i
      refine Fin.cases ?_ (fun j => ?_) i <;> simp
    have hcontract : T (Function.update (fun _ : Fin (n + 1) => x) 0 v) =
        diagonal (T.curryLeft v) x := by
      rw [hslot]
      rfl
    rw [hcontract]
    have ha := tensor_polynomial_inner_eval b A x
    rw [hAp] at ha
    have hl : (∑ i : Fin 3, inner (𝕜 := ℝ) (b i) v * inner (𝕜 := ℝ) (b i) x) =
        inner (𝕜 := ℝ) v x := by
      simpa only [real_inner_comm v] using b.sum_inner_mul_inner v x
    have ht := tensor_polynomial_inner_eval b T x
    simp only [basisPolynomial, eval_mul, linearPolynomial, eval_sum, eval_C, eval_X] at ha
    unfold basisPolynomial at ht
    rw [hl, ht] at ha
    have hi : diagonal (tensorMetricInsert b (T.curryLeft v)) x =
        inner (𝕜 := ℝ) x x * diagonal (T.curryLeft v) x := by
      have he : (fun _ : Fin (n + 2) => x) = Fin.cons x (Fin.cons x (fun _ : Fin n => x)) := by
        funext i
        exact Fin.cases rfl (fun j => Fin.cases rfl (fun k => rfl) j) i
      unfold diagonal
      rw [he, tensor_metric_insert_apply]
    change _ = diagonal A x - _ * diagonal (tensorSymmetrize (tensorMetricInsert b (T.curryLeft v))) x
    rw [tensor_symmetrize_diagonal, hi, ← ha]
    ring

end CMBLean
