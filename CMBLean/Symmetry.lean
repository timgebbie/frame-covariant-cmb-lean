import CMBLean.Diagonal

namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Ordinary invariance under every permutation of tensor slots. -/
def SlotSymmetric {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) : Prop :=
  ∀ (s : Equiv.Perm (Fin n)) (x : Fin n → V), T (fun i => x (s i)) = T x

theorem symmetric_slot_equal {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hT : SlotSymmetric T) (x v : V) (i j : Fin n) :
    T (Function.update (fun _ => x) i v) =
      T (Function.update (fun _ => x) j v) := by
  have h := hT (Equiv.swap i j) (Function.update (fun _ => x) i v)
  have heq : (fun k => Function.update (fun _ => x) i v (Equiv.swap i j k)) =
      Function.update (fun _ => x) j v := by
    funext k
    by_cases hij : i = j
    · subst j
      by_cases hki : k = i <;>
        simp [Equiv.swap_apply_def, Function.update_apply, hki]
    · by_cases hki : k = i
      · subst k
        simp [Function.update_apply, hij, Ne.symm hij]
      · by_cases hkj : k = j
        · subst k
          simp [Function.update_apply, hij, Ne.symm hij]
        · simp [Equiv.swap_apply_def, Function.update_apply, hki, hkj]
  rw [heq] at h
  exact h.symm

theorem symmetric_diagonal_derivative {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hT : SlotSymmetric T) (x v : V) (j : Fin n) :
    (fderiv ℝ (diagonal T) x) v =
      n • T (Function.update (fun _ => x) j v) := by
  rw [diagonal_fderiv, diagonal_deriv_apply]
  calc
    _ = ∑ _i : Fin n, T (Function.update (fun _ => x) j v) := by
      apply Finset.sum_congr rfl
      intro i _
      exact symmetric_slot_equal T hT x v i j
    _ = _ := by simp

section Screen
variable [InnerProductSpace ℝ V]

theorem symmetric_diagonal_screen {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hT : SlotSymmetric T) (e K : V) (j : Fin n) :
    (fderiv ℝ (diagonal T) e) (screen e K) =
      n • T (Function.update (fun _ => e) j K) -
        inner (𝕜 := ℝ) e K * (n • diagonal T e) := by
  rw [diagonal_fderiv_screen, symmetric_diagonal_derivative T hT e K j]
end Screen
end CMBLean
