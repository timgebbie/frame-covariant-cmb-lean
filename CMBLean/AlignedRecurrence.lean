import CMBLean.AngularContractions

noncomputable section
namespace CMBLean

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The aligned scalar in (78), obtained by contracting the two projected direction tensors. -/
def alignedLambda (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (k e : V) : ℝ :=
  tensorPairing b (angularPSTF b n e) (angularPSTF b n k)

private theorem aligned_diagonal (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (k e : V) :
    alignedLambda b n k e = diagonal (angularPSTF b n k) e :=
  angular_pstf_pairing b (angularPSTF b n k) (tensor_pstf_in_idempotent b _) e

/-- The scalar and dipole fix the normalization for arbitrary directions. -/
theorem aligned_lambda_initial (b : OrthonormalBasis (Fin 3) ℝ V) (k e : V) :
    alignedLambda b 0 k e = 1 ∧ alignedLambda b 1 k e = inner (𝕜 := ℝ) k e := by
  constructor <;> rw [aligned_diagonal, angularPSTF, tensor_pstf_in_low_rank b (by decide), product_tensor_diagonal] <;> simp

/-- Equation (78) at each positive rank m=n+1, with both spatial directions unit. -/
theorem aligned_lambda_recurrence (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (k e : V)
    (hk : inner (𝕜 := ℝ) k k = 1) (he : inner (𝕜 := ℝ) e e = 1) :
    let m := (n : ℝ) + 1
    inner (𝕜 := ℝ) k e * alignedLambda b (n+1) k e =
      alignedLambda b (n+2) k e + m^2/(4*m^2-1) * alignedLambda b n k e := by
  let T := angularPSTF b (n+1) k
  let S := angularPSTF b (n+2) e
  have hT : tensorPSTFIn b T = T := tensor_pstf_in_idempotent b _
  have hS : tensorPSTFIn b S = S := tensor_pstf_in_idempotent b _
  have upper : tensorPairing b S (accelerationRaised b k T) = alignedLambda b (n+2) k e := by
    rw [acceleration_raised_pairing b k T S hS, angular_pstf_pairing b _ (pstf_curry_left_fixed b S hS k)]
    have diag : diagonal (S.curryLeft k) k = diagonal S k := by
      change S (Fin.cons k (fun _ => k)) = S (fun _ => k)
      congr 1
      funext i
      exact Fin.cases rfl (fun _ => rfl) i
    rw [diag, ← angular_pstf_pairing b S hS k]
    unfold alignedLambda
    simp only [tensor_pairing_eq_inner]
    exact real_inner_comm _ _
  have lower : tensorPairing b (angularPSTF b n e) (T.curryLeft k) =
      (((n:ℝ)+1)/(2*(n:ℝ)+1)) * alignedLambda b n k e := by
    rw [angular_pstf_pairing b _ (pstf_curry_left_fixed b T hT k)]
    dsimp only [T]
    rw [angular_single_contraction b n k hk, diagonal_tensor_smul, aligned_diagonal]
  have row := acceleration_pstf_reduction b n T hT k e he
  rw [upper, lower] at row
  have hd : 4*((n:ℝ)+1)^2-1 = (2*(n:ℝ)+3)*(2*(n:ℝ)+1) := by ring
  have coeff : ((n:ℝ)+1)/(2*(n:ℝ)+3) * (((n:ℝ)+1)/(2*(n:ℝ)+1)) =
      ((n:ℝ)+1)^2/(4*((n:ℝ)+1)^2-1) := by
    rw [hd, div_mul_div_comm, pow_two]
  rw [← mul_assoc, coeff] at row
  exact row

/-- At m=1 the normalized aligned quadrupole is μ²−1/3. -/
theorem aligned_lambda_quadrupole (b : OrthonormalBasis (Fin 3) ℝ V) (k e : V)
    (hk : inner (𝕜 := ℝ) k k = 1) (he : inner (𝕜 := ℝ) e e = 1) :
    alignedLambda b 2 k e = (inner (𝕜 := ℝ) k e)^2 - 1/3 := by
  have h := aligned_lambda_recurrence b 0 k e hk he
  obtain ⟨h0, h1⟩ := aligned_lambda_initial b k e
  norm_num [h0, h1, pow_two] at h ⊢
  linarith

end CMBLean
