import CMBLean.PotentialSplit
import CMBLean.ForegroundWeights

/-! Paper 1 v5 (manuscript v1.2.5), App. H, (H5).
Fix the observed angle. The source already includes the line-of-sight
weight. The measure permits both extended profiles and atomic shells. -/

noncomputable section
namespace CMBLean
open MeasureTheory Set Filter

section Angular
variable {X : Type*} [NormedAddCommGroup X]

def remappedSky (μ : Measure ℝ) (S : ℝ → X → ℝ) (x : X) (α : ℝ → X) : ℝ :=
  ∫ s, S s (x + α s) ∂μ

variable {μ : Measure ℝ} {S : ℝ → X → ℝ} {x : X} {α : ℝ → X} {b : ℝ}

theorem remapping_difference
    (hi : Integrable (fun s => S s (x + α s)) μ)
    (hc : Integrable (fun s => S s (x + α b)) μ) :
    remappedSky μ S x α - remappedSky μ S x (fun _ => α b) =
      ∫ s, S s (x + α s) - S s (x + α b) ∂μ :=
  (integral_sub hi hc).symm

/-- At a contributing distance at least one angular value of S is nonzero. -/
theorem remapping_on_support
    (hi : Integrable (fun s => S s (x + α s)) μ)
    (hs : ∀ᵐ s ∂μ, (∃ y, S s y ≠ 0) → α s = α b) :
    Integrable (fun s => S s (x + α b)) μ ∧
    remappedSky μ S x α = remappedSky μ S x (fun _ => α b) := by
  have he : (fun s => S s (x + α s)) =ᵐ[μ] (fun s => S s (x + α b)) := by
    filter_upwards [hs] with s h
    change S s (x + α s) = S s (x + α b)
    by_cases hp : ∃ y, S s y ≠ 0
    · rw [h hp]
    · push_neg at hp
      exact (hp _).trans (hp _).symm
  exact ⟨hi.congr he, integral_congr_ae he⟩

theorem remapping_primary_shell (S : ℝ → X → ℝ) (x : X) (α : ℝ → X) (b : ℝ) :
    remappedSky (Measure.dirac b) S x α = S b (x + α b) ∧
    remappedSky (Measure.dirac b) S x α =
      remappedSky (Measure.dirac b) S x (fun _ => α b) := by
  simp [remappedSky]

/-- Only the two sampled angles require a Lipschitz estimate at each distance. -/
theorem remapping_lipschitz {L : ℝ → ℝ}
    (hi : Integrable (fun s => S s (x + α s)) μ)
    (hc : Integrable (fun s => S s (x + α b)) μ)
    (hm : Integrable (fun s => L s * ‖α s - α b‖) μ)
    (hl : ∀ᵐ s ∂μ, |S s (x + α s) - S s (x + α b)| ≤
      L s * ‖(x + α s) - (x + α b)‖) :
    |remappedSky μ S x α - remappedSky μ S x (fun _ => α b)| ≤
      ∫ s, L s * ‖α s - α b‖ ∂μ := by
  rw [remapping_difference hi hc]
  refine abs_integral_le_integral_abs.trans (integral_mono_ae (hi.sub hc).abs hm ?_)
  filter_upwards [hl] with s h
  rw [add_sub_add_left_eq_sub] at h
  exact h

theorem remapping_shell_bound {L : ℝ → ℝ} {δ : ℝ}
    (hi : Integrable (fun s => S s (x + α s)) μ)
    (hc : Integrable (fun s => S s (x + α b)) μ)
    (hL : Integrable L μ) (hp : ∀ᵐ s ∂μ, 0 ≤ L s)
    (hl : ∀ᵐ s ∂μ, |S s (x + α s) - S s (x + α b)| ≤ L s * ‖α s - α b‖)
    (hd : ∀ᵐ s ∂μ, ‖α s - α b‖ ≤ δ) :
    |remappedSky μ S x α - remappedSky μ S x (fun _ => α b)| ≤
      (∫ s, L s ∂μ) * δ := by
  rw [remapping_difference hi hc, ← integral_mul_const]
  refine abs_integral_le_integral_abs.trans
    (integral_mono_ae (hi.sub hc).abs (hL.mul_const δ) ?_)
  filter_upwards [hl, hp, hd] with s h p d
  exact h.trans (mul_le_mul_of_nonneg_left d p)

end Angular

/-- One angular coordinate, with F(r,x) = u r² x² / 2 and reference 0. -/
def quadraticRay (u x r : ℝ) : ℝ := u * r^2 * x^2 / 2

def quadraticPotential (u s x : ℝ) : ℝ := cutoffPotential s (quadraticRay u x) 0

def quadraticShift (u x s : ℝ) : ℝ := -(u * x / 6) * s^2

variable {s b : ℝ}

theorem quadratic_ray_term (hs : 0 < s) (u x : ℝ) {r : ℝ} (hr : r ∈ Icc (0:ℝ) s) :
    potentialTerm s (quadraticRay u x) r =
      -(u * x^2 / 2) * (r * observerEfficiency s r) := by
  rcases hr.1.eq_or_lt with h | h
  · subst r
    simp [potentialTerm, quadraticRay]
  · rw [← (observer_kernel_weight hs h hr.2).2]
    unfold potentialTerm quadraticRay
    ring

