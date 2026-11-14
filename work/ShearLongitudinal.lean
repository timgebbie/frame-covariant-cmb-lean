import CMBLean.ShearContraction

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- First reduction of (28), n=m+2. The double contraction already has its
final coefficient. The first term still depends on the evaluation direction
and must undergo the independent trace removal before it is a sky coefficient. -/
theorem shear_longitudinal_first_split (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (m+2) => V) ℝ)
    (hT : tensorPSTFIn b T = T) (e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    diagonal σ e * tensorPairing b (angularPSTF b (m+2) e) T =
      tensorPairing b (angularPSTF b (m+3) e)
        (accelerationRaised b (shearEndomorphism b σ e) T) +
      (((m : ℝ)+2)/(2*(m : ℝ)+5)) *
        tensorPairing b (angularPSTF b (m+2) e) (shearMixed b (shearEndomorphism b σ) T) +
      ((((m : ℝ)+2)*((m : ℝ)+1))/((2*(m : ℝ)+5)*(2*(m : ℝ)+3))) *
        tensorPairing b (angularPSTF b m e) (shearDouble b (shearEndomorphism b σ) T) := by
  have h := acceleration_pstf_reduction b (m+1) T hT (shearEndomorphism b σ e) e he
  rw [real_inner_comm e (shearEndomorphism b σ e), shear_endomorphism_diagonal,
    shear_tensor_transverse b m σ T hT e he] at h
  rw [h]
  push_cast
  field_simp
  ring

/-- Scalar boundary of (28). Multiplying STF shear by a scalar yields only
the rank-two term. No lower-rank coefficient is defined or needed. -/
theorem shear_longitudinal_scalar (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (hσ : tensorPSTFIn b σ = σ)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin 0 => V) ℝ) (e : V) :
    diagonal σ e * tensorPairing b (angularPSTF b 0 e) T =
      tensorPairing b (angularPSTF b 2 e) (diagonal T (0 : V) • σ) := by
  have hfix : tensorPSTFIn b (diagonal T (0 : V) • σ) = diagonal T (0 : V) • σ := by
    rw [tensor_pstf_in_smul, hσ]
  rw [angular_pstf_pairing b T (tensor_pstf_in_low_rank b (by decide) T),
    angular_pstf_pairing b _ hfix, diagonal_tensor_smul, mul_comm]
  congr 1
  exact rank_zero_diagonal T 0 _
/-- Rank one in (28). A one-form Π corresponds to its raised vector v;
the lower contraction is σ(v,e) and the top term is STF(v⊗σ).
There is no negative-rank term. -/
theorem shear_longitudinal_rank_one (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (hσ : tensorPSTFIn b σ = σ) (v e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    diagonal σ e * inner (𝕜 := ℝ) v e =
      tensorPairing b (angularPSTF b 3 e) (accelerationRaised b v σ) +
      (2 / 5 : ℝ) * rankTwoBilinear σ v e := by
  have h := acceleration_pstf_reduction b 1 σ hσ v e he
  rw [angular_pstf_pairing b σ hσ, angular_pstf_pairing b _ (pstf_curry_left_fixed b σ hσ v)] at h
  rw [mul_comm (diagonal σ e), rank_two_bilinear_apply]
  change _ = _ + _ * diagonal (σ.curryLeft v) e
  convert h using 2
  norm_num
end CMBLean

#print axioms CMBLean.shear_longitudinal_first_split
#print axioms CMBLean.shear_longitudinal_scalar
#print axioms CMBLean.shear_longitudinal_rank_one
