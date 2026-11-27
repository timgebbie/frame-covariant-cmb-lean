import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Tactic

/-! Energy integration at fixed event and photon direction, for the redshift term in (20). -/

namespace CMBLean

open Set Filter MeasureTheory Topology

private theorem energyFourth_hasDerivAt (E : ℝ) :
    HasDerivAt (fun x : ℝ => x ^ 4) (4 * E ^ 3) E := by
  simpa using hasDerivAt_pow 4 E

/-- The finite energy band retains both boundary values of E⁴f. -/
theorem bolometric_energy_interval {a b : ℝ} {f df : ℝ → ℝ}
    (hd : ∀ E ∈ uIcc a b, HasDerivAt f (df E) E)
    (h₃ : IntervalIntegrable (fun E => E ^ 3 * f E) volume a b)
    (h₄ : IntervalIntegrable (fun E => E ^ 4 * df E) volume a b) :
    (∫ E in a..b, E ^ 4 * df E) =
      b ^ 4 * f b - a ^ 4 * f a - 4 * ∫ E in a..b, E ^ 3 * f E := by
  have hdprod : ∀ E ∈ uIcc a b, HasDerivAt (fun x => x ^ 4 * f x)
      (4 * (E ^ 3 * f E) + E ^ 4 * df E) E := by
    intro E hE
    simpa only [mul_assoc] using (energyFourth_hasDerivAt E).mul (hd E hE)
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt hdprod ((h₃.const_mul 4).add h₄)
  rw [intervalIntegral.integral_add (h₃.const_mul 4) h₄,
      intervalIntegral.integral_const_mul] at h
  linarith

/-- Vanishing E⁴f at zero from the right and at infinity gives the bolometric factor. -/
theorem bolometric_energy_Ioi {f df : ℝ → ℝ}
    (hd : ∀ E ∈ Ioi (0 : ℝ), HasDerivAt f (df E) E)
    (h₃ : IntegrableOn (fun E => E ^ 3 * f E) (Ioi (0 : ℝ)))
    (h₄ : IntegrableOn (fun E => E ^ 4 * df E) (Ioi (0 : ℝ)))
    (hzero : Tendsto (fun E => E ^ 4 * f E) (𝓝[>] 0) (𝓝 0))
    (hinfty : Tendsto (fun E => E ^ 4 * f E) atTop (𝓝 0)) :
    (∫ E in Ioi (0 : ℝ), E ^ 4 * df E) =
      -4 * ∫ E in Ioi (0 : ℝ), E ^ 3 * f E := by
  have hweighted : IntegrableOn (fun E => (4 * E ^ 3) * f E) (Ioi (0 : ℝ)) := by
    simpa only [mul_assoc] using (Integrable.const_mul h₃ (4 : ℝ))
  have h := integral_Ioi_mul_deriv_eq_deriv_mul
    (fun E (_ : E ∈ Ioi (0 : ℝ)) => energyFourth_hasDerivAt E) hd h₄ hweighted hzero hinfty
  simpa only [mul_assoc, integral_const_mul, sub_self, zero_sub, neg_mul] using h

end CMBLean
