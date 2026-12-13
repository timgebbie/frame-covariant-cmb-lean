import CMBLean.SkyLocal

/-! The full product of the kernel and the quadratic spectrum expansion
also has terms of degree five and six in the lens radius. -/
noncomputable section
open MeasureTheory Set
open scoped Real
namespace CMBLean

def skyExactMean (C : ℝ → ℝ) (l L : ℝ) : ℝ :=
  circleMean (fun u => (l*L*u-L^2)^2 * skyAlong C l u L)

def skySixth (l c1 c2 : ℝ) : ℝ := c1/(4*l) + c2/4

private theorem add_mean (f g : ℝ → ℝ) (hf : Continuous f) (hg : Continuous g) :
    circleMean (fun u => f u + g u) = circleMean f + circleMean g := by
  have hi : IntervalIntegrable (fun θ => f (Real.cos θ)) volume 0 (2 * π) :=
    (hf.comp Real.continuous_cos).intervalIntegrable _ _
  have hj : IntervalIntegrable (fun θ => g (Real.cos θ)) volume 0 (2 * π) :=
    (hg.comp Real.continuous_cos).intervalIntegrable _ _
  unfold circleMean
  rw [intervalIntegral.integral_add hi hj, add_div]

private theorem mean_power (a : ℝ) (n : ℕ) :
    circleMean (fun u => a * u^n) = a * circleMoment n := by
  unfold circleMoment circleMean
  rw [intervalIntegral.integral_const_mul, mul_div_assoc]

private theorem mean_poly (a b c d e : ℝ) :
    circleMean (fun u => a + b*u^1 + c*u^2 + d*u^3 + e*u^4) =
      a + c/2 + 3*e/8 := by
  have h1 : circleMoment 1 = 0 := circle_moment_odd 0
  have h3 : circleMoment 3 = 0 := circle_moment_odd 1
  rw [add_mean, add_mean, add_mean, add_mean, circle_mean_const,
    mean_power, mean_power, mean_power, mean_power, h1, h3, circle_moment_two,
    circle_moment_four] <;> try fun_prop
  ring

