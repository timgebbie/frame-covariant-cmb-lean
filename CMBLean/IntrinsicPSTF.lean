import CMBLean.TensorCoordinates

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Complete component contraction, with no symmetry assumption. -/
def tensorPairing {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) : ℝ :=
  ∑ a : Fin n → Fin d, tensorCoordinates b T a * tensorCoordinates b S a

theorem tensor_pairing_basis_independent {n d e : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin e) ℝ V)
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorPairing b T S = tensorPairing c T S := by
  unfold tensorPairing
  simp_rw [tensor_coordinates_change_basis c b S, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro u hu
  rw [tensor_coordinates_change_basis b c T, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro a ha
  simp only [real_inner_comm]
  ring

theorem tensor_pairing_eq_inner {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorPairing b T S = inner (𝕜 := ℝ) (tensorCoordinates b T) (tensorCoordinates b S) := by
  simp [tensorPairing, PiLp.inner_apply, mul_comm]

private theorem pair_permutation {α : Type*} [DecidableEq α]
    (a b i j : α) (hab : a ≠ b) (hij : i ≠ j) :
    ∃ s : Equiv.Perm α, s a = i ∧ s b = j := by
  let t := Equiv.swap a i
  have ht : t b ≠ i := by
    intro h
    have hi : t a = i := by simp [t]
    exact hab (t.injective (hi.trans h.symm))
  refine ⟨t.trans (Equiv.swap (t b) j), ?_, ?_⟩
  · simp [Equiv.trans_apply, t, Equiv.swap_apply_of_ne_of_ne ht.symm hij]
  · simp

theorem tensor_coordinates_tracefree_iff {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hT : SlotSymmetric T) :
    CoordinateTraceFree (tensorCoordinates b T) ↔ tensorMetricTrace b T = 0 := by
  classical
  constructor
  · intro h
    cases d with
    | zero => simp [tensorMetricTrace]
    | succ d =>
      apply tensor_coordinates_injective b
      ext a
      change tensorMetricTrace b T (fun i => b (a i)) = 0
      rw [tensor_metric_trace_apply]
      let seed : Fin (n + 2) → Fin (d + 1) := Fin.cons 0 (Fin.cons 0 a)
      have hz := h (0 : Fin (n + 2)) (Fin.succ (0 : Fin (n + 1))) (by simp) seed
      change (∑ k : Fin (d + 1), T (fun i =>
        b ((Function.update (Function.update seed 0 k) (Fin.succ (0 : Fin (n + 1))) k) i))) = 0 at hz
      convert hz using 1
      apply Finset.sum_congr rfl
      intro k hk
      congr 1
      funext i
      refine Fin.cases ?_ (fun j => Fin.cases ?_ (fun l => ?_) j) i <;>
        simp [seed, Function.update, Fin.ext_iff]
  · intro hz i j hij a
    obtain ⟨s, hs0, hs1⟩ := pair_permutation
      (0 : Fin (n + 2)) (Fin.succ (0 : Fin (n + 1))) i j (by simp) hij
    have hs1' : s (1 : Fin (n + 2)) = j := by simpa using hs1
    let x : Fin n → V := fun l => b (a (s l.succ.succ))
    have he (k : Fin d) :
        T (fun l => b ((Function.update (Function.update a i k) j k) l)) =
          T (Fin.cons (b k) (Fin.cons (b k) x)) := by
      rw [← hT s]
      congr 1
      funext l
      refine Fin.cases ?_ (fun m => Fin.cases ?_ (fun q => ?_) m) l
      · simp [hs0, Function.update, hij]
      · simp [hs1', Function.update]
      · have h0 : s q.succ.succ ≠ i := by
          rw [← hs0]
          exact s.injective.ne (by
            intro he
            have hv := congrArg Fin.val he
            simp only [Fin.val_succ, Fin.val_zero] at hv
            omega)
        have h1 : s q.succ.succ ≠ j := by
          rw [← hs1]
          exact s.injective.ne (by
            intro he
            have hv := congrArg Fin.val he
            simp only [Fin.val_succ, Fin.val_zero] at hv
            omega)
        simp [x, Function.update, h0, h1]
    change (∑ k : Fin d, T (fun l => b ((Function.update (Function.update a i k) j k) l))) = 0
    simp_rw [he]
    rw [← tensor_metric_trace_apply, hz]
    rfl

theorem tensor_coordinates_stf_basis_iff {n d e : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin e) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    (CoordinateSymmetric (tensorCoordinates b T) ∧ CoordinateTraceFree (tensorCoordinates b T)) ↔
    (CoordinateSymmetric (tensorCoordinates c T) ∧ CoordinateTraceFree (tensorCoordinates c T)) := by
  have transport {d e : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
      (c : OrthonormalBasis (Fin e) ℝ V)
      (h : CoordinateSymmetric (tensorCoordinates b T) ∧ CoordinateTraceFree (tensorCoordinates b T)) :
      CoordinateSymmetric (tensorCoordinates c T) ∧ CoordinateTraceFree (tensorCoordinates c T) := by
    have hs := (tensor_coordinates_symmetric_iff b T).1 h.1
    refine ⟨(tensor_coordinates_symmetric_iff c T).2 hs, ?_⟩
    cases n with
    | zero => intro i; exact Fin.elim0 i
    | succ n =>
      cases n with
      | zero => intro i j hij; exact False.elim (hij (Fin.ext (by omega)))
      | succ n =>
        apply (tensor_coordinates_tracefree_iff c T hs).2
        rw [← tensor_metric_trace_basis_independent b c]
        exact (tensor_coordinates_tracefree_iff b T hs).1 h.2
  exact ⟨transport b c, transport c b⟩

theorem tensor_pstf_in_basis_independent {n d e : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin e) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorPSTFIn b T = tensorPSTFIn c T := by
  apply tensor_coordinates_injective b
  rw [tensor_pstf_in_components]
  apply coordinate_pstf_unique
  · apply (tensor_coordinates_stf_basis_iff c b _).1
    rw [tensor_pstf_in_components]
    exact coordinate_pstf_stf _
  · intro A hA
    let S := tensorFromCoordinates b A
    have hS : tensorCoordinates b S = A := tensor_coordinates_from_coordinates b A
    have hc := (tensor_coordinates_stf_basis_iff b c S).1 (by rw [hS]; exact hA)
    have h := coordinate_pstf_residual_orthogonal (tensorCoordinates c T) (tensorCoordinates c S) hc
    rw [← tensor_pstf_in_components] at h
    have hb := tensor_pairing_basis_independent b c (T - tensorPSTFIn c T) S
    simp only [tensor_pairing_eq_inner] at hb
    have subcoords (d : ℕ) (b : OrthonormalBasis (Fin d) ℝ V) :
        tensorCoordinates b (T - tensorPSTFIn c T) =
          tensorCoordinates b T - tensorCoordinates b (tensorPSTFIn c T) := rfl
    rw [subcoords, subcoords, hS, h] at hb
    exact hb

theorem tensor_pstf_in_fixed_iff {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ) :
    tensorPSTFIn b T = T ↔ SlotSymmetric T ∧ tensorMetricTrace b T = 0 := by
  constructor
  · intro h
    rw [← h]
    exact ⟨tensor_pstf_in_symmetric b T, tensor_pstf_in_trace_zero b T⟩
  · intro h
    apply tensor_coordinates_injective b
    rw [tensor_pstf_in_components]
    exact (coordinate_pstf_fixed_iff _).2
      ⟨(tensor_coordinates_symmetric_iff b T).2 h.1,
       (tensor_coordinates_tracefree_iff b T h.1).2 h.2⟩

theorem tensor_pstf_residual_orthogonal {n d e : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin e) ℝ V)
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hS : tensorPSTFIn b S = S) :
    tensorPairing c (T - tensorPSTFIn b T) S = 0 := by
  rw [← tensor_pairing_basis_independent b c, tensor_pairing_eq_inner]
  have hc : coordinatePSTF (tensorCoordinates b S) = tensorCoordinates b S := by
    rw [← tensor_pstf_in_components, hS]
  have h := coordinate_pstf_residual_orthogonal (tensorCoordinates b T) (tensorCoordinates b S)
    ((coordinate_pstf_fixed_iff _).1 hc)
  rw [← tensor_pstf_in_components] at h
  exact h

theorem tensor_pstf_contraction {n d e : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin e) ℝ V)
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hS : tensorPSTFIn b S = S) :
    tensorPairing c (tensorPSTFIn b T) S = tensorPairing c T S := by
  have h := tensor_pstf_residual_orthogonal b c T S hS
  simp only [tensor_pairing_eq_inner] at h ⊢
  change inner (𝕜 := ℝ) (tensorCoordinates c T - tensorCoordinates c (tensorPSTFIn b T))
    (tensorCoordinates c S) = 0 at h
  rw [inner_sub_left] at h
  exact (sub_eq_zero.mp h).symm

end CMBLean
