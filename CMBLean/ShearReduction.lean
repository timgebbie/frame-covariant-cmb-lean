import CMBLean.AngularNorm

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The projected rank-preserving coefficient in the transverse reduction.
S is an arbitrary spatial linear map, so symmetric trace-free shear is included. -/
def shearMixed {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) (S : V →L[ℝ] V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ) :=
  ∑ i, accelerationRaised b (b i) (T.curryLeft (S (b i)))

/-- Double contraction of a coefficient with a spatial linear map. -/
def shearDouble {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) (S : V →L[ℝ] V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+2) => V) ℝ) :=
  ∑ i, (T.curryLeft (S (b i))).curryLeft (b i)

private theorem pairing_sum {n d : ℕ} {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis (Fin d) ℝ V)
    (A : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (B : ι → ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorPairing b A (∑ i, B i) = ∑ i, tensorPairing b A (B i) := by
  classical
  simp only [tensorPairing, tensorCoordinates, WithLp.equiv_symm_pi_apply, ContinuousMultilinearMap.sum_apply,
    Finset.mul_sum]
  rw [Finset.sum_comm]

private theorem curry_linear_expansion {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (S : V →L[ℝ] V) (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ)
    (e : V) :
    T.curryLeft (S e) = ∑ i, inner (𝕜 := ℝ) (b i) e • T.curryLeft (S (b i)) := by
  conv_lhs => rw [← b.sum_repr' e]
  simp only [map_sum, map_smul]

private theorem pairing_smul {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) (c : ℝ)
    (A B : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorPairing b A (c • B) = c * tensorPairing b A B := by
  simp only [tensorPairing, tensorCoordinates, WithLp.equiv_symm_pi_apply, ContinuousMultilinearMap.smul_apply, smul_eq_mul]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

/-- Equation (29) for every rank n≥2 and every spatial linear map.
Its specialization to arbitrary symmetric trace-free shear requires no aligned direction. -/
theorem shear_transverse_reduction (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (S : V →L[ℝ] V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (m+2) => V) ℝ)
    (hT : tensorPSTFIn b T = T) (e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    tensorPairing b (angularPSTF b (m+1) e) (T.curryLeft (S e)) =
      tensorPairing b (angularPSTF b (m+2) e) (shearMixed b S T) +
        (((m : ℝ) + 1) / (2 * (m : ℝ) + 3)) *
          tensorPairing b (angularPSTF b m e) (shearDouble b S T) := by
  rw [curry_linear_expansion b S T e, pairing_sum b]
  simp_rw [pairing_smul]
  have h (i : Fin 3) := acceleration_pstf_reduction b m (T.curryLeft (S (b i)))
    (pstf_curry_left_fixed b T hT _) (b i) e he
  simp_rw [h]
  rw [Finset.sum_add_distrib, ← Finset.mul_sum]
  rw [shearMixed, shearDouble, pairing_sum, pairing_sum]

/-- Rank-one boundary of (29), with no lower-rank term. -/
theorem shear_transverse_rank_one (b : OrthonormalBasis (Fin 3) ℝ V)
    (S : V →L[ℝ] V) (T : ContinuousMultilinearMap ℝ (fun _ : Fin 1 => V) ℝ) (e : V) :
    tensorPairing b (angularPSTF b 0 e) (T.curryLeft (S e)) =
      tensorPairing b (angularPSTF b 1 e) (shearMixed b S T) := by
  rw [curry_linear_expansion b S T e, pairing_sum b]
  simp_rw [pairing_smul, acceleration_pstf_scalar]
  rw [shearMixed, pairing_sum]

end CMBLean
