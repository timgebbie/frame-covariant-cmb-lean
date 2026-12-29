import CMBLean.DistributedSky
import CMBLean.RemapPower

/-! Paper 1 v5 (manuscript v1.2.5), App. H and Sec. VII.
The H5 sky residual is individual minus common. The power bias of the
common-screen prescription is common minus individual. -/

noncomputable section
namespace CMBLean
open MeasureTheory Set
open scoped ComplexConjugate

def screenBias (individual common : ℂ) : ℝ := ‖common‖^2 - ‖individual‖^2

theorem coherent_power_add (z e : ℂ) :
    ‖z + e‖^2 - ‖z‖^2 = 2 * (z * conj e).re + ‖e‖^2 := by
  simp only [← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.add_re,
    Complex.add_im, Complex.mul_re, Complex.conj_re, Complex.conj_im]
  ring

/-- The T17 polynomial is used only for its algebraic coefficients. -/
theorem coherent_t17_coefficients (z e : ℂ) :
    ‖z + e‖^2 - ‖z‖^2 =
      (remapPower z e 0).coeff 3 + (remapPower z e 0).coeff 4 := by
  rw [coherent_power_add, remap_power_cubic, remap_power_quartic]
  simp

theorem coherent_bias_error (z w : ℂ) :
    screenBias z w = 2 * (z * conj (w - z)).re + ‖w - z‖^2 := by
  have h := coherent_power_add z (w - z)
  rw [show z + (w - z) = w by ring] at h
  exact h

theorem coherent_h5_residual (z w : ℂ) :
    screenBias z w = -(2 * (w * conj (z - w)).re + ‖z - w‖^2) := by
  rw [← coherent_bias_error, screenBias, screenBias]
  ring

theorem coherent_zero_error (z : ℂ) : screenBias z z = 0 := by
  simp [screenBias]

theorem coherent_zero_cross {z e : ℂ} (h : (z * conj e).re = 0) :
    screenBias z (z + e) = ‖e‖^2 := by
  rw [screenBias, coherent_power_add, h, mul_zero, zero_add]

theorem coherent_real_error (t : ℝ) :
    screenBias 1 (1 + (t : ℂ)) = 2*t + t^2 := by
  rw [screenBias, coherent_power_add, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
  simp [pow_two]

theorem coherent_opposite_errors {t : ℝ} (ht : 0 < t) (h₂ : t < 2) :
    0 < screenBias 1 (1 + (t : ℂ)) ∧ screenBias 1 (1 + ((-t : ℝ) : ℂ)) < 0 := by
  rw [coherent_real_error, coherent_real_error]
  exact ⟨by positivity, by nlinarith [mul_pos ht (sub_pos.mpr h₂)]⟩

theorem coherent_phase_invariant {q : ℂ} (hq : ‖q‖ = 1) (z w : ℂ) :
    screenBias (q*z) (q*w) = screenBias z w := by
  simp only [screenBias, norm_mul, hq, one_mul]

/-- Project the residual of H5 by a supplied real-linear angular mode.
This does not interchange the projection and a distance integral. -/
theorem coherent_projected_gap {X : Type*} (P : (X → ℝ) →ₗ[ℝ] ℂ) (I C : X → ℝ) :
    screenBias (P I) (P C) =
      -(2 * (P C * conj (P (I - C))).re + ‖P (I - C)‖^2) := by
  rw [map_sub]
  exact coherent_h5_residual _ _

theorem coherent_on_support {X : Type*} [NormedAddCommGroup X]
    (P : (X → ℝ) →ₗ[ℝ] ℂ) {μ : Measure ℝ} {S : ℝ → X → ℝ} {α : X → ℝ → X} {b : ℝ}
    (hi : ∀ x, Integrable (fun s => S s (x + α x s)) μ)
    (hs : ∀ x, ∀ᵐ s ∂μ, (∃ y, S s y ≠ 0) → α x s = α x b) :
    screenBias (P (fun x => remappedSky μ S x (α x)))
      (P (fun x => remappedSky μ S x (fun _ => α x b))) = 0 := by
  have he : (fun x => remappedSky μ S x (α x)) =
      (fun x => remappedSky μ S x (fun _ => α x b)) :=
    funext fun x => (remapping_on_support (hi x) (hs x)).2
  rw [he, coherent_zero_error]

/-- Linear profile F(r,θ) = u r θ. On (0,s] the signed integrand is
the T24 efficiency times a constant. -/
def linearLensPotential (u s x : ℝ) : ℝ :=
  cutoffPotential s (fun r => u*r*x) 0

theorem coherent_lens_term {s r : ℝ} (hs : 0 < s) (hr : r ∈ Ioc (0:ℝ) s) (u x : ℝ) :
    potentialTerm s (fun t => u*t*x) r = -(u*x) * observerEfficiency s r := by
  rw [← (observer_kernel_weight hs hr.1 hr.2).2]
  unfold potentialTerm
  ring

theorem coherent_lens_integrable {s : ℝ} (hs : 0 < s) (u x : ℝ) :
    IntegrableOn (potentialTerm s (fun r => u*r*x)) (Ioc (0:ℝ) s) := by
  have hc : Continuous (fun r : ℝ => -(u*x) * ((s-r)/s)) := by fun_prop
  have hi : IntegrableOn (fun r => -(u*x) * ((s-r)/s)) (Ioc (0:ℝ) s) :=
    hc.integrableOn_Icc.mono_set Ioc_subset_Icc_self
  apply Integrable.congr hi
  filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioc] with r hr
  change -(u*x) * ((s-r)/s) = potentialTerm s (fun t => u*t*x) r
  rw [coherent_lens_term hs hr u x, (observer_foreground hs hr.2).1]