theorem quadratic_ray_integrable (hs : 0 < s) (u x : ℝ) :
    IntervalIntegrable (potentialTerm s (quadraticRay u x)) volume 0 s := by
  apply ContinuousOn.intervalIntegrable
  rw [uIcc_of_le hs.le]
  have h : Continuous (fun r : ℝ => -(u*x^2/2) * (r * ((s-r)/s))) := by fun_prop
  refine h.continuousOn.congr ?_
  intro r hr
  change potentialTerm s (quadraticRay u x) r = -(u*x^2/2) * (r * ((s-r)/s))
  rw [quadratic_ray_term hs u x hr, (observer_foreground hs hr.2).1]

theorem quadratic_potential_value (hs : 0 < s) (u x : ℝ) :
    quadraticPotential u s x = -(u * s^2 / 12) * x^2 := by
  have he : quadraticPotential u s x =
      ∫ r in (0:ℝ)..s, -(u * x^2 / 2) * (r * observerEfficiency s r) := by
    unfold quadraticPotential cutoffPotential
    apply intervalIntegral.integral_congr
    rw [uIcc_of_le hs.le]
    exact fun _ hr => quadratic_ray_term hs u x hr
  rw [he, intervalIntegral.integral_const_mul, (foreground_normalisation hs).2.1]
  ring

theorem quadratic_potential_derivative (hs : 0 < s) (u x : ℝ) :
    HasDerivAt (quadraticPotential u s) (quadraticShift u x s) x := by
  have he : quadraticPotential u s = fun y => -(u * s^2 / 12) * y^2 :=
    funext (quadratic_potential_value hs u)
  rw [he]
  convert (((hasDerivAt_id' x).pow 2).const_mul (-(u * s^2 / 12))) using 1
  unfold quadraticShift
  ring

def linearSky (b x : ℝ) (α : ℝ → ℝ) : ℝ :=
  remappedSky (volume.restrict (Ioc 0 b)) (fun _ y => y) x α

theorem quadratic_source_integrable (u x b : ℝ) :
    IntegrableOn (fun s => x + quadraticShift u x s) (Ioc (0:ℝ) b) ∧
    IntegrableOn (fun _ => x + quadraticShift u x b) (Ioc (0:ℝ) b) := by
  have h : Continuous (fun s => x + quadraticShift u x s) := by
    unfold quadraticShift
    fun_prop
  exact ⟨h.integrableOn_Icc.mono_set Ioc_subset_Icc_self,
    continuous_const.integrableOn_Icc.mono_set Ioc_subset_Icc_self⟩

theorem quadratic_individual_sky (hb : 0 < b) (u x : ℝ) :
    linearSky b x (quadraticShift u x) = b*x - u*x*b^3/18 := by
  have hi : IntervalIntegrable (quadraticShift u x) volume 0 b := by
    apply Continuous.intervalIntegrable
    change Continuous (fun s : ℝ => -(u * x / 6) * s^2)
    fun_prop
  change (∫ s in Ioc (0:ℝ) b, x + quadraticShift u x s) = _
  rw [← intervalIntegral.integral_of_le hb.le,
    intervalIntegral.integral_add intervalIntegrable_const hi, intervalIntegral.integral_const]
  simp only [quadraticShift, intervalIntegral.integral_const_mul, integral_pow, smul_eq_mul]
  norm_num
  ring

theorem quadratic_common_sky (hb : 0 < b) (u x : ℝ) :
    linearSky b x (fun _ => quadraticShift u x b) = b*x - u*x*b^3/6 := by
  change (∫ _ in Ioc (0:ℝ) b, x + quadraticShift u x b) = _
  rw [← intervalIntegral.integral_of_le hb.le, intervalIntegral.integral_const]
  simp only [quadraticShift, smul_eq_mul]
  ring

theorem remapping_quadratic_gap (hb : 0 < b) (u x : ℝ) :
    linearSky b x (quadraticShift u x) - linearSky b x (fun _ => quadraticShift u x b) =
      u*x*b^3/9 := by
  rw [quadratic_individual_sky hb, quadratic_common_sky hb]
  ring

theorem remapping_quadratic_eq_iff (hb : 0 < b) (u x : ℝ) :
    linearSky b x (quadraticShift u x) = linearSky b x (fun _ => quadraticShift u x b) ↔
      u = 0 ∨ x = 0 := by
  rw [← sub_eq_zero, remapping_quadratic_gap hb]
  simp [div_eq_zero_iff, hb.ne']

theorem remapping_counterexample :
    ∃ b u x : ℝ, 0 < b ∧
      linearSky b x (quadraticShift u x) ≠ linearSky b x (fun _ => quadraticShift u x b) := by
  refine ⟨1, 1, 1, zero_lt_one, ?_⟩
  rw [ne_eq, remapping_quadratic_eq_iff zero_lt_one]
  norm_num

end CMBLean
