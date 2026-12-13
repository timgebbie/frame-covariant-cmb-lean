import Mathlib.Tactic
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow

noncomputable section
open MeasureTheory Filter Set Topology

namespace CMBLean

/-- One transverse component along the unperturbed ray at impact b. -/
def pointMassForce (G M b z : ℝ) : ℝ :=
  G * M * b / (b^2 + z^2) ^ ((3:ℝ)/2)

private def massPrimitive (b z : ℝ) := z / Real.sqrt (b^2 + z^2)
private def massDensity (b z : ℝ) := b^2 / (Real.sqrt (b^2 + z^2))^3

private theorem mass_derivative (b : ℝ) (hb : 0 < b) (z : ℝ) :
    HasDerivAt (massPrimitive b) (massDensity b z) z := by
  have hp : 0 < b^2 + z^2 := by positivity
  have hq : 0 < Real.sqrt (b^2 + z^2) := Real.sqrt_pos.2 hp
  have hd : HasDerivAt (fun t : ℝ => b^2 + t^2) (2*z) z := by
    simpa using (hasDerivAt_pow 2 z).const_add (b^2)
  have h := (hasDerivAt_id z).div (hd.sqrt hp.ne') hq.ne'
  have alg (u : ℝ) (hu : 0 < u) (hu2 : u^2 = b^2 + z^2) :
      (1 * u - z * (2*z / (2*u))) / u^2 = b^2 / u^3 := by
    rw [show b^2 = u^2 - z^2 by linarith]
    field_simp <;> ring
  change HasDerivAt (massPrimitive b) ((1 * Real.sqrt (b^2 + z^2) -
    z * (2*z / (2 * Real.sqrt (b^2 + z^2)))) / (Real.sqrt (b^2 + z^2))^2) z at h
  rw [alg _ hq (Real.sq_sqrt hp.le)] at h
  exact h

private theorem mass_limit (b : ℝ) : Tendsto (massPrimitive b) atTop (𝓝 1) := by
  have h : Tendsto (fun z : ℝ => b/z) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_id
  have ht : Tendsto (fun z : ℝ => (Real.sqrt ((b/z)^2 + 1))⁻¹) atTop (𝓝 1) := by
    have hr : Tendsto (fun z : ℝ => Real.sqrt ((b/z)^2 + 1)) atTop (𝓝 1) := by
      simpa using ((h.pow 2).add_const 1).sqrt
    simpa using hr.inv₀ one_ne_zero
  apply ht.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with z hz
  have hratio : (b/z)^2 + 1 = (b^2 + z^2)/z^2 := by
    rw [add_div, div_self (pow_ne_zero 2 hz.ne'), div_pow]
  change (Real.sqrt ((b/z)^2 + 1))⁻¹ = z / Real.sqrt (b^2 + z^2)
  rw [hratio, Real.sqrt_div (by positivity), Real.sqrt_sq hz.le, inv_div]

private theorem mass_density_integral (b : ℝ) (hb : 0 < b) :
    Integrable (massDensity b) ∧ (∫ z : ℝ, massDensity b z) = 2 := by
  have htop := mass_limit b
  have hbot : Tendsto (massPrimitive b) atBot (𝓝 (-1)) := by
    have hn : Tendsto (fun z : ℝ => -z) atBot atTop := tendsto_neg_atBot_atTop
    have ht := (htop.comp hn).neg
    simpa [Function.comp_def, massPrimitive, neg_div] using ht
  have hc : Continuous (massDensity b) := by
    unfold massDensity
    have ht : Continuous (fun z : ℝ => (Real.sqrt (b^2 + z^2))^3) :=
      ((continuous_const.add (continuous_id.pow 2)).sqrt.pow 3)
    exact continuous_const.div ht (fun z => by positivity)
  have hi : Integrable (massDensity b) := by
    refine integrable_of_intervalIntegral_norm_tendsto (a := fun t : ℝ => -t)
      (b := fun t : ℝ => t) (1 - (-1))
      (fun t => (hc.intervalIntegrable (-t) t).1) tendsto_neg_atTop_atBot tendsto_id ?_
    have hn (z : ℝ) : ‖massDensity b z‖ = massDensity b z :=
      Real.norm_of_nonneg (by unfold massDensity; positivity)
    have ht : Tendsto (fun t : ℝ => massPrimitive b (-t)) atTop (𝓝 (-1)) :=
      hbot.comp tendsto_neg_atTop_atBot
    have hft (t : ℝ) : (∫ z in -t..t, massDensity b z) =
        massPrimitive b t - massPrimitive b (-t) :=
      intervalIntegral.integral_eq_sub_of_hasDerivAt (fun z _ => mass_derivative b hb z)
        (hc.intervalIntegrable (-t) t)
    simp only [hn, hft]
    exact htop.sub ht
  refine ⟨hi, ?_⟩
  rw [integral_of_hasDerivAt_of_tendsto (mass_derivative b hb) hi hbot htop]
  norm_num

private theorem point_mass_scale (G M b : ℝ) (hb : 0 < b) :
    pointMassForce G M b = fun z => (G*M/b) * massDensity b z := by
  funext z
  have hp : 0 < b^2 + z^2 := by positivity
  have hpow : (b^2 + z^2) ^ ((3:ℝ)/2) = (Real.sqrt (b^2 + z^2))^3 := by
    rw [show (3:ℝ)/2 = 1 + 1/2 by norm_num, Real.rpow_add hp, Real.rpow_one,
      ← Real.sqrt_eq_rpow, pow_succ (Real.sqrt (b^2 + z^2)) 2, Real.sq_sqrt hp.le]
  unfold pointMassForce massDensity
  rw [hpow]
  have h : G*M*b = G*M/b*b^2 := by field_simp <;> ring
  rw [← mul_div_assoc, ← h]

/-- Absolute convergence for either sign of the real prefactor. -/
theorem point_mass_integrable (G M b : ℝ) (hb : 0 < b) :
    Integrable (pointMassForce G M b) := by
  rw [point_mass_scale G M b hb]
  exact (mass_density_integral b hb).1.const_mul _

/-- One contribution in the straight-ray point-mass specialisation. -/
theorem point_mass_half (G M b : ℝ) (hb : 0 < b) :
    (∫ z : ℝ, pointMassForce G M b z) = 2*G*M/b := by
  rw [point_mass_scale G M b hb, integral_const_mul, (mass_density_integral b hb).2]
  ring

/-- In (52) and (62) the signs are opposite. For vanishing anisotropic
stress take the curvature gradient to be the negative acceleration gradient.
The signed component is inward for positive mass and gravitational constant. -/
theorem point_mass_signed_bending (G M b : ℝ) (hb : 0 < b)
    (curv : ℝ → ℝ) (hcurv : ∀ z, curv z = -pointMassForce G M b z) :
    -(∫ z : ℝ, pointMassForce G M b z) + (∫ z : ℝ, curv z) = -(4*G*M/b) := by
  rw [show curv = fun z => -pointMassForce G M b z from funext hcurv,
    integral_neg, point_mass_half G M b hb]
  ring

theorem point_mass_magnitude (G M b : ℝ) (hb : 0 < b) (hGM : 0 ≤ G*M)
    (curv : ℝ → ℝ) (hcurv : ∀ z, curv z = -pointMassForce G M b z) :
    |-(∫ z : ℝ, pointMassForce G M b z) + (∫ z : ℝ, curv z)| = 4*G*M/b := by
  rw [point_mass_signed_bending G M b hb curv hcurv, abs_neg, abs_of_nonneg]
  rw [mul_assoc]
  exact div_nonneg (mul_nonneg (by norm_num) hGM) hb.le

end CMBLean
