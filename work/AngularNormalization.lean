import CMBLean.AngularOrthogonality

noncomputable section
namespace CMBLean
open MeasureTheory Metric
open scoped RealInnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Metric pairing split over a single orthonormal basis index. -/
theorem tensor_pairing_curry_sum {d n : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T U : RestSpaceForm V (n+1)) :
    tensorPairing b T U = ∑ i, tensorPairing b (T.curryLeft (b i)) (U.curryLeft (b i)) := by
  classical
  let E : (Fin d × (Fin n → Fin d)) ≃ (Fin (n+1) → Fin d) :=
    { toFun := fun p => Fin.cons p.1 p.2
      invFun := fun a => (a 0, fun j => a j.succ)
      left_inv := by intro p; cases p; rfl
      right_inv := by intro a; funext i; exact Fin.cases rfl (fun _ => rfl) i }
  let F (a : Fin (n+1) → Fin d) := T (fun j => b (a j)) * U (fun j => b (a j))
  change (∑ a, F a) = _
  rw [← Equiv.sum_comp E F, Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro a _
  have h : (fun j => b ((Fin.cons i a : Fin (n+1) → Fin d) j)) = Fin.cons (b i) (fun j => b (a j)) := by
    funext j
    exact Fin.cases rfl (fun _ => rfl) j
  change T (fun j => b ((Fin.cons i a : Fin (n+1) → Fin d) j)) * U (fun j => b ((Fin.cons i a : Fin (n+1) → Fin d) j)) = _
  rw [h]
  rfl

/-- Table III C5.5 coefficient, using the odd-product expression for βₙ. -/
def skyDelta (n : ℕ) : ℝ :=
  4 * Real.pi * ((n.factorial : ℝ) / ∏ j ∈ Finset.range n, (2 * (j : ℝ) + 1)) /
    (2 * (n : ℝ) + 1)

theorem sky_delta_zero : skyDelta 0 = 4 * Real.pi := by simp [skyDelta]

theorem sky_delta_succ (n : ℕ) :
    skyDelta (n+1) = (((n : ℝ)+1)/(2*(n : ℝ)+3)) * skyDelta n := by
  simp only [skyDelta, Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ, Finset.prod_range_succ]
  have hp : (∏ j ∈ Finset.range n, (2 * (j : ℝ) + 1)) ≠ 0 := by positivity
  have h1 : 2*(n : ℝ)+1 ≠ 0 := by positivity
  have h3 : 2*(n : ℝ)+3 ≠ 0 := by positivity
  rw [show 2*((n : ℝ)+1)+1 = 2*(n : ℝ)+3 by ring]
  field_simp
  ring

end CMBLean
