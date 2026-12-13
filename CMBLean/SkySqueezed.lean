import CMBLean.SkyRadialError

/-! A sufficient concentration regime for the radial form of (91).
Normalising by the absolute fifth moment also covers a zero quartic
coefficient. The external multipole ℓ is fixed. -/
noncomputable section
open MeasureTheory Filter Set
open scoped Real Topology
namespace CMBLean

def skyFifth (P : ℝ → ℝ) (d : ℝ) : ℝ := ∫ L in Ioi d, |L^5 * P L|

private theorem outer_scaled (l d B c0 c1 c2 : ℝ) (hd : 0 < d) :
    skyOuterFactor l d B c0 c1 c2 * d^2 =
      (l+d)^2 * B + (l^2 / 2 * |c0| + |skyBracket l c0 c1 c2| * d^2) := by
  unfold skyOuterFactor
  field_simp [hd.ne'] <;> ring

/-- The tail fraction beyond dₙ is little-o of dₙ². Under a common local
derivative bound this suffices for an error little-o of the fifth moment. -/
theorem sky_squeezed_limit {C : ℝ → ℝ} {P : ℕ → ℝ → ℝ} {l M B : ℝ} {d : ℕ → ℝ}
    (h : ∀ n, SkyLocalBound C l (d n) M) (hc : Continuous C)
    (hb : 0 ≤ B) (hB : ∀ x : ℝ, 0 ≤ x → |C x| ≤ B)
    (h3 : ∀ n, IntegrableOn (fun L => L^3 * P n L) (Ioi 0))
    (h5 : ∀ n, IntegrableOn (fun L => L^5 * P n L) (Ioi 0))
    (hf : ∀ n, IntegrableOn (fun L => L * P n L * skyExactMean C l L) (Ioi 0))
    (hj : ∀ n, 0 < skyFifth (P n) 0) (hd : Tendsto d atTop (𝓝 0))
    (ht : Tendsto (fun n => skyFifth (P n) (d n) / ((d n)^2 * skyFifth (P n) 0))
      atTop (𝓝 0)) :
    Tendsto (fun n => |skyRadialChange (P n) (skyExactMean C l) l (C l) -
      skyQuarticChange (P n) l (C l) (deriv C l) (deriv (deriv C) l)| /
      skyFifth (P n) 0) atTop (𝓝 0) := by
  let c1 := deriv C l
  let c2 := deriv (deriv C) l
  let A (x : ℝ) := skyInnerFactor l x M c1 c2
  let T (x : ℝ) := (l+x)^2 * B + (l^2 / 2 * |C l| + |skyBracket l (C l) c1 c2| * x^2)
  have ha : Continuous A := by unfold A skyInnerFactor; fun_prop
  have hu : Continuous T := by unfold T; fun_prop
  have ha0 : A 0 = 0 := by simp [A, skyInnerFactor]
  have he : Tendsto (fun n => (1 / (2 * π)) *
      (A (d n) + T (d n) * (skyFifth (P n) (d n) / ((d n)^2 * skyFifth (P n) 0))))
      atTop (𝓝 0) := by
    have hh := ((ha.tendsto 0).comp hd).add (((hu.tendsto 0).comp hd).mul ht)
    simpa only [Function.comp_def, ha0, mul_zero, add_zero] using
      hh.const_mul (1 / (2 * π))
  refine squeeze_zero (fun n => div_nonneg (abs_nonneg _) (hj n).le) ?_ he
  intro n
  have hdn := (h n).radius
  have hm := (h n).nonneg
  have hjn := hj n
  have hi : (∫ L in Ioc (0 : ℝ) (d n), |L^5 * P n L|) ≤ skyFifth (P n) 0 := by
    have hp := h5 n
    unfold IntegrableOn at hp
    exact setIntegral_mono_set hp.abs (Eventually.of_forall fun _ => abs_nonneg _)
      (Eventually.of_forall fun _ hx => hx.1)
  have hn : 0 ≤ A (d n) := by unfold A skyInnerFactor; positivity
  refine (div_le_div_of_nonneg_right
    (sky_radial_error_bound (h n) hc hb hB (h3 n) (h5 n) (hf n)) hjn.le).trans ?_
  let U := skyOuterFactor l (d n) B (C l) c1 c2
  calc
    _ ≤ (1 / (2 * π)) *
        (A (d n) * skyFifth (P n) 0 + U * skyFifth (P n) (d n)) / skyFifth (P n) 0 := by
      apply div_le_div_of_nonneg_right _ hjn.le
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      exact add_le_add (mul_le_mul_of_nonneg_left hi hn) le_rfl
    _ = _ := by
      have hs : T (d n) = U * (d n)^2 := (outer_scaled l (d n) B (C l) c1 c2 hdn).symm
      rw [hs]
      field_simp [hjn.ne', hdn.ne'] <;> ring

end CMBLean
