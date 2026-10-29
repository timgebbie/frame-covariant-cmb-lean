import CMBLean.GeneralReconstruction

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Average over all slot permutations, including the singleton permutation group at rank zero. -/
def tensorSymmetrize {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ :=
  (Fintype.card (Equiv.Perm (Fin n)) : ℝ)⁻¹ •
    ∑ s : Equiv.Perm (Fin n), T.domDomCongr s

theorem tensor_symmetrize_apply {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (x : Fin n → V) :
    tensorSymmetrize T x = (Fintype.card (Equiv.Perm (Fin n)) : ℝ)⁻¹ *
      ∑ s : Equiv.Perm (Fin n), T (fun i => x (s i)) := by
  simp [tensorSymmetrize, ContinuousMultilinearMap.domDomCongr_apply, smul_eq_mul]

theorem tensor_symmetrize_symmetric {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    SlotSymmetric (tensorSymmetrize T) := by
  intro s x
  rw [tensor_symmetrize_apply, tensor_symmetrize_apply]
  congr 1
  change (∑ p : Equiv.Perm (Fin n), T (fun i => x ((s * p) i))) = _
  exact Equiv.sum_comp (Equiv.mulLeft s) (fun p : Equiv.Perm (Fin n) => T (fun i => x (p i)))

theorem tensor_symmetrize_diagonal {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (x : V) :
    diagonal (tensorSymmetrize T) x = diagonal T x := by
  have hn : (Fintype.card (Equiv.Perm (Fin n)) : ℝ) ≠ 0 := by
    exact_mod_cast (Fintype.card_ne_zero : Fintype.card (Equiv.Perm (Fin n)) ≠ 0)
  simp [diagonal, tensor_symmetrize_apply, nsmul_eq_mul, hn]

theorem tensor_symmetrize_of_symmetric {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hT : SlotSymmetric T) : tensorSymmetrize T = T := by
  exact symmetric_tensor_diagonal_injective _ _ (tensor_symmetrize_symmetric T) hT
    (tensor_symmetrize_diagonal T)

theorem tensor_symmetrize_idempotent {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorSymmetrize (tensorSymmetrize T) = tensorSymmetrize T := by
  exact tensor_symmetrize_of_symmetric _ (tensor_symmetrize_symmetric T)

theorem tensor_symmetrize_unique {n : ℕ}
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hS : SlotSymmetric S) (h : ∀ x : V, diagonal S x = diagonal T x) :
    S = tensorSymmetrize T := by
  apply symmetric_tensor_diagonal_injective S (tensorSymmetrize T) hS
    (tensor_symmetrize_symmetric T)
  intro x
  rw [tensor_symmetrize_diagonal, h]

theorem tensor_symmetrize_eq_iff_diagonal {n : ℕ}
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorSymmetrize T = tensorSymmetrize S ↔ ∀ x : V, diagonal T x = diagonal S x := by
  constructor
  · intro h x
    rw [← tensor_symmetrize_diagonal T x, ← tensor_symmetrize_diagonal S x, h]
  · intro h
    apply symmetric_tensor_diagonal_injective _ _ (tensor_symmetrize_symmetric T)
      (tensor_symmetrize_symmetric S)
    intro x
    rw [tensor_symmetrize_diagonal, tensor_symmetrize_diagonal, h]

/-- A tensor whose diagonal is a product of continuous linear forms. -/
def productTensor {n : ℕ} (L : Fin n → V →L[ℝ] ℝ) :
    ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ :=
  (ContinuousMultilinearMap.mkPiAlgebra ℝ (Fin n) ℝ).compContinuousLinearMap L

theorem product_tensor_diagonal {n : ℕ} (L : Fin n → V →L[ℝ] ℝ) (x : V) :
    diagonal (productTensor L) x = ∏ i : Fin n, L i x := by
  simp [diagonal, productTensor, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    ContinuousMultilinearMap.mkPiAlgebra_apply]

theorem symmetric_product_exists_unique {n : ℕ} (L : Fin n → V →L[ℝ] ℝ) :
    ∃! T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ,
      SlotSymmetric T ∧ ∀ x : V, diagonal T x = ∏ i : Fin n, L i x := by
  refine ⟨tensorSymmetrize (productTensor L), ⟨tensor_symmetrize_symmetric _, ?_⟩, ?_⟩
  · intro x
    rw [tensor_symmetrize_diagonal, product_tensor_diagonal]
  · intro S hS
    apply tensor_symmetrize_unique (productTensor L) S hS.1
    intro x
    rw [hS.2 x, product_tensor_diagonal]

end CMBLean
