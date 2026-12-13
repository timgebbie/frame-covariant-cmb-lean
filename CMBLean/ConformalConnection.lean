import CMBLean.AngularContractions
import CMBLean.AngularRaising
import CMBLean.Rotation

noncomputable section
namespace CMBLean

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- At one event the arguments of a contravariant tensor are test covectors
identified with vectors by the rest metric. B acts on these tests by transpose. -/
def upperSlotSum {n : ℕ} (T : RestSpaceForm V n) (B : V →L[ℝ] V) : RestSpaceForm V n :=
  ∑ i : Fin n, T.compContinuousLinearMap
    (Function.update (fun _ : Fin n => ContinuousLinearMap.id ℝ V) i B)

/-- The common component derivative dT in a fixed chart, plus one positive
connection action per upper index, in the chosen derivative direction. -/
def upperDerivative {n : ℕ} (T dT : RestSpaceForm V n) (B : V →L[ℝ] V) :=
  dT + upperSlotSum T B

theorem upper_slot_sum_apply {n : ℕ} (T : RestSpaceForm V n) (B : V →L[ℝ] V)
    (x : Fin n → V) :
    upperSlotSum T B x = ∑ i : Fin n, T (Function.update x i (B (x i))) := by
  rw [upperSlotSum, ContinuousMultilinearMap.sum_apply]
  apply Finset.sum_congr rfl
  intro i _
  rw [ContinuousMultilinearMap.compContinuousLinearMap_apply]
  congr 1
  funext j
  by_cases h : j = i
  · subst j
    simp
  · simp [Function.update_apply, h]

