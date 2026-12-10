import CMBLean.AlignedCDM

noncomputable section
namespace CMBLean

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

/-- The four shifted coefficients of (81), acting on fᵢ = βᵢ τᵢ. -/
def alignedNewtonianPlus (l : ℝ) := (l+1)*(l+2)/(2*l+3)
def alignedNewtonianMinus (l : ℝ) := l*(l-1)/(2*l-1)
def alignedCDMPlus (l : ℝ) := (l+1)*(l+2)*(l+3)/((2*l+3)*(2*l+5))
def alignedCDMMinus (l : ℝ) := l*(l-1)*(l-2)/((2*l-1)*(2*l-3))

/-- Newtonian line of (81), projected against any PSTF test at ℓ=n+2. -/
theorem aligned_newtonian_beta_coefficient (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ)
    (k : V) (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V (n+2))
    (hU : tensorPSTFIn b U = U) (τ : ℕ → ℝ) :
    let l := (n:ℝ)+2
    let f := fun i => angularNormSq b i k * τ i
    let test := fun i => skyModeTest U (accelerationSkyTerm k (angularPSTF b i k) 0 1)
    angularNormSq b (n+2) k * (τ (n+3) * test (n+3) + τ (n+1) * test (n+1)) =
      (alignedNewtonianPlus l * f (n+3) - alignedNewtonianMinus l * f (n+1)) *
        tensorPairing b (angularPSTF b (n+2) k) U := by
  dsimp only
  rw [aligned_newtonian_coefficient b n k hk U hU, ← mul_assoc]
  apply congrArg (fun t : ℝ => t * tensorPairing b (angularPSTF b (n+2) k) U)
  -- Express both sides in the norm at ℓ−1 using the tensor norm recurrence (6).
  rw [angular_norm_sq_succ b (n+2) k hk, angular_norm_sq_succ b (n+1) k hk]
  unfold alignedNewtonianPlus alignedNewtonianMinus
  push_cast
  field_simp (disch := first | positivity | linarith [Nat.cast_nonneg (α := ℝ) n]) <;> ring

/-- CDM line of (81), together with the independent same-rank term (85).
All three amplitudes are entries of an arbitrary multipole sequence. -/
theorem aligned_cdm_beta_coefficient (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ)
    (k : V) (hk : inner (𝕜 := ℝ) k k = 1) (U : RestSpaceForm V (n+4))
    (hU : tensorPSTFIn b U = U) (τ : ℕ → ℝ) :
    let l := (n:ℝ)+4
    let f := fun i => angularNormSq b i k * τ i
    let test := fun i => skyModeTest U (shearSkyTerm b (angularPSTF b 2 k) (angularPSTF b i k) 0 1)
    angularNormSq b (n+4) k *
        (τ (n+6) * test (n+6) + τ (n+2) * test (n+2) + τ (n+4) * test (n+4)) =
      (alignedCDMPlus l * f (n+6) - alignedCDMMinus l * f (n+2) +
        alignedCDMPreserving l * f (n+4)) * tensorPairing b (angularPSTF b (n+4) k) U := by
  dsimp only
  rw [aligned_cdm_coefficient b n k hk U hU, ← mul_assoc]
  apply congrArg (fun t : ℝ => t * tensorPairing b (angularPSTF b (n+4) k) U)
  -- Use (6) twice in each shifted channel. The central amplitude has the target norm.
  let l := (n:ℝ)+4
  have upper : angularNormSq b (n+4) k *
      ((l+1)^2*(l+2)^2*(l+3)/((2*l+1)*(2*l+3)^2*(2*l+5))) =
      alignedCDMPlus l * angularNormSq b (n+6) k := by
    dsimp only [l]
    rw [angular_norm_sq_succ b (n+5) k hk, angular_norm_sq_succ b (n+4) k hk]
    unfold alignedCDMPlus
    push_cast
    field_simp (disch := first | positivity | linarith [Nat.cast_nonneg (α := ℝ) n]) <;> ring
  have lower : angularNormSq b (n+4) k * (l-2) =
      alignedCDMMinus l * angularNormSq b (n+2) k := by
    dsimp only [l]
    rw [angular_norm_sq_succ b (n+3) k hk, angular_norm_sq_succ b (n+2) k hk]
    unfold alignedCDMMinus
    push_cast
    field_simp (disch := first | positivity | linarith [Nat.cast_nonneg (α := ℝ) n]) <;> ring
  dsimp only [l] at upper lower
  linear_combination (τ (n+6)) * upper - (τ (n+2)) * lower

end CMBLean
