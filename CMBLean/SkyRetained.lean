import CMBLean.CircleMoments
import CMBLean.SkyRadial

/-! Radial integration of the terms retained in (C4). The two radial
moments are separate hypotheses. No small-L limit is used here. -/
noncomputable section
open MeasureTheory Set
open scoped Real
namespace CMBLean

def skyBracket (l c0 c1 c2 : ℝ) : ℝ :=
  3/16*l^2*c2 + 17/16*l*c1 + c0

def skyRetained (l c0 c1 c2 L : ℝ) : ℝ :=
  circleMean (fun u =>
    L^2 * (kernel l u * taylor l u c0 c1 c2).coeff 2 +
    L^3 * (kernel l u * taylor l u c0 c1 c2).coeff 3 +
    L^4 * (kernel l u * taylor l u c0 c1 c2).coeff 4)

def skyRadialChange (P F : ℝ → ℝ) (l c0 : ℝ) : ℝ :=
  (1 / (2 * π)) * (∫ L in Ioi (0 : ℝ), L * P L * F L) - l^2 * skyR P * c0

def skyQuarticChange (P : ℝ → ℝ) (l c0 c1 c2 : ℝ) : ℝ :=
  (1 / (2 * π)) * ∫ L in Ioi (0 : ℝ), L^5 * P L * skyBracket l c0 c1 c2

/-- The quadratic term in (C4) integrates to the subtraction in (C1). -/
theorem sky_quadratic_integral (P : ℝ → ℝ) (l c0 : ℝ)
    (h3 : IntegrableOn (fun L => L^3 * P L) (Ioi 0)) :
    IntegrableOn (fun L => L * P L * (l^2*L^2/2*c0)) (Ioi 0) ∧
    (1 / (2 * π)) * (∫ L in Ioi (0 : ℝ), L * P L * (l^2*L^2/2*c0)) =
      l^2 * skyR P * c0 := by
  have he (L : ℝ) : L * P L * (l^2*L^2/2*c0) = L^3 * P L * (l^2/2*c0) := by ring
  simp only [he]
  unfold IntegrableOn at h3
  refine ⟨h3.mul_const _, ?_⟩
  rw [integral_mul_const, skyR]
  field_simp [Real.pi_ne_zero]
  <;> ring

variable {P : ℝ → ℝ}
  (h3 : IntegrableOn (fun L => L^3 * P L) (Ioi 0))
  (h5 : IntegrableOn (fun L => L^5 * P L) (Ioi 0))

include h3 h5

/-- Exact for the degree-four truncation, with the radial weight of (91). -/
theorem sky_retained_cancellation (l c0 c1 c2 : ℝ) (hl : 0 < l) :
    IntegrableOn (fun L => L * P L * skyRetained l c0 c1 c2 L) (Ioi 0) ∧
    skyRadialChange P (skyRetained l c0 c1 c2) l c0 =
      skyQuarticChange P l c0 c1 c2 := by
  have he (L : ℝ) : L * P L * skyRetained l c0 c1 c2 L =
      L * P L * (l^2*L^2/2*c0) + L^5 * P L * skyBracket l c0 c1 c2 := by
    rw [skyRetained, circle_retained l L c0 c1 c2 hl, skyBracket]
    ring
  obtain ⟨hi, hq⟩ := sky_quadratic_integral P l c0 h3
  unfold IntegrableOn at hi h5
  have hj := h5.mul_const (skyBracket l c0 c1 c2)
  unfold skyRadialChange skyQuarticChange
  simp only [he]
  refine ⟨hi.add hj, ?_⟩
  rw [integral_add hi hj, mul_add, hq]
  ring

/-- The exact error is the radial integral of the omitted angular terms.
This also specifies what must be estimated to use (91). -/
theorem sky_radial_error_identity (l c0 c1 c2 : ℝ) (hl : 0 < l) (F : ℝ → ℝ)
    (hf : IntegrableOn (fun L => L * P L * F L) (Ioi 0)) :
    skyRadialChange P F l c0 - skyQuarticChange P l c0 c1 c2 =
      (1 / (2 * π)) * ∫ L in Ioi (0 : ℝ),
        L * P L * (F L - skyRetained l c0 c1 c2 L) := by
  obtain ⟨hi, he⟩ := sky_retained_cancellation h3 h5 l c0 c1 c2 hl
  rw [← he]
  unfold skyRadialChange
  simp only [mul_sub]
  rw [integral_sub hf hi]
  ring

end CMBLean
