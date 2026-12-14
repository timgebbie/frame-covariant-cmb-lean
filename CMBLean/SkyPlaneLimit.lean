import CMBLean.SkyPolar
import CMBLean.SkyUniqueness

/-! Transfer the bound and the fixed-multipole limit to (90). Only the
explicit convolution representative is evaluated at a chosen point. -/
noncomputable section
open MeasureTheory ProbabilityTheory Filter Set
open scoped Real Topology
namespace CMBLean

theorem sky_plane_error_bound {C P : ℝ → ℝ} {l d M B : ℝ} (h : SkyLocalBound C l d M) (hc : Continuous C)
    (hb : 0 ≤ B) (hB : ∀ x : ℝ, 0 ≤ x → |C x| ≤ B)
    (h3 : IntegrableOn (fun L => L^3 * P L) (Ioi 0))
    (h5 : IntegrableOn (fun L => L^5 * P L) (Ioi 0))
    (hp : Measurable P) {k : SkyPlane} (hk : skyDot k k = l^2) :
    |skyCorrection (skyRadial C) (skyRadial P) (skyR P) k -
      skyQuarticChange P l (C l) (deriv C l) (deriv (deriv C) l)| ≤
      (1 / (2 * π)) *
        (skyInnerFactor l d M (deriv C l) (deriv (deriv C) l) *
          (∫ L in Ioc (0 : ℝ) d, |L^5 * P L|) +
        skyOuterFactor l d B (C l) (deriv C l) (deriv (deriv C) l) *
          ∫ L in Ioi d, |L^5 * P L|) := by
  have hl := h.radius.trans h.small
  rw [sky_correction_polar hl hc hb hB hp h3 h5 hk]
  exact sky_radial_error_bound h hc hb hB h3 h5
    (sky_exact_mean_integrable hl hc hb hB hp h3 h5)

theorem sky_plane_squeezed_limit {C : ℝ → ℝ} {P : ℕ → ℝ → ℝ} {l M B : ℝ} {d : ℕ → ℝ}
    (h : ∀ n, SkyLocalBound C l (d n) M) (hc : Continuous C)
    (hb : 0 ≤ B) (hB : ∀ x : ℝ, 0 ≤ x → |C x| ≤ B)
    (h3 : ∀ n, IntegrableOn (fun L => L^3 * P n L) (Ioi 0))
    (h5 : ∀ n, IntegrableOn (fun L => L^5 * P n L) (Ioi 0))
    (hp : ∀ n, Measurable (P n)) {k : SkyPlane} (hk : skyDot k k = l^2)
    (hj : ∀ n, 0 < skyFifth (P n) 0) (hd : Tendsto d atTop (𝓝 0))
    (ht : Tendsto (fun n => skyFifth (P n) (d n) / ((d n)^2 * skyFifth (P n) 0))
      atTop (𝓝 0)) :
    Tendsto (fun n => |skyCorrection (skyRadial C) (skyRadial (P n)) (skyR (P n)) k -
      skyQuarticChange (P n) l (C l) (deriv C l) (deriv (deriv C) l)| /
      skyFifth (P n) 0) atTop (𝓝 0) := by
  have hl := (h 0).radius.trans (h 0).small
  have he (n : ℕ) := sky_correction_polar hl hc hb hB (hp n) (h3 n) (h5 n) hk
  simp_rw [he]
  exact sky_squeezed_limit h hc hb hB h3 h5
    (fun n => sky_exact_mean_integrable hl hc hb hB (hp n) (h3 n) (h5 n)) hj hd ht

/-- A different representing density may differ on a plane null set.
No restriction of that null set to an individual circle is used. -/
theorem sky_representative_polar_ae {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {X U : SkyScalar Ω} {G A : SkyGrad Ω} {H : SkyHess Ω}
    {P C : ℝ → ℝ} {B : ℝ} {D : SkyPlane → ℝ}
    (ht : SkyScalarCov μ X G (skyRadial C)) (hu : SkyScalarCov μ U A (skyRadial P))
    (hh : SkyHessianDiff μ X G H)
    (hi : ∀ x, IndepFun (skyDeflectionAt A x) (skySourceAt X G H x) μ)
    (hd : SkyRepresents μ X G H A D)
    (hc : Continuous C) (hb : 0 ≤ B) (hB : ∀ x : ℝ, 0 ≤ x → |C x| ≤ B)
    (hp : Measurable P)
    (h3 : IntegrableOn (fun L => L^3 * P L) (Ioi 0))
    (h5 : IntegrableOn (fun L => L^5 * P L) (Ioi 0)) :
    ∀ᵐ k : SkyPlane, ∀ l : ℝ, 0 < l → skyDot k k = l^2 →
      D k = skyRadialChange P (skyExactMean C l) l (C l) := by
  filter_upwards [(sky_spectrum_iff ht hu hh hi D).mp hd] with k hk
  intro l hl he
  exact hk.trans (sky_correction_polar hl hc hb hB hp h3 h5 he)

end CMBLean