/-- Exact angular contribution of the product beyond the retained terms. -/
theorem sky_full_taylor_mean (l L c0 c1 c2 : ℝ) (hl : 0 < l) :
    circleMean (fun u => (l*L*u-L^2)^2 * skyTaylorValue l u c0 c1 c2 L) =
      skyRetained l c0 c1 c2 L + L^6 * skySixth l c1 c2 := by
  let b := c2/2 - c1/(2*l)
  have he (u : ℝ) : (l*L*u-L^2)^2 * skyTaylorValue l u c0 c1 c2 L =
      (L^4*c0 + L^6*c1/(2*l)) + (-2*l*L^3*c0 - 2*L^5*c1)*u^1 +
      (l^2*L^2*c0 + 5*l*L^4*c1/2 + L^6*b)*u^2 +
      (-l^2*L^3*c1 - 2*l*L^5*b)*u^3 + (l^2*L^4*b)*u^4 := by
    unfold skyTaylorValue b
    field_simp [hl.ne'] <;> ring
  simp_rw [he]
  rw [mean_poly, skyRetained, circle_retained l L c0 c1 c2 hl]
  unfold b skySixth
  field_simp [hl.ne'] <;> ring

theorem sky_mean_abs_le (f : ℝ → ℝ) {B : ℝ}
    (h : ∀ u : ℝ, |u| ≤ 1 → |f u| ≤ B) : |circleMean f| ≤ B := by
  have hp : 0 < 2*π := by positivity
  have hi := intervalIntegral.norm_integral_le_of_norm_le_const
    (a := 0) (b := 2*π) (C := B) (f := fun θ => f (Real.cos θ))
    (fun θ _ => by rw [Real.norm_eq_abs]; exact h _ (Real.abs_cos_le_one θ))
  rw [Real.norm_eq_abs, sub_zero, abs_of_pos hp] at hi
  rw [circleMean, abs_div, abs_of_pos hp, div_le_iff₀ hp]
  exact hi

private theorem mean_diff_bound (f g : ℝ → ℝ) (hf : Continuous f) (hg : Continuous g)
    {B : ℝ} (h : ∀ u : ℝ, |u| ≤ 1 → |f u - g u| ≤ B) :
    |circleMean f - circleMean g| ≤ B := by
  have hi : IntervalIntegrable (fun θ => f (Real.cos θ)) volume 0 (2 * π) :=
    (hf.comp Real.continuous_cos).intervalIntegrable _ _
  have hj : IntervalIntegrable (fun θ => g (Real.cos θ)) volume 0 (2 * π) :=
    (hg.comp Real.continuous_cos).intervalIntegrable _ _
  have he := sky_mean_abs_le (fun u => f u - g u) h
  unfold circleMean at he ⊢
  rw [intervalIntegral.integral_sub hi hj, sub_div] at he
  exact he

theorem sky_kernel_bound {l L u : ℝ} (hl : 0 < l) (hL : 0 ≤ L) (hu : |u| ≤ 1) :
    |(l*L*u-L^2)^2| ≤ (l+L)^2*L^2 := by
  have hb : |l*L*u-L^2| ≤ (l+L)*L := by
    calc
      _ ≤ |l*L*u| + |L^2| := by
        simpa only [sub_eq_add_neg, abs_neg] using abs_add_le (l*L*u) (-(L^2))
      _ = l*L*|u| + L^2 := by
        rw [abs_mul, abs_of_nonneg (mul_nonneg hl.le hL), abs_of_nonneg (sq_nonneg L)]
      _ ≤ l*L*1 + L^2 := by gcongr
      _ = _ := by ring
  rw [abs_pow, ← mul_pow]
  exact pow_le_pow_left₀ (abs_nonneg _) hb 2

/-- Uniform bound for the exact mean minus the retained angular expression. -/
theorem sky_local_mean_error {C : ℝ → ℝ} {l d M L : ℝ} (h : SkyLocalBound C l d M)
    (hc : Continuous C) (hL : L ∈ Icc 0 d) :
    |skyExactMean C l L - skyRetained l (C l) (deriv C l) (deriv (deriv C) l) L| ≤
      (l+d)^2 * M / 2 * L^5 + L^6 * |skySixth l (deriv C l) (deriv (deriv C) l)| := by
  have hl := h.radius.trans h.small
  have h0 := hL.1
  have hm := h.nonneg
  let f (u : ℝ) := (l*L*u-L^2)^2 * skyAlong C l u L
  let g (u : ℝ) := (l*L*u-L^2)^2 *
    skyTaylorValue l u (C l) (deriv C l) (deriv (deriv C) l) L
  have hf : Continuous f := by unfold f skyAlong skyDistance; fun_prop
  have hg : Continuous g := by unfold g skyTaylorValue; fun_prop (disch := positivity)
  have he : |circleMean f - circleMean g| ≤ (l+d)^2 * M / 2 * L^5 := by
    apply mean_diff_bound f g hf hg
    intro u hu
    unfold f g
    rw [← mul_sub, abs_mul]
    refine (mul_le_mul (sky_kernel_bound hl h0 hu) (sky_along_error h hu hL)
      (abs_nonneg _) (by positivity)).trans ?_
    calc
      _ ≤ (l+d)^2 * L^2 * (M * L^3 / 2) := by gcongr <;> exact hL.2
      _ = _ := by ring
  unfold g at he
  rw [sky_full_taylor_mean l L _ _ _ hl] at he
  let w := L^6 * skySixth l (deriv C l) (deriv (deriv C) l)
  have hw : |w| = L^6 * |skySixth l (deriv C l) (deriv (deriv C) l)| := by
    unfold w
    rw [abs_mul, abs_of_nonneg (pow_nonneg h0 6)]
  have aux (a b R : ℝ) (hab : |a - (b + w)| ≤ R) : |a-b| ≤ R + |w| := by
    calc
      _ = |(a-(b+w)) + w| := by congr 1; ring
      _ ≤ |a-(b+w)| + |w| := abs_add_le _ _
      _ ≤ _ := add_le_add hab le_rfl
  rw [← hw]
  exact aux _ _ _ he

end CMBLean
