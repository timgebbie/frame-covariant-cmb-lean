import CMBLean.IntrinsicPSTF

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

private theorem sum_fin_cons {n d : ℕ} (f : (Fin (n + 1) → Fin d) → ℝ) :
    (∑ a, f a) = ∑ i, ∑ a, f (Fin.cons i a) := by
  classical
  let e : (Fin d × (Fin n → Fin d)) ≃ (Fin (n + 1) → Fin d) :=
    { toFun := fun p => Fin.cons p.1 p.2
      invFun := fun a => (a 0, fun j => a j.succ)
      left_inv := by intro p; cases p; rfl
      right_inv := by
        intro a
        funext i
        exact Fin.cases rfl (fun j => rfl) i }
  simpa only [Fintype.sum_prod_type] using (Equiv.sum_comp e f).symm

/-- Insert the Euclidean metric into the first two component slots.
No symmetry or trace-freeness is imposed on the remaining tensor. -/
def coordinateMetricInsert {n d : ℕ} (Q : TensorCoordinates n d) :
    TensorCoordinates (n + 2) d :=
  (WithLp.equiv 2 _).symm (fun a =>
    if a 0 = a 1 then Q (fun i => a i.succ.succ) else 0)

/-- Metric insertion as an actual continuous multilinear tensor, through the
already proved component equivalence. Its intrinsic formula is proved below. -/
def tensorMetricInsert {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (Q : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ :=
  tensorFromCoordinates b (coordinateMetricInsert (tensorCoordinates b Q))

theorem tensor_metric_insert_components {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (Q : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorCoordinates b (tensorMetricInsert b Q) =
      coordinateMetricInsert (tensorCoordinates b Q) :=
  tensor_coordinates_from_coordinates b _

theorem tensor_metric_insert_pairing {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (Q : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (S : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ) :
    tensorPairing b (tensorMetricInsert b Q) S =
      tensorPairing b Q (tensorMetricTrace b S) := by
  classical
  unfold tensorPairing
  rw [tensor_metric_insert_components]
  change (∑ a : Fin (n + 2) → Fin d,
    (if a 0 = a 1 then Q (fun i => b (a i.succ.succ)) else 0) *
      S (fun i => b (a i))) =
    ∑ a : Fin n → Fin d, Q (fun i => b (a i)) *
      tensorMetricTrace b S (fun i => b (a i))
  rw [sum_fin_cons]
  simp_rw [sum_fin_cons]
  simp only [Fin.cons_zero, Fin.cons_one, Fin.cons_succ, ite_mul, zero_mul,
    Finset.sum_ite_irrel, Finset.sum_const_zero]
  simp only [Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a ha
  rw [tensor_metric_trace_apply, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k hk
  congr 2
  funext i
  exact Fin.cases rfl (fun j => Fin.cases rfl (fun l => rfl) j) i

theorem tensor_metric_insert_tracefree_pairing {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (Q : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (S : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hS : tensorMetricTrace b S = 0) :
    tensorPairing b (tensorMetricInsert b Q) S = 0 := by
  rw [tensor_metric_insert_pairing, hS]
  simp [tensorPairing, tensorCoordinates]

theorem tensor_metric_insert_apply {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (Q : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (x y : V) (z : Fin n → V) :
    tensorMetricInsert b Q (Fin.cons x (Fin.cons y z)) =
      inner (𝕜 := ℝ) x y * Q z := by
  classical
  rw [tensorMetricInsert, tensor_from_coordinates_apply, sum_fin_cons]
  simp_rw [sum_fin_cons]
  simp only [coordinateMetricInsert, WithLp.equiv_symm_pi_apply, Fin.cons_zero, Fin.cons_one,
    Fin.cons_succ, Fin.prod_univ_succ, ite_mul, zero_mul,
    Finset.sum_ite_irrel, Finset.sum_const_zero]
  simp only [Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  rw [tensor_coordinate_expansion b Q z]
  have hb := b.sum_inner_mul_inner x y
  rw [← hb, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro a ha
  have he : (fun j : Fin n => (Fin.cons i (Fin.cons i a) : Fin (n + 2) → Fin d) j.succ.succ) = a := by
    funext j
    rfl
  rw [he]
  simp only [real_inner_comm]
  ring

theorem tensor_symmetrize_pairing {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hS : SlotSymmetric S) :
    tensorPairing b (tensorSymmetrize T) S = tensorPairing b T S := by
  classical
  have hp (s : Equiv.Perm (Fin n)) :
      (∑ a : Fin n → Fin d, T (fun i => b (a (s i))) * S (fun i => b (a i))) =
      tensorPairing b T S := by
    let e : (Fin n → Fin d) ≃ (Fin n → Fin d) :=
      { toFun := fun a i => a (s i)
        invFun := fun a i => a (s.symm i)
        left_inv := by intro a; funext i; simp
        right_inv := by intro a; funext i; simp }
    have h := Equiv.sum_comp e (fun a => T (fun i => b (a i)) * S (fun i => b (a i)))
    change (∑ a : Fin n → Fin d, T (fun i => b (a (s i))) * S (fun i => b (a (s i)))) = tensorPairing b T S at h
    have hs (a : Fin n → Fin d) : S (fun i => b (a (s i))) = S (fun i => b (a i)) := hS s (fun i => b (a i))
    simpa only [hs] using h
  have hn : (Fintype.card (Equiv.Perm (Fin n)) : ℝ) ≠ 0 := by
    exact_mod_cast (Fintype.card_ne_zero : Fintype.card (Equiv.Perm (Fin n)) ≠ 0)
  change (∑ a : Fin n → Fin d, tensorSymmetrize T (fun i => b (a i)) *
    S (fun i => b (a i))) = _
  simp_rw [tensor_symmetrize_apply, mul_assoc, Finset.sum_mul]
  rw [← Finset.mul_sum, Finset.sum_comm]
  simp only [hp, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  exact inv_mul_cancel_left₀ hn _

theorem tensor_symmetrized_metric_insert_tracefree_pairing {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (Q : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (S : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hS : SlotSymmetric S) (htrace : tensorMetricTrace b S = 0) :
    tensorPairing b (tensorSymmetrize (tensorMetricInsert b Q)) S = 0 := by
  rw [tensor_symmetrize_pairing b _ _ hS,
    tensor_metric_insert_tracefree_pairing b Q S htrace]

theorem tensor_pstf_unique {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hS : SlotSymmetric S) (htrace : tensorMetricTrace b S = 0)
    (horth : ∀ B : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ,
      SlotSymmetric B → tensorMetricTrace b B = 0 → tensorPairing b (T - S) B = 0) :
    tensorPSTFIn b T = S := by
  apply tensor_coordinates_injective b
  rw [tensor_pstf_in_components]
  apply coordinate_pstf_unique
  · exact ⟨(tensor_coordinates_symmetric_iff b S).2 hS,
      (tensor_coordinates_tracefree_iff b S hS).2 htrace⟩
  · intro A hA
    let B := tensorFromCoordinates b A
    have hc : tensorCoordinates b B = A := tensor_coordinates_from_coordinates b A
    have hs : SlotSymmetric B := (tensor_coordinates_symmetric_iff b B).1 (by
      rw [hc]; exact hA.1)
    have ht : tensorMetricTrace b B = 0 := (tensor_coordinates_tracefree_iff b B hs).1 (by
      rw [hc]; exact hA.2)
    have h := horth B hs ht
    rw [tensor_pairing_eq_inner, hc] at h
    exact h

theorem tensor_pstf_eq_of_metric_correction {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (Q : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (c : ℝ)
    (hS : SlotSymmetric S) (htrace : tensorMetricTrace b S = 0)
    (hdiff : T - S = c • tensorSymmetrize (tensorMetricInsert b Q)) :
    tensorPSTFIn b T = S := by
  apply tensor_pstf_unique b T S hS htrace
  intro B hB ht
  rw [hdiff]
  change (∑ a : Fin (n + 2) → Fin d,
    (c * tensorSymmetrize (tensorMetricInsert b Q) (fun i => b (a i))) *
      B (fun i => b (a i))) = 0
  simp_rw [mul_assoc]
  rw [← Finset.mul_sum]
  change c * tensorPairing b (tensorSymmetrize (tensorMetricInsert b Q)) B = 0
  rw [tensor_symmetrized_metric_insert_tracefree_pairing b Q B hB ht, mul_zero]

end CMBLean