theorem coherent_lens_value {s : ℝ} (hs : 0 < s) (u x : ℝ) :
    linearLensPotential u s x = -(u*s/2) * x := by
  have he : linearLensPotential u s x =
      ∫ r in (0:ℝ)..s, -(u*x) * observerEfficiency s r := by
    unfold linearLensPotential cutoffPotential
    rw [intervalIntegral.integral_of_le hs.le, intervalIntegral.integral_of_le hs.le]
    apply integral_congr_ae
    filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioc] with r hr
    exact coherent_lens_term hs hr u x
  rw [he, intervalIntegral.integral_const_mul, (foreground_normalisation hs).1]
  ring

theorem coherent_lens_shift {s : ℝ} (hs : 0 < s) (u x : ℝ) :
    HasDerivAt (linearLensPotential u s) (-(u*s/2)) x := by
  have he : linearLensPotential u s = fun y => -(u*s/2)*y := funext (coherent_lens_value hs u)
  rw [he]
  simpa only [mul_one] using (hasDerivAt_id' x).const_mul (-(u*s/2))

/-- Real amplitude times the unit complex phase at angle t. -/
def coherentWave (A t : ℝ) : ℂ := ⟨A * Real.cos t, A * Real.sin t⟩

theorem coherent_wave_power (A t : ℝ) : ‖coherentWave A t‖^2 = A^2 := by
  rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
  change A * Real.cos t * (A * Real.cos t) + A * Real.sin t * (A * Real.sin t) = A^2
  linear_combination A^2 * Real.cos_sq_add_sin_sq t

theorem coherent_pair_power (A B p q : ℝ) :
    ‖coherentWave A p + coherentWave B q‖^2 =
      A^2 + B^2 + 2*A*B*Real.cos (p-q) := by
  have h := coherent_power_add (coherentWave A p) (coherentWave B q)
  rw [coherent_wave_power, coherent_wave_power, Complex.mul_re, Complex.conj_re,
    Complex.conj_im] at h
  rw [Real.cos_sub]
  unfold coherentWave at *
  dsimp only at h
  linear_combination h

def twoPlaneBias (u s b A B : ℝ) : ℝ :=
  screenBias (coherentWave A (-(u*s/2)) + coherentWave B (-(u*b/2)))
    (coherentWave A (-(u*b/2)) + coherentWave B (-(u*b/2)))

theorem coherent_two_plane (u s b A B : ℝ) :
    twoPlaneBias u s b A B = 2*A*B*(1-Real.cos (u*(b-s)/2)) := by
  rw [twoPlaneBias, screenBias, coherent_pair_power, coherent_pair_power, sub_self,
    Real.cos_zero, show -(u*s/2) - -(u*b/2) = u*(b-s)/2 by ring]
  ring

theorem coherent_equal_phase (u s b A B : ℝ) (h : Real.cos (u*(b-s)/2) = 1) :
    twoPlaneBias u s b A B = 0 := by
  rw [coherent_two_plane, h, sub_self, mul_zero]

theorem coherent_reverse_plane (u s b A B : ℝ) :
    twoPlaneBias u s b A (-B) = -twoPlaneBias u s b A B := by
  rw [coherent_two_plane, coherent_two_plane]
  ring

theorem coherent_fixed_lens :
    twoPlaneBias (2*Real.pi) 1 2 1 1 = 4 ∧
    twoPlaneBias (2*Real.pi) 1 2 1 (-1) = -4 := by
  have h : twoPlaneBias (2*Real.pi) 1 2 1 1 = 4 := by
    rw [coherent_two_plane, show 2*Real.pi*(2-1)/2 = Real.pi by ring, Real.cos_pi]
    norm_num
  exact ⟨h, by rw [coherent_reverse_plane, h]⟩

end CMBLean
