import CMBLean.ShearTensor

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Apply a spatial endomorphism to the first covariant argument. -/
def shearSlot {n : ℕ} (S : V →L[ℝ] V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ) :
    ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ :=
  (T.curryLeft.comp S).uncurryLeft

/-- The mixed operator coefficient is the independently constructed PSTF
projection of the symmetrized first-slot action. This includes rank one. -/
theorem shear_mixed_eq_pstf {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (S : V →L[ℝ] V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ) :
    shearMixed b S T = tensorPSTFIn b (tensorSymmetrize (shearSlot S T)) := by
  let A : Fin d → ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ := fun i =>
    ((innerSL ℝ (b i)).smulRight (T.curryLeft (S (b i)))).uncurryLeft
  have h : (∑ i, A i) = shearSlot S T := by
    ext x
    simp only [ContinuousMultilinearMap.sum_apply]
    change (∑ i, inner (𝕜 := ℝ) (b i) (x 0) *
      T.curryLeft (S (b i)) (Fin.tail x)) = T.curryLeft (S (x 0)) (Fin.tail x)
    have h := congrArg (fun v => T.curryLeft (S v) (Fin.tail x)) (b.sum_repr' (x 0))
    simpa only [map_sum, map_smul, ContinuousMultilinearMap.sum_apply,
      ContinuousMultilinearMap.smul_apply, smul_eq_mul] using h
  change (∑ i, tensorPSTFIn b (tensorSymmetrize (A i))) = _
  rw [← map_sum, ← tensor_symmetrize_sum, h]

/-- The operator double contraction is independent of its contraction basis;
neither symmetry nor trace-freeness is needed. -/
theorem shear_double_basis_independent {n d k : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin k) ℝ V)
    (S : V →L[ℝ] V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+2) => V) ℝ) :
    shearDouble b S T = shearDouble c S T := by
  let B : V →L[ℝ] V →L[ℝ] ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ :=
    (continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin (n+1) => V) ℝ
      ).toLinearIsometry.toContinuousLinearMap.comp (T.curryLeft.comp S)
  exact orthonormal_bilinear_contraction B b c

/-- Explicit mixed contraction: contract the first slot of T with the raised
first slot of σ, then symmetrize and project all remaining free slots. -/
theorem shear_tensor_mixed_contraction {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ) :
    shearMixed b (shearEndomorphism b σ) T =
      tensorPSTFIn b (tensorSymmetrize
        (∑ i, ((rankTwoBilinear σ (b i)).smulRight (T.curryLeft (b i))).uncurryLeft)) := by
  rw [shear_mixed_eq_pstf]
  congr 2
  ext x
  simp only [ContinuousMultilinearMap.sum_apply]
  change T.curryLeft (shearEndomorphism b σ (x 0)) (Fin.tail x) =
    ∑ i, rankTwoBilinear σ (b i) (x 0) * T.curryLeft (b i) (Fin.tail x)
  simp only [shearEndomorphism, ContinuousLinearMap.sum_apply,
    ContinuousLinearMap.smulRight_apply, map_sum, map_smul,
    ContinuousMultilinearMap.sum_apply, ContinuousMultilinearMap.smul_apply, smul_eq_mul]

/-- Explicit double contraction, including the rank-two to scalar boundary.
The two sums are the two metric-raised covariant indices of σ. -/
theorem shear_tensor_double_contraction {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+2) => V) ℝ) (x : Fin n → V) :
    shearDouble b (shearEndomorphism b σ) T x =
      ∑ i, ∑ j, rankTwoBilinear σ (b j) (b i) *
        T (Fin.cons (b j) (Fin.cons (b i) x)) := by
  simp only [shearDouble, ContinuousMultilinearMap.sum_apply]
  apply Finset.sum_congr rfl
  intro i _
  simp only [shearEndomorphism, ContinuousLinearMap.sum_apply,
    ContinuousLinearMap.smulRight_apply, map_sum, map_smul,
    ContinuousMultilinearMap.sum_apply, ContinuousMultilinearMap.smul_apply,
    ContinuousMultilinearMap.curryLeft_apply, smul_eq_mul]

theorem shear_tensor_mixed_basis_independent {n d k : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin k) ℝ V)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ) :
    shearMixed b (shearEndomorphism b σ) T = shearMixed c (shearEndomorphism c σ) T := by
  rw [shear_mixed_eq_pstf, shear_mixed_eq_pstf,
    shear_endomorphism_basis_independent b c, tensor_pstf_in_basis_independent b c]

theorem shear_tensor_double_basis_independent {n d k : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin k) ℝ V)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+2) => V) ℝ) :
    shearDouble b (shearEndomorphism b σ) T = shearDouble c (shearEndomorphism c σ) T := by
  rw [shear_endomorphism_basis_independent b c, shear_double_basis_independent b c]

end CMBLean
