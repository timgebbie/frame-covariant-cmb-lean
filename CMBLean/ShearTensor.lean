import CMBLean.ShearReduction

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The two covariant slots as a continuous bilinear form. -/
def rankTwoBilinear (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ) :
    V →L[ℝ] V →L[ℝ] ℝ :=
  (continuousMultilinearCurryFin1 ℝ V ℝ).toContinuousLinearEquiv.toContinuousLinearMap.comp σ.curryLeft

theorem rank_two_bilinear_apply
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ) (x y : V) :
    rankTwoBilinear σ x y = σ (Fin.cons x (fun _ : Fin 1 => y)) := by
  change continuousMultilinearCurryFin1 ℝ V ℝ (σ.curryLeft x) y = _
  rw [continuousMultilinearCurryFin1_apply]
  change σ (Fin.cons x (Fin.snoc 0 y)) = _
  congr 1
  funext i
  refine Fin.cases rfl (fun j => ?_) i
  fin_cases j
  rfl

/-- Raise the first covariant index using the rest-space metric. -/
def shearEndomorphism {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ) : V →L[ℝ] V :=
  ∑ i, (rankTwoBilinear σ (b i)).smulRight (b i)

theorem shear_endomorphism_inner {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ) (x y : V) :
    inner (𝕜 := ℝ) y (shearEndomorphism b σ x) = rankTwoBilinear σ y x := by
  have h := congrArg (fun v => rankTwoBilinear σ v x) (b.sum_repr' y)
  simp only [map_sum, map_smul, ContinuousLinearMap.sum_apply,
    ContinuousLinearMap.smul_apply, smul_eq_mul] at h
  rw [← h]
  simp only [shearEndomorphism, ContinuousLinearMap.sum_apply,
    ContinuousLinearMap.smulRight_apply, inner_sum, inner_smul_right]
  apply Finset.sum_congr rfl
  intro i _
  rw [real_inner_comm y (b i)]
  ring

theorem shear_endomorphism_basis_independent {d k : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin k) ℝ V)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ) :
    shearEndomorphism b σ = shearEndomorphism c σ := by
  ext x
  apply ext_inner_left ℝ
  intro y
  rw [shear_endomorphism_inner, shear_endomorphism_inner]

theorem shear_endomorphism_diagonal {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ) (e : V) :
    inner (𝕜 := ℝ) e (shearEndomorphism b σ e) = diagonal σ e := by
  rw [shear_endomorphism_inner, rank_two_bilinear_apply]
  unfold diagonal
  congr 1
  funext i
  exact Fin.cases rfl (fun j => rfl) i

/-- Apply the checked transverse reduction to the metric-raised rank-two tensor. -/
theorem shear_tensor_transverse (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (m+2) => V) ℝ)
    (hT : tensorPSTFIn b T = T) (e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    tensorPairing b (angularPSTF b (m+1) e) (T.curryLeft (shearEndomorphism b σ e)) =
      tensorPairing b (angularPSTF b (m+2) e) (shearMixed b (shearEndomorphism b σ) T) +
        (((m : ℝ) + 1) / (2 * (m : ℝ) + 3)) *
          tensorPairing b (angularPSTF b m e) (shearDouble b (shearEndomorphism b σ) T) :=
  shear_transverse_reduction b m (shearEndomorphism b σ) T hT e he

end CMBLean
