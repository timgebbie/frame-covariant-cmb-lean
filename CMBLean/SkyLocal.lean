import CMBLean.SkyRetained
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-! Along a fixed lens direction u = cos θ, t is the radial displacement.
On [0,d] with d < ℓ the argument of the temperature spectrum is positive. -/
noncomputable section
open Set
namespace CMBLean

def skyDistance (l u t : ℝ) : ℝ := Real.sqrt (l^2 - 2*l*u*t + t^2)

def skyAlong (C : ℝ → ℝ) (l u t : ℝ) : ℝ := C (skyDistance l u t)

def skyTaylorValue (l u c0 c1 c2 t : ℝ) : ℝ :=
  c0 - u*c1*t + ((1-u^2)*c1/(2*l) + u^2*c2/2)*t^2

/-- Uniform in the direction. The derivative bound is on the radial
composition with the exact distance, including its geometric derivatives. -/
structure SkyLocalBound (C : ℝ → ℝ) (l d M : ℝ) : Prop where
  radius : 0 < d
  small : d < l
  nonneg : 0 ≤ M
  first : ∀ z, 0 < z → DifferentiableAt ℝ C z
  second : DifferentiableAt ℝ (deriv C) l
  smooth : ∀ u : ℝ, |u| ≤ 1 → ContDiffOn ℝ 3 (skyAlong C l u) (Icc 0 d)
  third : ∀ u : ℝ, |u| ≤ 1 → ∀ t ∈ Icc 0 d,
    ‖iteratedDerivWithin 3 (skyAlong C l u) (Icc 0 d) t‖ ≤ M

private theorem dist_zero {l : ℝ} (hl : 0 < l) (u : ℝ) :
    skyDistance l u 0 = l := by simp [skyDistance, Real.sqrt_sq hl.le]

private theorem distance_deriv {l u t : ℝ} (hl : 0 < l) (hu : |u| ≤ 1)
    (ht : 0 ≤ t) (htl : t < l) :
    0 < skyDistance l u t ∧
    HasDerivAt (skyDistance l u) ((t-l*u) / skyDistance l u t) t := by
  have h : 0 < l^2 - 2*l*u*t + t^2 := by
    have hp := mul_nonneg (mul_nonneg hl.le ht) (sub_nonneg.mpr (le_of_abs_le hu))
    nlinarith [sq_pos_of_pos (sub_pos.mpr htl)]
  have he : HasDerivAt (fun x : ℝ => l^2 - 2*l*u*x + x^2) (2*(t-l*u)) t := by
    convert (((hasDerivAt_id' t).const_mul (2*l*u)).const_sub (l^2)).add
      ((hasDerivAt_id' t).pow 2) using 1
    <;> norm_num <;> ring
  refine ⟨Real.sqrt_pos.2 h, ?_⟩
  unfold skyDistance
  convert he.sqrt h.ne' using 1
  <;> ring

variable {C : ℝ → ℝ} {l d M u : ℝ}

/-- At the centre the direction enters with a minus sign. The second
derivative includes the displacement curvature in (C3). -/
theorem sky_along_derivatives (h : SkyLocalBound C l d M) (hu : |u| ≤ 1) :
    iteratedDerivWithin 1 (skyAlong C l u) (Icc 0 d) 0 = -u * deriv C l ∧
    iteratedDerivWithin 2 (skyAlong C l u) (Icc 0 d) 0 =
      (1-u^2) * deriv C l / l + u^2 * deriv (deriv C) l := by
  have hl := h.radius.trans h.small
  have hz : (0 : ℝ) ∈ Icc 0 d := ⟨le_rfl, h.radius.le⟩
  have hd : HasDerivAt (skyDistance l u) (-u) 0 := by
    have a := (distance_deriv hl hu le_rfl hl).2
    rw [dist_zero hl, show (0-l*u)/l = -u by field_simp [hl.ne'] <;> ring] at a
    exact a
  let v (t : ℝ) := (t-l*u) / skyDistance l u t
  let g (t : ℝ) := deriv C (skyDistance l u t) * v t
  have he : EqOn (iteratedDerivWithin 1 (skyAlong C l u) (Icc 0 d)) g (Icc 0 d) := by
    intro t ht
    obtain ⟨hp, ha⟩ := distance_deriv hl hu ht.1 (ht.2.trans_lt h.small)
    rw [iteratedDerivWithin_one]
    exact (((h.first _ hp).hasDerivAt.comp t ha).hasDerivWithinAt).derivWithin
      (uniqueDiffOn_Icc h.radius t ht)
  constructor
  · rw [he hz]
    unfold g v
    rw [dist_zero hl]
    field_simp [hl.ne'] <;> ring
  · have hv := ((hasDerivAt_id' (0 : ℝ)).sub_const (l*u)).div hd
      (by rw [dist_zero hl]; exact hl.ne')
    have hb : DifferentiableAt ℝ (deriv C) (skyDistance l u 0) := by
      rw [dist_zero hl]
      exact h.second
    have hg := (hb.hasDerivAt.comp 0 hd).mul hv
    rw [iteratedDerivWithin_succ (n := 1), derivWithin_congr he (he hz)]
    have hgw := hg.hasDerivWithinAt.derivWithin (uniqueDiffOn_Icc h.radius 0 hz)
    unfold g v
    simp only [Function.comp_def, id_eq] at hgw
    rw [hgw, dist_zero hl]
    field_simp [hl.ne'] <;> ring

/-- Taylor's theorem on [0,d] with the uniform third derivative bound.
The factor 1/2 uses Mathlib's norm bound for order two. -/
theorem sky_along_error (h : SkyLocalBound C l d M) (hu : |u| ≤ 1)
    {L : ℝ} (hL : L ∈ Icc 0 d) :
    |skyAlong C l u L -
      skyTaylorValue l u (C l) (deriv C l) (deriv (deriv C) l) L| ≤ M * L^3 / 2 := by
  have hl := h.radius.trans h.small
  obtain ⟨ha, hb⟩ := sky_along_derivatives h hu
  have he : taylorWithinEval (skyAlong C l u) 2 (Icc 0 d) 0 L =
      skyTaylorValue l u (C l) (deriv C l) (deriv (deriv C) l) L := by
    rw [taylorWithinEval_succ _ 1, taylorWithinEval_succ _ 0, taylor_within_zero_eval, ha, hb]
    have hz : skyAlong C l u 0 = C l := by rw [skyAlong, dist_zero hl]
    rw [hz]
    unfold skyTaylorValue
    norm_num [smul_eq_mul]
    <;> field_simp [hl.ne'] <;> ring
  have ht := taylor_mean_remainder_bound (n := 2) h.radius.le (h.smooth u hu) hL (h.third u hu)
  rw [he] at ht
  norm_num [Real.norm_eq_abs, Nat.factorial] at ht
  exact ht

end CMBLean