theorem upper_derivative_difference {n : ℕ} (T dT : RestSpaceForm V n)
    (B B₀ : V →L[ℝ] V) :
    upperDerivative T dT B - upperDerivative T dT B₀ = upperSlotSum T (B-B₀) := by
  unfold upperDerivative
  rw [show dT + upperSlotSum T B - (dT + upperSlotSum T B₀) =
      upperSlotSum T B - upperSlotSum T B₀ by abel]
  ext x
  rw [ContinuousMultilinearMap.sub_apply, upper_slot_sum_apply, upper_slot_sum_apply,
    upper_slot_sum_apply, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  exact (map_sub (T.toContinuousLinearMap x i) (B (x i)) (B₀ (x i))).symm

/-- (57) tested on arbitrary slots. C is the difference of the two connection
matrices at the chosen derivative direction. Expand the replacement index
in an orthonormal basis. Specialising x to basis vectors gives the components. -/
theorem upper_connection_slots {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (T dT : RestSpaceForm V n) (B B₀ : V →L[ℝ] V) (C : V → V)
    (hC : ∀ y z, inner (𝕜 := ℝ) z ((B-B₀) y) = inner (𝕜 := ℝ) y (C z))
    (x : Fin n → V) :
    (upperDerivative T dT B - upperDerivative T dT B₀) x =
      ∑ i : Fin n, ∑ j : Fin 3, inner (𝕜 := ℝ) (x i) (C (b j)) *
        T (Function.update x i (b j)) := by
  rw [upper_derivative_difference, upper_slot_sum_apply]
  apply Finset.sum_congr rfl
  intro i _
  have h := congrArg (T.toContinuousLinearMap x i) (b.sum_repr' ((B-B₀) (x i)))
  simp only [map_sum, map_smul, smul_eq_mul, hC] at h
  exact h.symm

/-- (58)–(59) from the torsion-free difference and the conformal metric
variation. Here g is the rest-space representative of D Φ_C. -/
theorem conformal_connection_direction (C : V → V → V) (g : V)
    (hs : ∀ x y, C x y = C y x)
    (hm : ∀ x y z, inner (𝕜 := ℝ) z (C x y) + inner (𝕜 := ℝ) y (C x z) =
      2 * inner (𝕜 := ℝ) g x * inner (𝕜 := ℝ) y z) (e y : V) :
    C e y = inner (𝕜 := ℝ) g y • e + inner (𝕜 := ℝ) g e • y -
      inner (𝕜 := ℝ) e y • g := by
  apply ext_inner_left ℝ
  intro z
  have h₁ := hm e y z
  have h₂ := hm y e z
  have h₃ := hm z e y
  rw [hs y e] at h₂
  rw [hs z e, hs z y] at h₃
  simp only [inner_sub_right, inner_add_right, real_inner_smul_right]
  rw [real_inner_comm e z, real_inner_comm y z, real_inner_comm g z]
  linarith only [h₁, h₂, h₃]

/-- Transpose of the direction-contracted connection, acting on the test slot. -/
def conformalDual (g e : V) : V →L[ℝ] V :=
  (innerSL ℝ e).smulRight g + inner (𝕜 := ℝ) g e • ContinuousLinearMap.id ℝ V -
    (innerSL ℝ g).smulRight e

theorem conformal_dual_apply (g e y : V) :
    conformalDual g e y = inner (𝕜 := ℝ) e y • g + inner (𝕜 := ℝ) g e • y -
      inner (𝕜 := ℝ) g y • e := by
  simp [conformalDual]

theorem conformal_upper_difference {n : ℕ} (T dT : RestSpaceForm V n)
    (B B₀ : V →L[ℝ] V) (C : V → V → V) (g e : V)
    (hs : ∀ x y, C x y = C y x)
    (hm : ∀ x y z, inner (𝕜 := ℝ) z (C x y) + inner (𝕜 := ℝ) y (C x z) =
      2 * inner (𝕜 := ℝ) g x * inner (𝕜 := ℝ) y z)
    (hC : ∀ y z, inner (𝕜 := ℝ) z ((B-B₀) y) = inner (𝕜 := ℝ) y (C e z)) :
    upperDerivative T dT B - upperDerivative T dT B₀ = upperSlotSum T (conformalDual g e) := by
  have hd : B-B₀ = conformalDual g e := by
    ext y
    apply ext_inner_left ℝ
    intro z
    rw [hC, conformal_connection_direction C g hs hm, conformal_dual_apply]
    simp only [inner_sub_right, inner_add_right, real_inner_smul_right, real_inner_comm]
    ring
  rw [upper_derivative_difference, hd]

private theorem pair_swap {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (U T : RestSpaceForm V n) : tensorPairing b U T = tensorPairing b T U := by
  simp only [tensor_pairing_eq_inner]
  exact real_inner_comm _ _

private theorem pair_scale {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (U T : RestSpaceForm V n) (c : ℝ) :
    tensorPairing b (c • U) T = c * tensorPairing b U T := by
  simp only [tensorPairing, tensorCoordinates, WithLp.equiv_symm_pi_apply,
    ContinuousMultilinearMap.smul_apply, smul_eq_mul, Finset.mul_sum, mul_assoc]

private theorem pair_add {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (U T S : RestSpaceForm V n) :
    tensorPairing b (U+T) S = tensorPairing b U S + tensorPairing b T S := by
  simp only [tensorPairing, tensorCoordinates, WithLp.equiv_symm_pi_apply,
    ContinuousMultilinearMap.add_apply, add_mul, Finset.sum_add_distrib]

private theorem pair_sub {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (U T S : RestSpaceForm V n) :
    tensorPairing b (U-T) S = tensorPairing b U S - tensorPairing b T S := by
  simp only [tensorPairing, tensorCoordinates, WithLp.equiv_symm_pi_apply,
    ContinuousMultilinearMap.sub_apply, sub_mul, Finset.sum_sub_distrib]

private theorem metric_diagonal {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (U : RestSpaceForm V n) (v x : V) :
    diagonal ((tensorMetricInsert b U).curryLeft v) x = inner (𝕜 := ℝ) v x * diagonal U x := by
  have eqn : (fun _ : Fin (n+1) => x) = Fin.cons x (fun _ => x) := by
    funext i
    exact Fin.cases rfl (fun _ => rfl) i
  exact (congrArg ((tensorMetricInsert b U).curryLeft v) eqn).trans
    (tensor_metric_insert_apply b U v x (fun _ => x))

private theorem metric_pair {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (U : RestSpaceForm V n) (O : RestSpaceForm V (n+1)) (hO : tensorPSTFIn b O = O) (v : V) :
    tensorPairing b ((tensorMetricInsert b U).curryLeft v) O =
      tensorPairing b U (O.curryLeft v) := by
  rw [← tensor_pstf_contraction b b _ O hO, pair_swap, projected_metric_slot_pairing b U O hO]

/-- Each of the n+1 upper slots gives the same contraction against a symmetric
test. Symmetrise only for the pairing, keeping the two metric insertions. -/
theorem conformal_slot_pairing {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (g e : V) (T O : RestSpaceForm V (n+1)) (hT : SlotSymmetric T)
    (hO : tensorPSTFIn b O = O) :
    tensorPairing b (upperSlotSum T (conformalDual g e)) O =
      ((n:ℝ)+1) * (tensorPairing b (T.curryLeft g) (O.curryLeft e) +
        inner (𝕜 := ℝ) g e * tensorPairing b T O -
        tensorPairing b (T.curryLeft e) (O.curryLeft g)) := by
  let U := (tensorMetricInsert b (T.curryLeft g)).curryLeft e +
    inner (𝕜 := ℝ) g e • T - (tensorMetricInsert b (T.curryLeft e)).curryLeft g
  have hdiag (x : V) : diagonal U x = diagonal (T.curryLeft (conformalDual g e x)) x := by
    have hu : diagonal (T.curryLeft x) x = diagonal T x := by
      change T (Fin.cons x (fun _ => x)) = T (fun _ => x)
      congr 1
      funext i
      exact Fin.cases rfl (fun _ => rfl) i
    change diagonal ((tensorMetricInsert b (T.curryLeft g)).curryLeft e) x +
        inner (𝕜 := ℝ) g e * diagonal T x -
        diagonal ((tensorMetricInsert b (T.curryLeft e)).curryLeft g) x = _
    rw [metric_diagonal, metric_diagonal, conformal_dual_apply, map_sub, map_add,
      map_smul, map_smul, map_smul]
    simp only [diagonal, ContinuousMultilinearMap.sub_apply, ContinuousMultilinearMap.add_apply,
      ContinuousMultilinearMap.smul_apply, smul_eq_mul] at hu ⊢
    rw [hu]
  have hsym : tensorSymmetrize (upperSlotSum T (conformalDual g e)) =
      tensorSymmetrize (((n:ℝ)+1) • U) := by
    apply (tensor_symmetrize_eq_iff_diagonal _ _).2
    intro x
    rw [diagonal_tensor_smul, hdiag, ← show fderiv ℝ (diagonal T) x (conformalDual g e x) =
        ((n:ℝ)+1) * diagonal (T.curryLeft (conformalDual g e x)) x by
          simpa only [nsmul_eq_mul, Nat.cast_add, Nat.cast_one] using
            symmetric_diagonal_curry T hT x (conformalDual g e x)]
    rw [diagonal_fderiv, diagonal_deriv_apply]
    exact upper_slot_sum_apply T (conformalDual g e) (fun _ => x)
  have hs : SlotSymmetric O := by simpa only [hO] using tensor_pstf_in_symmetric b O
  rw [← tensor_symmetrize_pairing b _ O hs, hsym, tensor_symmetrize_pairing b _ O hs,
    pair_scale]
  dsimp only [U]
  rw [pair_sub, pair_add, pair_scale, metric_pair b _ O hO, metric_pair b _ O hO]


private theorem curry_diag {m : ℕ} (T : RestSpaceForm V (m+1)) (e : V) :
    diagonal (T.curryLeft e) e = diagonal T e := by
  change T (Fin.cons e (fun _ => e)) = T (fun _ => e)
  congr 1
  funext i
  exact Fin.cases rfl (fun _ => rfl) i

/-- (60) at rank m+2. The contraction along e supplies the first coefficient.
Raising the other angular factor cancels the unprojected product and leaves
the metric insertion with the second coefficient. -/
theorem conformal_two_terms (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ) (g e : V)
    (T : RestSpaceForm V (m+2)) (hT : tensorPSTFIn b T = T)
    (he : inner (𝕜 := ℝ) e e = 1) :
    let l : ℝ := (m:ℝ)+2
    tensorPairing b (upperSlotSum T (conformalDual g e)) (angularPSTF b (m+2) e) =
      l^2/(2*l-1) * tensorPairing b (angularPSTF b (m+1) e) (T.curryLeft g) +
      l*(l-1)/(2*l-1) * tensorPairing b (angularPSTF b m e) ((T.curryLeft e).curryLeft g) := by
  have hs : SlotSymmetric T := by simpa only [hT] using tensor_pstf_in_symmetric b T
  have hE := pstf_curry_left_fixed b T hT e
  have hsplit := congrArg (fun U : RestSpaceForm V (m+1) => tensorPairing b U (T.curryLeft e))
    (angular_raising_slot b m e g he)
  dsimp only at hsplit
  rw [pair_scale, pair_add, pair_scale, angular_metric_term_slot,
    pair_swap b (tensorPSTFIn b _) (T.curryLeft e), projected_metric_slot_pairing b _ _ hE,
    pair_swap b ((angularPSTF b (m+2) e).curryLeft g) (T.curryLeft e),
    angular_pstf_pairing b _ hE, curry_diag, real_inner_comm g e] at hsplit
  dsimp only
  have hO : tensorPSTFIn b (angularPSTF b (m+2) e) = angularPSTF b (m+2) e :=
    tensor_pstf_in_idempotent b _
  rw [conformal_slot_pairing b g e T _ hs hO,
    angular_single_contraction b (m+1) e he, pair_swap b (T.curryLeft g) _, pair_scale,
    pair_swap b T _, angular_pstf_pairing b T hT, hsplit]
  simp only [Nat.cast_add, Nat.cast_one]
  rw [show 2*((m:ℝ)+1)+1 = 2*(m:ℝ)+3 by ring,
      show 2*((m:ℝ)+2)-1 = 2*(m:ℝ)+3 by ring]
  ring

/-- The two lower-rank pairings agree by the radial derivative of the
degree m+1 polynomial obtained after the gradient contraction. -/
theorem conformal_degree_lower (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ) (g e : V)
    (T : RestSpaceForm V (m+2)) (hT : tensorPSTFIn b T = T) :
    tensorPairing b (angularPSTF b m e) ((T.curryLeft e).curryLeft g) =
      tensorPairing b (angularPSTF b (m+1) e) (T.curryLeft g) := by
  have hs : SlotSymmetric T := by simpa only [hT] using tensor_pstf_in_symmetric b T
  have hG := pstf_curry_left_fixed b T hT g
  have swap : (T.curryLeft e).curryLeft g = (T.curryLeft g).curryLeft e := by
    ext z
    exact symmetric_tensor_swap_front T hs e g z
  rw [swap, angular_pstf_pairing b _ (pstf_curry_left_fixed b _ hG e), angular_pstf_pairing b _ hG]
  have h := symmetric_diagonal_curry (T.curryLeft g) (symmetric_curry_left T hs g) e e
  rw [diagonal_fderiv, diagonal_deriv_radial] at h
  simp only [nsmul_eq_mul, Nat.cast_add, Nat.cast_one] at h
  exact mul_left_cancel₀ (by positivity : (m:ℝ)+1 ≠ 0) h.symm

/-- The dipole uses the scalar angular basis and no second lower slot. -/
theorem conformal_dipole (b : OrthonormalBasis (Fin 3) ℝ V) (g e : V)
    (T : RestSpaceForm V 1) (hT : tensorPSTFIn b T = T)
    (he : inner (𝕜 := ℝ) e e = 1) :
    tensorPairing b (upperSlotSum T (conformalDual g e)) (angularPSTF b 1 e) =
      fderiv ℝ (diagonal T) e g := by
  have hs : SlotSymmetric T := by simpa only [hT] using tensor_pstf_in_symmetric b T
  have hO : tensorPSTFIn b (angularPSTF b 1 e) = angularPSTF b 1 e :=
    tensor_pstf_in_idempotent b _
  rw [conformal_slot_pairing (n := 0) b g e T _ hs hO,
    ← angular_raising_zero b e e, ← angular_raising_zero b e g, he, one_smul,
    pair_swap b (T.curryLeft g) _, pair_swap b (T.curryLeft e) _, pair_scale, pair_swap b T _,
    angular_pstf_pairing b T hT, angular_pstf_pairing b _ (pstf_curry_left_fixed b T hT e),
    angular_pstf_pairing b _ (pstf_curry_left_fixed b T hT g), curry_diag, real_inner_comm g e,
    symmetric_diagonal_curry (n := 0) T hs]
  simp

/-- (61) for a single PSTF multipole of arbitrary rank. The scalar slot sum is empty. -/
theorem conformal_ambient_derivative {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (g e : V) (T : RestSpaceForm V n) (hT : tensorPSTFIn b T = T)
    (he : inner (𝕜 := ℝ) e e = 1) :
    tensorPairing b (upperSlotSum T (conformalDual g e)) (angularPSTF b n e) =
      fderiv ℝ (diagonal T) e g := by
  cases n with
  | zero =>
    rw [scalar_angular_deflection]
    simp [upperSlotSum, tensorPairing, tensorCoordinates]
  | succ n =>
    cases n with
    | zero => exact conformal_dipole b g e T hT he
    | succ m =>
      have hs : SlotSymmetric T := by simpa only [hT] using tensor_pstf_in_symmetric b T
      have h := conformal_two_terms b m g e T hT he
      dsimp only at h
      rw [h, conformal_degree_lower b m g e T hT, angular_pstf_pairing b _ (pstf_curry_left_fixed b T hT g),
        symmetric_diagonal_curry T hs]
      simp only [nsmul_eq_mul, Nat.cast_add, Nat.cast_one]
      have hd : 2*((m:ℝ)+2)-1 ≠ 0 := by
        have : 0 ≤ (m:ℝ) := by positivity
        linarith
      field_simp [hd]
      ring

/-- The original connection difference acts by the ambient derivative.
Its longitudinal term remains present before the scaling calculation in (70). -/
theorem conformal_streaming_split {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (T dT : RestSpaceForm V n) (B B₀ : V →L[ℝ] V) (C : V → V → V) (g e : V)
    (hs : ∀ x y, C x y = C y x)
    (hm : ∀ x y z, inner (𝕜 := ℝ) z (C x y) + inner (𝕜 := ℝ) y (C x z) =
      2 * inner (𝕜 := ℝ) g x * inner (𝕜 := ℝ) y z)
    (hC : ∀ y z, inner (𝕜 := ℝ) z ((B-B₀) y) = inner (𝕜 := ℝ) y (C e z))
    (hT : tensorPSTFIn b T = T) (he : inner (𝕜 := ℝ) e e = 1) :
    tensorPairing b (upperDerivative T dT B - upperDerivative T dT B₀) (angularPSTF b n e) =
      fderiv ℝ (diagonal T) e g ∧
    tensorPairing b (upperDerivative T dT B - upperDerivative T dT B₀) (angularPSTF b n e) =
      fderiv ℝ (diagonal T) e (screen e g) + inner (𝕜 := ℝ) e g * (n • diagonal T e) := by
  rw [conformal_upper_difference T dT B B₀ C g e hs hm hC, conformal_ambient_derivative b g e T hT he]
  exact ⟨rfl, by rw [diagonal_fderiv_screen]; ring⟩

end CMBLean
