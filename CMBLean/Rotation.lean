import CMBLean.ShearLongitudinal
import Mathlib.Analysis.InnerProductSpace.Orientation

noncomputable section
namespace CMBLean

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
variable [Fact (Module.finrank ℝ V = 3)]

/-- The spatial two-form ε(ω,·,·) in equation (1). -/
def rotationTwoForm (o : Orientation ℝ V (Fin 3)) (ω : V) : RestSpaceForm V 2 :=
  (o.volumeForm.curryLeft ω).toMultilinearMap.mkContinuous ‖ω‖ (by
    intro v
    change |o.volumeForm (Matrix.vecCons ω v)| ≤ _
    have h := o.abs_volumeForm_apply_le (Matrix.vecCons ω v)
    simpa only [Fin.prod_univ_succ, Matrix.cons_val_zero, Matrix.cons_val_succ] using h)

theorem rotation_two_form_apply (o : Orientation ℝ V (Fin 3)) (ω y x : V) :
    rankTwoBilinear (rotationTwoForm o ω) y x = o.volumeForm ![ω,y,x] := by
  rw [rank_two_bilinear_apply]
  change o.volumeForm (Matrix.vecCons ω (Fin.cons y (fun _ : Fin 1 => x))) = _
  apply congrArg o.volumeForm
  funext i
  fin_cases i <;> rfl

private theorem volume_swap_last (o : Orientation ℝ V (Fin 3)) (a b c : V) :
    o.volumeForm ![a,c,b] = -o.volumeForm ![a,b,c] := by
  have h := o.volumeForm.map_swap ![a,b,c] (show (1 : Fin 3) ≠ 2 by decide)
  have he : (![a,b,c] ∘ Equiv.swap (1 : Fin 3) 2) = ![a,c,b] := by
    funext i
    fin_cases i <;> rfl
  rwa [he] at h

private theorem volume_cyclic (o : Orientation ℝ V (Fin 3)) (a b c : V) :
    o.volumeForm ![a,b,c] = o.volumeForm ![b,c,a] := by
  have h := o.volumeForm.map_swap ![a,b,c] (show (0 : Fin 3) ≠ 1 by decide)
  have he : (![a,b,c] ∘ Equiv.swap (0 : Fin 3) 1) = ![b,a,c] := by
    funext i
    fin_cases i <;> rfl
  rw [he] at h
  rw [volume_swap_last o b a c, h, neg_neg]

/-- The raised action on x has inner product ε(y,x,ω) against y. -/
theorem rotation_action_inner (o : Orientation ℝ V (Fin 3))
    (b : OrthonormalBasis (Fin 3) ℝ V) (ω y x : V) :
    inner (𝕜 := ℝ) y (shearEndomorphism b (rotationTwoForm o ω) x) =
      o.volumeForm ![y,x,ω] := by
  rw [shear_endomorphism_inner, rotation_two_form_apply, volume_cyclic o ω y x]

theorem rotation_action_tangent (o : Orientation ℝ V (Fin 3))
    (b : OrthonormalBasis (Fin 3) ℝ V) (ω e : V) :
    inner (𝕜 := ℝ) e (shearEndomorphism b (rotationTwoForm o ω) e) = 0 := by
  rw [rotation_action_inner]
  exact o.volumeForm.map_eq_zero_of_eq (i := 0) (j := 1) ![e,e,ω] rfl (by decide)

theorem rotation_action_isometry {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℝ W]
    [Fact (Module.finrank ℝ W = 3)] (φ : V ≃ₗᵢ[ℝ] W) (o : Orientation ℝ V (Fin 3))
    (b : OrthonormalBasis (Fin 3) ℝ V) (c : OrthonormalBasis (Fin 3) ℝ W) (ω e : V) :
    φ (shearEndomorphism b (rotationTwoForm o ω) e) =
      shearEndomorphism c (rotationTwoForm (Orientation.map (Fin 3) φ.toLinearEquiv o) (φ ω)) (φ e) := by
  apply ext_inner_left ℝ
  intro z
  obtain ⟨y,rfl⟩ := φ.surjective z
  rw [φ.inner_map_map, rotation_action_inner, rotation_action_inner, o.volumeForm_map]
  apply congrArg o.volumeForm
  funext i
  fin_cases i <;> simp

/-- The sign test ε⁰₁₂ = +1 in a positively oriented orthonormal frame. -/
theorem rotation_orientation_sign (o : Orientation ℝ V (Fin 3))
    (b : OrthonormalBasis (Fin 3) ℝ V) (hb : b.toBasis.orientation = o) :
    inner (𝕜 := ℝ) (b 0) (shearEndomorphism b (rotationTwoForm o (b 2)) (b 1)) = 1 := by
  rw [rotation_action_inner, o.volumeForm_robust b hb]
  have h : ![b 0,b 1,b 2] = (b : Fin 3 → V) := by funext i; fin_cases i <;> rfl
  rw [h]
  exact b.toBasis.det_self

