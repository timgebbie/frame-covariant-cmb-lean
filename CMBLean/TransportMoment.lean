import CMBLean.EnergyRatio
import CMBLean.BrightnessBoost

/-! Paper 1 v5 (v1.2.5), App. I, Eq. (I4).
Pull the directional labels back to a single affine parameter t. The spectral
coordinate a still varies independently of the reference photon energy.
Neither the distribution nor the brightness is assumed to solve transport. -/

noncomputable section
namespace CMBLean
open MeasureTheory Filter Set Topology

/-- Local hypotheses on the spectrum in a directional chart along the ray.
The first coordinate follows the full projected path at fixed spectral energy. -/
structure MomentData (F : ℝ × ℝ → ℝ) (t : ℝ) where
  L : ℝ → ℝ →L[ℝ] ℝ
  dE : ℝ → ℝ
  dom : BrightnessDomination F t L
  stream : ∀ a ∈ Ioi (0 : ℝ), HasFDerivAt (fun x => F (x,a)) (L a) t
  energy : ∀ a ∈ Ioi (0 : ℝ), HasDerivAt (fun b => F (t,b)) (dE a) a
  stream_int : IntegrableOn (fun a => a ^ 3 * L a 1) (Ioi (0 : ℝ))
  energy_int : IntegrableOn (fun a => a ^ 4 * dE a) (Ioi (0 : ℝ))
  low : Tendsto (fun a => a ^ 4 * F (t,a)) (𝓝[>] 0) (𝓝 0)
  high : Tendsto (fun a => a ^ 4 * F (t,a)) atTop (𝓝 0)

section Integral
variable {F : ℝ × ℝ → ℝ} {t : ℝ}

def momentSlope (m : MomentData F t) : ℝ :=
  ∫ a in Ioi (0 : ℝ), a ^ 3 * m.L a 1

/-- The third moment of the normalised microscopic residual. -/
def momentIntegral (m : MomentData F t) (E Z : ℝ) : ℝ :=
  ∫ a in Ioi (0 : ℝ), a ^ 3 * (m.L a 1 / E - Z * a * m.dE a)

/-- Differentiate the integral in the direction of the projected path. -/
theorem moment_derivative (m : MomentData F t) :
    HasDerivAt (rayBrightness F) (momentSlope m) t := by
  obtain ⟨hi, hd⟩ := ray_brightness_derivative m.dom m.stream
  have he := ContinuousLinearMap.integral_apply hi (1 : ℝ)
  change (∫ a in Ioi (0 : ℝ), a ^ 3 • m.L a) 1 = momentSlope m at he
  rw [← he]
  exact hd.hasDerivAt

theorem moment_boundary (m : MomentData F t) :
    (∫ a in Ioi (0 : ℝ), a ^ 4 * m.dE a) = -4 * rayBrightness F t :=
  bolometric_energy_Ioi (f := fun b => F (t,b)) m.energy m.dom.moment m.energy_int m.low m.high

theorem moment_split (m : MomentData F t) (E Z a : ℝ) :
    a ^ 3 * (m.L a 1 / E - Z * a * m.dE a) =
      E⁻¹ * (a ^ 3 * m.L a 1) - Z * (a ^ 4 * m.dE a) := by
  rw [div_eq_mul_inv]
  ring

theorem moment_integrable (m : MomentData F t) (E Z : ℝ) :
    IntegrableOn (fun a => a ^ 3 * (m.L a 1 / E - Z * a * m.dE a)) (Ioi (0 : ℝ)) := by
  simp_rw [moment_split m E Z]
  exact (Integrable.const_mul m.stream_int E⁻¹).sub (Integrable.const_mul m.energy_int Z)

/-- The sign of the bolometric term comes from the energy integration. -/
theorem moment_balance (m : MomentData F t) (E Z : ℝ) :
    momentIntegral m E Z = momentSlope m / E + 4 * Z * rayBrightness F t := by
  unfold momentIntegral
  simp_rw [moment_split m E Z]
  rw [integral_sub (Integrable.const_mul m.stream_int E⁻¹) (Integrable.const_mul m.energy_int Z),
    integral_const_mul, integral_const_mul, moment_boundary m]
  unfold momentSlope
  rw [div_eq_mul_inv]
  ring

