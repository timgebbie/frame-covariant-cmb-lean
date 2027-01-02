import CMBLean.SingleTrace
import CMBLean.ShearReduction

/-! Paper 1 v5, App. B. The label 0 is removed at each step, so only
the upper triangle of a pairing is visited. Weights are evaluated
contractions, with symmetry and trace hypotheses stated on those values. -/
noncomputable section
namespace CMBLean

/-- Choose the partner of the first slot, then count placements missing it. -/
def tracePairSum : (n : ℕ) → (Fin n → Fin n → ℝ) → ℝ
  | 0, _ => 0
  | n + 1, w => (∑ j : Fin n, w 0 j.succ) +
      tracePairSum n (fun i j => w i.succ j.succ)

/-- Each of the unordered placements is counted once. -/
theorem trace_pair_card (n : ℕ) :
    tracePairSum n (fun _ _ => 1) = (n : ℝ) * ((n : ℝ) - 1) / 2 := by
  induction n with
  | zero => simp [tracePairSum]
  | succ n ih =>
    rw [tracePairSum, ih]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      Nat.cast_succ]
    ring

/-- Only strictly increasing labels need to be tested for internal traces. -/
theorem trace_pair_internal {n : ℕ} (w : Fin n → Fin n → ℝ)
    (h : ∀ i j, i < j → w i j = 0) : tracePairSum n w = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [tracePairSum, Finset.sum_eq_zero (fun j _ => h 0 j.succ (Fin.succ_pos j)), zero_add]
    exact ih _ (fun i j hij => h _ _ (Fin.succ_lt_succ_iff.mpr hij))

/-- The first two labels are the slots being traced. Separate their common
pair, both mixed rows and the trace-free tail, even for an empty tail. -/
theorem trace_pair_metric {n : ℕ} (w : Fin (n+2) → Fin (n+2) → ℝ) (x : ℝ)
    (h3 : w 0 (Fin.succ (0 : Fin (n+1))) = 3*x)
    (h0 : ∀ j : Fin n, w 0 j.succ.succ = x)
    (h1 : ∀ j : Fin n, w (Fin.succ (0 : Fin (n+1))) j.succ.succ = x)
    (ht : ∀ i j : Fin n, i < j → w i.succ.succ j.succ.succ = 0) :
    tracePairSum (n+2) w = (2*((n : ℝ)+2)-1)*x := by
  rw [tracePairSum, Fin.sum_univ_succ, tracePairSum,
    trace_pair_internal (fun i j : Fin n => w i.succ.succ j.succ.succ) ht]
  simp only [h3, h0, h1, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  ring

/-- The average over labelled pairs agrees with T01 on every PSTF input. -/
theorem trace_pair_tensor {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V) (Q : RestSpaceForm V n)
    (hQ : tensorPSTFIn b Q = Q) (w : Fin (n+2) → Fin (n+2) → ℝ)
    (h3 : w 0 (Fin.succ (0 : Fin (n+1))) = 3*1)
    (h0 : ∀ j : Fin n, w 0 j.succ.succ = 1)
    (h1 : ∀ j : Fin n, w (Fin.succ (0 : Fin (n+1))) j.succ.succ = 1)
    (ht : ∀ i j : Fin n, i < j → w i.succ.succ j.succ.succ = 0) :
    tensorMetricTrace b (tensorSymmetrize (tensorMetricInsert b Q)) =
      (tracePairSum (n+2) w / tracePairSum (n+2) (fun _ _ => 1)) • Q := by
  rw [trace_symmetrized_metric_insert_stf b Q hQ, trace_pair_metric w 1 h3 h0 h1 ht,
    trace_pair_card]
  congr 1
  push_cast
  rw [show (n : ℝ) + 2 - 1 = (n : ℝ) + 1 by ring]
  field_simp <;> ring

/-- In the first term of Eq. (33) the shear trace kills the distinguished
slot. Each brightness slot gives the same mixed contraction. -/
theorem trace_pair_shear_first {n : ℕ} (u : Fin (n+1) → ℝ) (x : ℝ)
    (hs : u 0 = 0) (hm : ∀ j : Fin n, u j.succ = x) :
    ∑ i, u i = (n : ℝ)*x := by
  rw [Fin.sum_univ_succ]
  simp [hs, hm]

/-- In the subtraction only pairs joining the free shear slot to a
brightness slot survive. Internal brightness traces vanish. -/
theorem trace_pair_shear_second {n : ℕ} (w : Fin (n+1) → Fin (n+1) → ℝ) (x : ℝ)
    (hm : ∀ j : Fin n, w 0 j.succ = x)
    (ht : ∀ i j : Fin n, i < j → w i.succ j.succ = 0) :
    tracePairSum (n+1) w = (n : ℝ)*x := by
  rw [tracePairSum, trace_pair_internal (fun i j : Fin n => w i.succ j.succ) ht]
  simp [hm]

/-- Combine the two normalisations and the other branch of Eq. (28).
Rank one is included. The rank-zero angular response is handled in T29. -/
theorem trace_pair_shear_weight {n : ℕ} (hn : 0 < n)
    (u : Fin (n+1) → ℝ) (w : Fin (n+1) → Fin (n+1) → ℝ) (x : ℝ)
    (hs : u 0 = 0) (hu : ∀ j : Fin n, u j.succ = x)
    (hw : ∀ j : Fin n, w 0 j.succ = x)
    (ht : ∀ i j : Fin n, i < j → w i.succ j.succ = 0) :
    (n : ℝ)/(2*n+1)*x + ((n : ℝ)+1)/(2*n+3) *
      ((∑ i, u i)/((n : ℝ)+1) - (n : ℝ)/(2*n+1) *
        (tracePairSum (n+1) w / tracePairSum (n+1) (fun _ _ => 1))) =
      2*(n : ℝ)/(2*n+3)*x := by
  rw [trace_pair_shear_first u x hs hu, trace_pair_shear_second w x hw ht, trace_pair_card]
  push_cast
  rw [add_sub_cancel_right]
  have hp : 0 < (n : ℝ) := by exact_mod_cast hn
  field_simp
  <;> ring

end CMBLean
