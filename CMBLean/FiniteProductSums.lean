import CMBLean.Symmetrization

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

theorem slot_symmetric_smul {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hT : SlotSymmetric T) (c : ℝ) : SlotSymmetric (c • T) := by
  intro s x
  simp only [ContinuousMultilinearMap.smul_apply, hT s x]

theorem slot_symmetric_sum {n : ℕ} {α : Type*} [Fintype α]
    (T : α → ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hT : ∀ a, SlotSymmetric (T a)) : SlotSymmetric (∑ a, T a) := by
  intro s x
  simp only [ContinuousMultilinearMap.sum_apply]
  apply Finset.sum_congr rfl
  intro a _
  exact hT a s x

theorem diagonal_tensor_smul {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (c : ℝ) (x : V) :
    diagonal (c • T) x = c * diagonal T x := by
  simp [diagonal, smul_eq_mul]

theorem diagonal_tensor_sum {n : ℕ} {α : Type*} [Fintype α]
    (T : α → ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (x : V) :
    diagonal (∑ a, T a) x = ∑ a, diagonal (T a) x := by
  simp [diagonal, ContinuousMultilinearMap.sum_apply]

theorem tensor_symmetrize_smul {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (c : ℝ) :
    tensorSymmetrize (c • T) = c • tensorSymmetrize T := by
  apply symmetric_tensor_diagonal_injective _ _ (tensor_symmetrize_symmetric _)
    (slot_symmetric_smul _ (tensor_symmetrize_symmetric T) c)
  intro x
  rw [tensor_symmetrize_diagonal, diagonal_tensor_smul, diagonal_tensor_smul,
    tensor_symmetrize_diagonal]

theorem tensor_symmetrize_sum {n : ℕ} {α : Type*} [Fintype α]
    (T : α → ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorSymmetrize (∑ a, T a) = ∑ a, tensorSymmetrize (T a) := by
  apply symmetric_tensor_diagonal_injective _ _ (tensor_symmetrize_symmetric _)
    (slot_symmetric_sum _ (fun a => tensor_symmetrize_symmetric (T a)))
  intro x
  rw [tensor_symmetrize_diagonal, diagonal_tensor_sum, diagonal_tensor_sum]
  apply Finset.sum_congr rfl
  intro a _
  exact (tensor_symmetrize_diagonal (T a) x).symm

/-- Weighted finite sums of symmetrised products of continuous linear forms. -/
def symmetricProductSum {n : ℕ} {α : Type*} [Fintype α]
    (c : α → ℝ) (L : α → Fin n → V →L[ℝ] ℝ) :
    ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ :=
  ∑ a, c a • tensorSymmetrize (productTensor (L a))

theorem symmetric_product_sum_symmetric {n : ℕ} {α : Type*} [Fintype α]
    (c : α → ℝ) (L : α → Fin n → V →L[ℝ] ℝ) :
    SlotSymmetric (symmetricProductSum c L) := by
  apply slot_symmetric_sum
  intro a
  exact slot_symmetric_smul _ (tensor_symmetrize_symmetric _) _

theorem symmetric_product_sum_diagonal {n : ℕ} {α : Type*} [Fintype α]
    (c : α → ℝ) (L : α → Fin n → V →L[ℝ] ℝ) (x : V) :
    diagonal (symmetricProductSum c L) x = ∑ a, c a * ∏ i : Fin n, L a i x := by
  simp [symmetricProductSum, diagonal_tensor_sum, diagonal_tensor_smul,
    tensor_symmetrize_diagonal, product_tensor_diagonal]

theorem symmetric_product_sum_exists_unique {n : ℕ} {α : Type*} [Fintype α]
    (c : α → ℝ) (L : α → Fin n → V →L[ℝ] ℝ) :
    ∃! T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ,
      SlotSymmetric T ∧ ∀ x : V, diagonal T x = ∑ a, c a * ∏ i : Fin n, L a i x := by
  refine ⟨symmetricProductSum c L, ⟨symmetric_product_sum_symmetric c L,
    symmetric_product_sum_diagonal c L⟩, ?_⟩
  intro S hS
  apply symmetric_tensor_diagonal_injective _ _ hS.1 (symmetric_product_sum_symmetric c L)
  intro x
  rw [hS.2 x, symmetric_product_sum_diagonal]

end CMBLean