end Integral

section Pullback
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Values at nonpositive energies need never coincide. -/
theorem moment_reading (F : ℝ × ℝ → ℝ) (t : ℝ) (f : V → ℝ) (u e : V)
    (h : ∀ a ∈ Ioi (0 : ℝ), F (t,a) = f (a • (u + e))) :
    rayBrightness F t = directionalBrightness f u e := by
  unfold directionalBrightness rayBrightness
  apply integral_congr_ae
  filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioi] with a ha
  exact congrArg (fun x : ℝ => a ^ 3 * x) (h a ha)

/-- The two spectra at this label describe the same distribution. -/
structure MomentPair (G F : ℝ × ℝ → ℝ) (t D : ℝ) (V : Type*)
    [NormedAddCommGroup V] [NormedSpace ℝ V] where
  f : V → ℝ
  c : V
  n : V
  eC : V
  eN : V
  positive : 0 < D
  tangent : n + eN = D • (c + eC)
  readC : ∀ a ∈ Ioi (0 : ℝ), G (t,a) = f (a • (c + eC))
  readN : ∀ a ∈ Ioi (0 : ℝ), F (t,a) = f (a • (n + eN))
  finite : IntegrableOn (fun a : ℝ => a ^ 3 * f (a • (n + eN))) (Ioi 0)

/-- Apply the T07 change of integration variable at corresponding labels. -/
theorem moment_boost {G F : ℝ × ℝ → ℝ} {t D : ℝ} (p : MomentPair G F t D V) :
    rayBrightness G t = D ^ 4 * rayBrightness F t := by
  rw [moment_reading G t p.f p.c p.eC p.readC, moment_reading F t p.f p.n p.eN p.readN]
  have hr (a : ℝ) : (D * a) • (p.c + p.eC) = a • (p.n + p.eN) := by
    rw [p.tangent, smul_smul, mul_comm]
  exact (bolometric_moment_boost p.f p.n p.eN p.c p.eC D p.positive hr p.finite).2

end Pullback

section Transport
variable {C N B A τ : ℝ → ℝ} {t s zC zN b a : ℝ}

/-- T26 changes the streaming derivative of any pulled-back scalar. -/
theorem moment_stream (hc : 0 < C t) (hn : 0 < N t)
    (hb : HasDerivAt B b t) (ht : τ s = t) (hτ : HasDerivAt τ (C t)⁻¹ s) :
    HasDerivAt (fun x => B (τ x)) ((C t / N t)⁻¹ * (b / N t)) s := by
  rw [← normalised_residual b _ _ hc hn, div_eq_mul_inv]
  subst t
  exact hb.comp s hτ