theorem rotation_double_contraction_zero {m : ℕ} (o : Orientation ℝ V (Fin 3))
    (b : OrthonormalBasis (Fin 3) ℝ V) (ω : V) (T : RestSpaceForm V (m+2))
    (hs : SlotSymmetric T) :
    shearDouble b (shearEndomorphism b (rotationTwoForm o ω)) T = 0 := by
  ext x
  change shearDouble b (shearEndomorphism b (rotationTwoForm o ω)) T x = 0
  rw [shear_tensor_double_contraction]
  simp only [rotation_two_form_apply]
  let f (i j : Fin 3) := o.volumeForm ![ω,b j,b i] * T (Fin.cons (b j) (Fin.cons (b i) x))
  change (∑ i, ∑ j, f i j) = 0
  have hf (i j : Fin 3) : f j i = -f i j := by
    dsimp only [f]
    rw [volume_swap_last o ω (b j) (b i), symmetric_tensor_swap_front T hs (b i) (b j) x, neg_mul]
  have hz : (∑ i, ∑ j, f i j) = -(∑ i, ∑ j, f i j) := by
    calc
      _ = ∑ j, ∑ i, f i j := Finset.sum_comm
      _ = ∑ j, ∑ i, -f j i := by
        apply Finset.sum_congr rfl
        intro j _
        apply Finset.sum_congr rfl
        intro i _
        exact hf j i
      _ = _ := by simp only [Finset.sum_neg_distrib]
  linarith

/-- Contract ωᵈε_db{}ᵃ against one slot, then project the free indices. -/
def rotationCoefficient {n : ℕ} (o : Orientation ℝ V (Fin 3))
    (b : OrthonormalBasis (Fin 3) ℝ V) (ω : V) (T : RestSpaceForm V (n+1)) :=
  tensorPSTFIn b (tensorSymmetrize
    (∑ i, ((rankTwoBilinear (rotationTwoForm o ω) (b i)).smulRight (T.curryLeft (b i))).uncurryLeft))

private theorem rotation_mixed {n : ℕ} (o : Orientation ℝ V (Fin 3))
    (b : OrthonormalBasis (Fin 3) ℝ V) (ω : V) (T : RestSpaceForm V (n+1)) :
    shearMixed b (shearEndomorphism b (rotationTwoForm o ω)) T = rotationCoefficient o b ω T :=
  shear_tensor_mixed_contraction b (rotationTwoForm o ω) T

theorem rotation_coefficient_basis_independent {n : ℕ} (o : Orientation ℝ V (Fin 3))
    (b c : OrthonormalBasis (Fin 3) ℝ V) (ω : V) (T : RestSpaceForm V (n+1)) :
    rotationCoefficient o b ω T = rotationCoefficient o c ω T := by
  rw [← rotation_mixed, ← rotation_mixed]
  exact shear_tensor_mixed_basis_independent b c _ T

/-- Equation (30) at rank m+2. The antisymmetric contraction removes the lower mode. -/
theorem rotation_reduction (o : Orientation ℝ V (Fin 3)) (b : OrthonormalBasis (Fin 3) ℝ V)
    (m : ℕ) (ω : V) (T : RestSpaceForm V (m+2)) (hT : tensorPSTFIn b T = T)
    (e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    tensorPairing b (angularPSTF b (m+1) e) (T.curryLeft (shearEndomorphism b (rotationTwoForm o ω) e)) =
      tensorPairing b (angularPSTF b (m+2) e) (rotationCoefficient o b ω T) := by
  have hs : SlotSymmetric T := by simpa only [hT] using tensor_pstf_in_symmetric b T
  rw [shear_tensor_transverse b m _ T hT e he, rotation_double_contraction_zero o b ω T hs, rotation_mixed]
  simp [tensorPairing, tensorCoordinates]

theorem rotation_dipole (o : Orientation ℝ V (Fin 3)) (b : OrthonormalBasis (Fin 3) ℝ V)
    (ω : V) (T : RestSpaceForm V 1) (e : V) :
    tensorPairing b (angularPSTF b 0 e) (T.curryLeft (shearEndomorphism b (rotationTwoForm o ω) e)) =
      tensorPairing b (angularPSTF b 1 e) (rotationCoefficient o b ω T) := by
  rw [shear_transverse_rank_one, rotation_mixed]

omit [Fact (Module.finrank ℝ V = 3)] in
theorem scalar_angular_deflection (T : RestSpaceForm V 0) (e K : V) :
    (fderiv ℝ (diagonal T) e) K = 0 := by
  have h : diagonal T = fun _ => diagonal T (0 : V) := by
    funext x
    exact rank_zero_diagonal T 0 (fun _ => x)
  rw [h]
  simp

end CMBLean
