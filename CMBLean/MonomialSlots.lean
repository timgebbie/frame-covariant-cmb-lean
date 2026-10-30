import CMBLean.MonomialExpansion
import Mathlib

noncomputable section
namespace CMBLean
open MvPolynomial

/-- One slot for each occurrence of a coordinate in a monomial. -/
abbrev MonomialSlots {d : ℕ} (m : Fin d →₀ ℕ) := Σ i : Fin d, Fin (m i)

theorem monomial_slot_card {d : ℕ} (m : Fin d →₀ ℕ) :
    Fintype.card (MonomialSlots m) = m.degree := by
  classical
  rw [show Fintype.card (MonomialSlots m) = ∑ i : Fin d, m i by
    simp [MonomialSlots, Fintype.card_sigma]]
  change (∑ i : Fin d, m i) = ∑ i ∈ m.support, m i
  exact (Finset.sum_subset (Finset.subset_univ m.support)
    (fun i _ hi => Finsupp.not_mem_support_iff.mp hi)).symm

theorem monomial_slot_product {d : ℕ} (m : Fin d →₀ ℕ) (x : Fin d → ℝ) :
    (∏ s : MonomialSlots m, x s.1) = ∏ i : Fin d, x i ^ m i := by
  classical
  simp [MonomialSlots, Fintype.prod_sigma]

theorem monomial_fin_factors {d n : ℕ} (m : Fin d →₀ ℕ) (hm : m.degree = n) :
    ∃ a : Fin n → Fin d, ∀ x : Fin d → ℝ,
      (∏ i : Fin n, x (a i)) = ∏ j : Fin d, x j ^ m j := by
  classical
  let e : Fin n ≃ MonomialSlots m :=
    (Fintype.equivFinOfCardEq ((monomial_slot_card m).trans hm)).symm
  refine ⟨fun i => (e i).1, ?_⟩
  intro x
  exact (Equiv.prod_comp e (fun s : MonomialSlots m => x s.1)).trans
    (monomial_slot_product m x)

theorem homogeneous_coordinate_products {d n : ℕ} (p : MvPolynomial (Fin d) ℝ)
    (hp : p.IsHomogeneous n) :
    ∃ a : p.support → Fin n → Fin d, ∀ x : Fin d → ℝ,
      eval x p = ∑ m : p.support, coeff m.val p * ∏ i : Fin n, x (a m i) := by
  classical
  choose a ha using fun m : p.support =>
    monomial_fin_factors m.val (homogeneous_support_degree p hp m.val m.property)
  refine ⟨a, ?_⟩
  intro x
  calc
    eval x p = ∑ m : p.support, coeff m.val p * ∏ i : Fin d, x i ^ m.val i := by
      exact (polynomial_evaluation_expansion p x).trans
        (Finset.sum_coe_sort p.support
          (fun m => coeff m p * ∏ i : Fin d, x i ^ m i)).symm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro m _
      rw [ha m x]

theorem homogeneous_unique_coordinate_tensor {d n : ℕ} (p : MvPolynomial (Fin d) ℝ)
    (hp : p.IsHomogeneous n) :
    ∃! T : ContinuousMultilinearMap ℝ (fun _ : Fin n => Fin d → ℝ) ℝ,
      SlotSymmetric T ∧ ∀ x : Fin d → ℝ, diagonal T x = eval x p := by
  classical
  obtain ⟨a, ha⟩ := homogeneous_coordinate_products p hp
  let L : p.support → Fin n → (Fin d → ℝ) →L[ℝ] ℝ :=
    fun m i => ContinuousLinearMap.proj (a m i)
  obtain ⟨T, hT, hu⟩ := symmetric_product_sum_exists_unique
    (fun m : p.support => coeff m.val p) L
  have he (x : Fin d → ℝ) :
      (∑ m : p.support, coeff m.val p * ∏ i : Fin n, L m i x) = eval x p := by
    simpa [L] using (ha x).symm
  refine ⟨T, ⟨hT.1, fun x => (hT.2 x).trans (he x)⟩, ?_⟩
  intro S hS
  exact hu S ⟨hS.1, fun x => (hS.2 x).trans (he x).symm⟩

theorem homogeneous_unique_coordinate_polynomial_tensor {d n : ℕ}
    (p : MvPolynomial (Fin d) ℝ) (hp : p.IsHomogeneous n) :
    ∃! T : ContinuousMultilinearMap ℝ (fun _ : Fin n => Fin d → ℝ) ℝ,
      SlotSymmetric T ∧ tensorPolynomial T (Pi.basisFun ℝ (Fin d)) = p := by
  classical
  obtain ⟨T, hT, hu⟩ := homogeneous_unique_coordinate_tensor p hp
  have ht : tensorPolynomial T (Pi.basisFun ℝ (Fin d)) = p := by
    apply MvPolynomial.funext
    intro x
    have he := tensor_polynomial_basis_eval T (Pi.basisFun ℝ (Fin d)) x
    simpa using he.trans (hT.2 x)
  refine ⟨T, ⟨hT.1, ht⟩, ?_⟩
  intro S hS
  exact symmetric_tensor_polynomial_injective S T hS.1 hT.1
    (Pi.basisFun ℝ (Fin d)) (hS.2.trans ht.symm)

end CMBLean