theorem moment_cancellation (D zC zN P R : ℝ) (h : 0 < D) :
    4 * D ^ 3 * (D * (-zC + D⁻¹ * zN)) * P + D ^ 4 * (D⁻¹ * R) =
      D ^ 3 * (R + 4 * zN * P) - 4 * zC * (D ^ 4 * P) := by
  field_simp [h.ne'] <;> ring

/-- Eq. (I4) for an arbitrary differentiable directional brightness along the
common ray. B already includes the changing Newtonian direction. -/
theorem moment_transport (hc : 0 < C t) (hn : 0 < N t)
    (dc : HasDerivAt C (-((C t)^2) * zC) t) (dn : HasDerivAt N (-((N t)^2) * zN) t)
    (hb : HasDerivAt B b t) (ht : τ s = t) (hτ : HasDerivAt τ (C t)⁻¹ s) :
    HasDerivAt (fun x => (C (τ x) / N (τ x)) ^ 4 * B (τ x))
      ((C t / N t) ^ 3 * (b / N t + 4 * zN * B t) -
        4 * zC * ((C t / N t) ^ 4 * B t)) s := by
  have hr := ratio_rate hc hn dc dn ht hτ
  have hp := (hr.pow 4).mul (moment_stream hc hn hb ht hτ)
  rw [← moment_cancellation _ zC zN (B t) (b / N t) (div_pos hc hn)]
  simpa only [ht, Nat.cast_ofNat, Nat.reduceSub] using hp

/-- A local equality of brightness histories lets us compare the two actual
residuals, including nonzero ones. -/
theorem moment_identity (hc : 0 < C t) (hn : 0 < N t)
    (dc : HasDerivAt C (-((C t)^2) * zC) t) (dn : HasDerivAt N (-((N t)^2) * zN) t)
    (ha : HasDerivAt A a t) (hb : HasDerivAt B b t)
    (hp : ∀ᶠ x in 𝓝 t, A x = (C x / N x) ^ 4 * B x)
    (ht : τ s = t) (hτ : HasDerivAt τ (C t)⁻¹ s) :
    a / C t + 4 * zC * A t = (C t / N t) ^ 3 * (b / N t + 4 * zN * B t) := by
  have h := moment_transport hc hn dc dn hb ht hτ
  have he : (fun x => A (τ x)) =ᶠ[𝓝 s] (fun x => (C (τ x) / N (τ x)) ^ 4 * B (τ x)) :=
    (show Tendsto τ (𝓝 s) (𝓝 t) by rw [← ht]; exact hτ.continuousAt) hp
  have hu : HasDerivAt (fun x => A (τ x)) (a / C t) s := by
    rw [div_eq_mul_inv]
    subst t
    exact ha.comp s hτ
  have eq := hu.unique (h.congr_of_eventuallyEq he)
  rw [hp.self_of_nhds]
  exact (eq_sub_iff_add_eq.mp eq)

/-- Integrated normalised Liouville residuals for two readings of a common
distribution. Only the evaluation point needs the derivative bounds. -/
theorem moment_integrated {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {G F : ℝ × ℝ → ℝ} (mC : MomentData G t) (mN : MomentData F t)
    (hc : 0 < C t) (hn : 0 < N t)
    (dc : HasDerivAt C (-((C t)^2) * zC) t) (dn : HasDerivAt N (-((N t)^2) * zN) t)
    (hp : ∀ᶠ x in 𝓝 t, Nonempty (MomentPair G F x (C x / N x) V))
    (ht : τ s = t) (hτ : HasDerivAt τ (C t)⁻¹ s) :
    momentIntegral mC (C t) zC = (C t / N t) ^ 3 * momentIntegral mN (N t) zN := by
  rw [moment_balance, moment_balance]
  apply moment_identity hc hn dc dn (moment_derivative mC) (moment_derivative mN) _ ht hτ
  filter_upwards [hp] with x hx
  obtain ⟨p⟩ := hx
  exact moment_boost p

theorem moment_vanish {D R : ℝ} (hd : 0 < D) :
    D ^ 3 * R = 0 ↔ R = 0 :=
  mul_eq_zero.trans (or_iff_right (pow_ne_zero 3 hd.ne'))

/-- Constant D = 2 and nonzero Newtonian residual 1. The C derivative is
8, whereas a fourth power multiplying the residual would give 16. -/
theorem moment_constant_test :
    HasDerivAt (fun x : ℝ => (2 / 1 : ℝ) ^ 4 * (x * (2 : ℝ)⁻¹)) 8 0 ∧
      (2 : ℝ) ^ 4 * 1 ≠ 8 := by
  have h := moment_transport (C := fun _ => 2) (N := fun _ => 1) (B := fun x => x)
    (τ := fun x => x * (2 : ℝ)⁻¹) (s := 0) (t := 0) (zC := 0) (zN := 0) (b := 1)
    (by norm_num) (by norm_num) (by simpa using hasDerivAt_const (0:ℝ) (2:ℝ))
    (by simpa using hasDerivAt_const (0:ℝ) (1:ℝ)) (hasDerivAt_id' 0)
    (by norm_num) (by simpa using (hasDerivAt_id' (0:ℝ)).mul_const (2 : ℝ)⁻¹)
  refine ⟨?_, by norm_num⟩
  convert h using 1 <;> norm_num

end Transport
end CMBLean
