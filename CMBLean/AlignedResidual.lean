import CMBLean.AlignedStencil

noncomputable section
namespace CMBLean

open Filter
open scoped Topology

/-- The coefficients of the central amplitude from the two shifted channels of (82). -/
def alignedNewtonianResidual (l : ℝ) := alignedNewtonianPlus l - alignedNewtonianMinus l
def alignedCDMResidual (l : ℝ) := alignedCDMPlus l - alignedCDMMinus l

private theorem residual_denominators (l : ℝ) (hl : 4 ≤ l) :
    2*l-3 ≠ 0 ∧ 2*l-1 ≠ 0 ∧ 2*l+3 ≠ 0 ∧ 2*l+5 ≠ 0 := by
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- Equation (83), from the two coefficients in the Newtonian line of (81). -/
theorem aligned_newtonian_residual (l : ℝ) (hl : 4 ≤ l) :
    alignedNewtonianResidual l = 2*(2*l^2+2*l-1)/((2*l-1)*(2*l+3)) := by
  obtain ⟨_,h1,h3,_⟩ := residual_denominators l hl
  unfold alignedNewtonianResidual alignedNewtonianPlus alignedNewtonianMinus
  field_simp [h1,h3] <;> ring

/-- Equation (84) concerns the shifted CDM channels; (85) is counted separately. -/
theorem aligned_cdm_residual (l : ℝ) (hl : 4 ≤ l) :
    alignedCDMResidual l =
      3*(4*l^4+8*l^3-11*l^2-15*l+6)/((2*l-3)*(2*l-1)*(2*l+3)*(2*l+5)) := by
  obtain ⟨hm,h1,h3,h5⟩ := residual_denominators l hl
  unfold alignedCDMResidual alignedCDMPlus alignedCDMMinus
  field_simp [hm,h1,h3,h5] <;> ring

/-- Finite discrepancy after including the independent CDM rank-preserving term. -/
theorem aligned_residual_difference (l : ℝ) (hl : 4 ≤ l) :
    alignedNewtonianResidual l - alignedCDMResidual l - alignedCDMPreserving l =
      -4*(2*l^2+2*l-3)/((2*l-3)*(2*l-1)*(2*l+3)*(2*l+5)) := by
  obtain ⟨hm,h1,h3,h5⟩ := residual_denominators l hl
  rw [aligned_newtonian_residual l hl, aligned_cdm_residual l hl]
  unfold alignedCDMPreserving
  field_simp [hm,h1,h3,h5] <;> ring

/-- Each proper fraction in the partial fraction expansions vanishes at large rank. -/
private theorem small_fraction (a b : ℝ) :
    Tendsto (fun n : ℕ => a/(2*(n:ℝ)+b)) atTop (𝓝 0) := by
  simpa only [zero_mul, add_zero, zero_div, add_comm b] using
    (RCLike.tendsto_add_mul_div_add_mul_atTop_nhds a b (0:ℝ) (d := 2) (by norm_num))

private theorem constant_limit (c : ℝ) :
    Tendsto (fun _ : ℕ => c) atTop (𝓝 c) := tendsto_const_nhds

/-- The limits printed in (83) and (84) are limits through natural multipole ranks. -/
theorem aligned_residual_limits :
    Tendsto (fun n : ℕ => alignedNewtonianResidual n) atTop (𝓝 1) ∧
    Tendsto (fun n : ℕ => alignedCDMResidual n) atTop (𝓝 (3/4)) := by
  constructor
  · have h := ((constant_limit 1).sub (small_fraction (1/4) 3)).add (small_fraction (1/4) (-1))
    simp only [sub_zero, add_zero] at h
    apply h.congr'
    filter_upwards [eventually_ge_atTop (4:ℕ)] with n hn
    have hl : (4:ℝ) ≤ (n:ℝ) := by exact_mod_cast hn
    obtain ⟨_,h1,h3,_⟩ := residual_denominators n hl
    rw [aligned_newtonian_residual n hl]
    change 1 - (1/4)/(2*(n:ℝ)+3) + (1/4)/(2*(n:ℝ)-1) = _
    field_simp [h1,h3] <;> ring
  · have h := ((((constant_limit (3/4)).sub (small_fraction (3/16) 5)).sub
        (small_fraction (3/16) 3)).add (small_fraction (3/16) (-1))).add (small_fraction (3/16) (-3))
    simp only [sub_zero, add_zero] at h
    apply h.congr'
    filter_upwards [eventually_ge_atTop (4:ℕ)] with n hn
    have hl : (4:ℝ) ≤ (n:ℝ) := by exact_mod_cast hn
    obtain ⟨hm,h1,h3,h5⟩ := residual_denominators n hl
    rw [aligned_cdm_residual n hl]
    change 3/4 - (3/16)/(2*(n:ℝ)+5) - (3/16)/(2*(n:ℝ)+3) +
      (3/16)/(2*(n:ℝ)-1) + (3/16)/(2*(n:ℝ)-3) = _
    field_simp [hm,h1,h3,h5] <;> ring

/-- The signed order-ℓ⁻² residual of the aligned coefficient comparison. -/
theorem aligned_scaled_residual_limit :
    Tendsto (fun n : ℕ => (n:ℝ)^2 *
      (alignedNewtonianResidual n - alignedCDMResidual n - alignedCDMPreserving n))
      atTop (𝓝 (-1/2)) := by
  have h := ((((constant_limit (-1/2)).add (small_fraction (75/64) 5)).add
      (small_fraction (9/32) 3)).sub (small_fraction (1/32) (-1))).sub (small_fraction (27/64) (-3))
  simp only [sub_zero, add_zero] at h
  apply h.congr'
  filter_upwards [eventually_ge_atTop (4:ℕ)] with n hn
  have hl : (4:ℝ) ≤ (n:ℝ) := by exact_mod_cast hn
  obtain ⟨hm,h1,h3,h5⟩ := residual_denominators n hl
  rw [aligned_residual_difference n hl]
  change -1/2 + (75/64)/(2*(n:ℝ)+5) + (9/32)/(2*(n:ℝ)+3) -
    (1/32)/(2*(n:ℝ)-1) - (27/64)/(2*(n:ℝ)-3) = _
  field_simp [hm,h1,h3,h5] <;> ring

end CMBLean
