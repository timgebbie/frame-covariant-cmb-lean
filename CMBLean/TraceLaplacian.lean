import CMBLean.MetricTrace

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V]

section Normed
variable [NormedSpace ℝ V]

theorem symmetric_tensor_dom_permute {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hT : SlotSymmetric T) (s : Equiv.Perm (Fin n)) : T.domDomCongr s = T := by
  ext x
  exact hT s x

theorem symmetric_diagonal_second_derivative {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hT : SlotSymmetric T) (x v w : V) :
    (fderiv ℝ (fun y => (fderiv ℝ (diagonal T) y) v) x) w =
      ((n + 2 : ℕ) : ℝ) * ((n + 1 : ℕ) : ℝ) *
        T (Fin.cons v (Fin.cons w (fun _ : Fin n => x))) := by
  have hf : (fun y => (fderiv ℝ (diagonal T) y) v) =
      fun y => ((n + 2 : ℕ) : ℝ) * diagonal (T.curryLeft v) y := by
    funext y
    simpa only [nsmul_eq_mul] using symmetric_diagonal_curry T hT y v
  rw [hf, fderiv_const_mul (diagonal_hasFDerivAt (T.curryLeft v) x).differentiableAt]
  rw [ContinuousLinearMap.smul_apply, smul_eq_mul,
    symmetric_diagonal_curry _ (symmetric_curry_left T hT v)]
  simp only [nsmul_eq_mul, diagonal, ContinuousMultilinearMap.curryLeft_apply, mul_assoc]

end Normed

section Inner
variable [InnerProductSpace ℝ V]

/-- Analytic second-derivative contraction in a chosen finite orthonormal basis.
For arbitrary nonsmooth functions fderiv is total; harmonicity claims below concern tensor polynomials. -/
def basisLaplacian {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (f : V → ℝ) (x : V) : ℝ :=
  ∑ i, (fderiv ℝ (fun y => (fderiv ℝ f y) (b i)) x) (b i)

theorem tensor_metric_trace_dom_permute {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hT : SlotSymmetric T) (s : Equiv.Perm (Fin (n + 2))) :
    tensorMetricTrace b (T.domDomCongr s) = tensorMetricTrace b T := by
  rw [symmetric_tensor_dom_permute T hT s]

/-- All slot pairs are covered by permutations, with the remaining slots transported by that permutation. -/
theorem tensor_metric_trace_permuted_apply {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hT : SlotSymmetric T) (s : Equiv.Perm (Fin (n + 2))) (x : Fin n → V) :
    (∑ i, T (fun j => (Fin.cons (b i) (Fin.cons (b i) x) : Fin (n + 2) → V) (s j))) =
      tensorMetricTrace b T x := by
  rw [tensor_metric_trace_apply]
  apply Finset.sum_congr rfl
  intro i _
  exact hT s (Fin.cons (b i) (Fin.cons (b i) x))

theorem diagonal_laplacian_eq_trace {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hT : SlotSymmetric T) (x : V) :
    basisLaplacian b (diagonal T) x =
      ((n + 2 : ℕ) : ℝ) * ((n + 1 : ℕ) : ℝ) * diagonal (tensorMetricTrace b T) x := by
  unfold basisLaplacian
  simp_rw [symmetric_diagonal_second_derivative T hT]
  rw [tensor_metric_trace_diagonal, Finset.mul_sum]

theorem diagonal_laplacian_basis_independent {n d e : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin e) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hT : SlotSymmetric T) (x : V) :
    basisLaplacian b (diagonal T) x = basisLaplacian c (diagonal T) x := by
  rw [diagonal_laplacian_eq_trace b T hT, diagonal_laplacian_eq_trace c T hT,
    tensor_metric_trace_basis_independent b c T]

theorem tensor_metric_trace_zero_iff_laplacian {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hT : SlotSymmetric T) :
    tensorMetricTrace b T = 0 ↔ ∀ x : V, basisLaplacian b (diagonal T) x = 0 := by
  constructor
  · intro h x
    rw [diagonal_laplacian_eq_trace b T hT, h]
    simp [diagonal]
  · intro h
    have hd (x : V) : diagonal (tensorMetricTrace b T) x = 0 := by
      have hx := h x
      rw [diagonal_laplacian_eq_trace b T hT] at hx
      exact (mul_eq_zero.mp hx).resolve_left (by positivity)
    apply symmetric_tensor_diagonal_injective _ _ (tensor_metric_trace_symmetric b T hT)
    · intro s x
      simp
    · intro x
      simpa [diagonal] using hd x

theorem homogeneous_harmonic_unique_tracefree_tensor {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (p : MvPolynomial (Fin d) ℝ)
    (hp : p.IsHomogeneous (n + 2))
    (hh : ∀ x : V,
      basisLaplacian b (fun y => MvPolynomial.eval (b.toBasis.repr y) p) x = 0) :
    ∃! T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ,
      SlotSymmetric T ∧ tensorPolynomial T b.toBasis = p ∧ tensorMetricTrace b T = 0 := by
  obtain ⟨T, hT, hu⟩ := homogeneous_unique_basis_polynomial_tensor b.toBasis p hp
  have hf : diagonal T = fun y => MvPolynomial.eval (b.toBasis.repr y) p := by
    funext y
    rw [← tensor_polynomial_basis_eval T b.toBasis y, hT.2]
  have hz : tensorMetricTrace b T = 0 :=
    (tensor_metric_trace_zero_iff_laplacian b T hT.1).2 (by
      intro x
      rw [hf]
      exact hh x)
  refine ⟨T, ⟨hT.1, hT.2, hz⟩, ?_⟩
  intro S hS
  exact hu S ⟨hS.1, hS.2.1⟩

end Inner
end CMBLean

