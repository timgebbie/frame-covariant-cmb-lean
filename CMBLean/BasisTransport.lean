import CMBLean.MonomialSlots

noncomputable section
namespace CMBLean
variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [NormedAddCommGroup W] [NormedSpace ℝ W]

/-- Pull back every tensor slot along the same continuous linear map. -/
def tensorPullback {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => W) ℝ) (L : V →L[ℝ] W) :
    ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ :=
  T.compContinuousLinearMap (fun _ => L)

theorem tensor_pullback_apply {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => W) ℝ) (L : V →L[ℝ] W)
    (x : Fin n → V) : tensorPullback T L x = T (fun i => L (x i)) := rfl

theorem tensor_pullback_diagonal {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => W) ℝ) (L : V →L[ℝ] W)
    (x : V) : diagonal (tensorPullback T L) x = diagonal T (L x) := rfl

theorem tensor_pullback_symmetric {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => W) ℝ) (L : V →L[ℝ] W)
    (hT : SlotSymmetric T) : SlotSymmetric (tensorPullback T L) := by
  intro s x
  exact hT s (fun i => L (x i))

theorem homogeneous_unique_basis_diagonal_tensor {n d : ℕ}
    (b : Basis (Fin d) ℝ V) (p : MvPolynomial (Fin d) ℝ) (hp : p.IsHomogeneous n) :
    ∃! T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ,
      SlotSymmetric T ∧ ∀ x : V, diagonal T x = MvPolynomial.eval (b.repr x) p := by
  classical
  obtain ⟨T, hT, _⟩ := homogeneous_unique_coordinate_tensor p hp
  let S := tensorPullback T b.equivFunL.toContinuousLinearMap
  have hs : SlotSymmetric S := tensor_pullback_symmetric T _ hT.1
  have hd (x : V) : diagonal S x = MvPolynomial.eval (b.repr x) p := by
    rw [tensor_pullback_diagonal]
    simpa using hT.2 (b.equivFunL x)
  refine ⟨S, ⟨hs, hd⟩, ?_⟩
  intro U hU
  exact symmetric_tensor_diagonal_injective U S hU.1 hs
    (fun x => (hU.2 x).trans (hd x).symm)

theorem homogeneous_unique_basis_polynomial_tensor {n d : ℕ}
    (b : Basis (Fin d) ℝ V) (p : MvPolynomial (Fin d) ℝ) (hp : p.IsHomogeneous n) :
    ∃! T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ,
      SlotSymmetric T ∧ tensorPolynomial T b = p := by
  classical
  obtain ⟨T, hT, _⟩ := homogeneous_unique_basis_diagonal_tensor b p hp
  have ht : tensorPolynomial T b = p := by
    apply MvPolynomial.funext
    intro x
    have h := (tensor_polynomial_basis_eval T b (b.equivFunL.symm x)).trans
      (hT.2 (b.equivFunL.symm x))
    have hx : (b.repr (b.equivFunL.symm x) : Fin d → ℝ) = x :=
      b.equivFunL.apply_symm_apply x
    simpa only [hx] using h
  refine ⟨T, ⟨hT.1, ht⟩, ?_⟩
  intro S hS
  exact symmetric_tensor_polynomial_injective S T hS.1 hT.1 b (hS.2.trans ht.symm)

theorem basis_polynomial_representatives_agree {n d e : ℕ}
    (b : Basis (Fin d) ℝ V) (c : Basis (Fin e) ℝ V)
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hT : SlotSymmetric T) (hS : SlotSymmetric S) :
    T = S ↔ ∀ x : V,
      MvPolynomial.eval (b.repr x) (tensorPolynomial T b) =
      MvPolynomial.eval (c.repr x) (tensorPolynomial S c) := by
  simp only [tensor_polynomial_basis_eval]
  constructor
  · intro h x
    rw [h]
  · exact symmetric_tensor_diagonal_injective T S hT hS

end CMBLean
