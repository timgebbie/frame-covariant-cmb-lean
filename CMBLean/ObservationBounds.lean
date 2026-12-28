import CMBLean.TimeEnergy
import CMBLean.CollisionRanks

/-! Paper 1 v5 App. G and Tab. IV. Use T20's zero-based coordinates.
The target can be a spectral field at a specified energy or its integrated
third moment. Bounds and tight coupling refer to the chosen field. -/

noncomputable section
namespace CMBLean
open Filter Topology Set MeasureTheory

private theorem ob_axis (F : SkyArguments → ℝ) (x : SkyArguments) (i : Fin 9)
    (hf : DifferentiableAt ℝ F x) :
    HasDerivAt (fun s : ℝ => F (x + s • skyAxis i)) (skyPartial F x i) 0 := by
  have h : HasDerivAt (fun s : ℝ => x + s • skyAxis i) (skyAxis i) 0 := by
    simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const (skyAxis i)).const_add x
  exact hf.hasFDerivAt.comp_hasDerivAt_of_eq 0 h (by simp)

/-- The fifth index is the fractional energy coordinate. Identify its
curve with a spectral dilation locally, before any energy integral. -/
theorem observation_fractional_response (F : SkyArguments → ℝ) (x : SkyArguments)
    (f : ℝ → ℝ) (E q : ℝ) (hF : DifferentiableAt ℝ F x) (hf : HasDerivAt f q E)
    (hpath : ∀ᶠ s : ℝ in 𝓝 0, F (x + s • skyAxis 5) = f (E*(1+s))) :
    skyPartial F x 5 = E*q := by
  have hd : HasDerivAt (fun s : ℝ => E*(1+s)) E 0 := by
    simpa using ((hasDerivAt_id' (0 : ℝ)).const_add 1).const_mul E
  have hh : HasDerivAt f q (E*(1+0)) := by simpa using hf
  have hp : HasDerivAt (fun s : ℝ => f (E*(1+s))) (q*E) 0 := hh.comp 0 hd
  rw [mul_comm E q]
  exact (ob_axis F x 5 hF).unique (hp.congr_of_eventuallyEq hpath)

/-- Integration of the spectral response on a finite band. Neither
endpoint is dropped, even for a constant spectrum. -/
theorem observation_band_response {a b : ℝ} (f q : ℝ → ℝ)
    (hd : ∀ E ∈ uIcc a b, HasDerivAt f (q E) E)
    (h₃ : IntervalIntegrable (fun E => E^3 * f E) volume a b)
    (h₄ : IntervalIntegrable (fun E => E^4 * q E) volume a b) :
    (∫ E in a..b, E^3 * (E * q E)) =
      b^4*f b - a^4*f a - 4 * ∫ E in a..b, E^3 * f E := by
  rw [show (fun E => E^3 * (E * q E)) = (fun E => E^4 * q E) by funext E; ring]
  exact bolometric_energy_interval hd h₃ h₄

/-- A dominated chart derivative of the third moment, with the spectral
axis identified by a local dilation at each positive energy. -/
theorem observation_bolometric_response (G : SkyArguments × ℝ → ℝ) (x : SkyArguments)
    (D : ℝ → SkyArguments →L[ℝ] ℝ) (q : ℝ → ℝ) (dom : BrightnessDomination G x D)
    (hg : ∀ E ∈ Ioi (0:ℝ), HasFDerivAt (fun y => G (y,E)) (D E) x)
    (hd : ∀ E ∈ Ioi (0:ℝ), HasDerivAt (fun a => G (x,a)) (q E) E)
    (hpath : ∀ E ∈ Ioi (0:ℝ), ∀ᶠ s : ℝ in 𝓝 0, G (x + s • skyAxis 5,E) = G (x,E*(1+s)))
    (h₄ : IntegrableOn (fun E => E^4 * q E) (Ioi (0:ℝ)))
    (hz : Tendsto (fun E => E^4 * G (x,E)) (𝓝[>] 0) (𝓝 0))
    (hi : Tendsto (fun E => E^4 * G (x,E)) atTop (𝓝 0)) :
    DifferentiableAt ℝ (rayBrightness G) x ∧
      skyPartial (rayBrightness G) x 5 = -4 * rayBrightness G x := by
  obtain ⟨hInt,hB⟩ := ray_brightness_derivative dom hg
  have he := ContinuousLinearMap.integral_apply hInt (skyAxis 5)
  change (∫ E in Ioi (0:ℝ), E^3 • D E) (skyAxis 5) =
    ∫ E in Ioi (0:ℝ), E^3 * D E (skyAxis 5) at he
  refine ⟨hB.differentiableAt, ?_⟩
  unfold skyPartial
  rw [hB.fderiv, he]
  have hq : (∫ E in Ioi (0:ℝ), E^3 * D E (skyAxis 5)) =
      ∫ E in Ioi (0:ℝ), E^4 * q E := by
    apply integral_congr_ae
    filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioi] with E hE
    have h := observation_fractional_response (fun y => G (y,E)) x
      (fun a => G (x,a)) E (q E) (hg E hE).differentiableAt (hd E hE) (hpath E hE)
    unfold skyPartial at h
    rw [(hg E hE).fderiv] at h
    rw [h]
    ring
  rw [hq]
  exact bolometric_energy_Ioi (f := fun E => G (x,E)) hd dom.moment h₄ hz hi

/-- A radial profile and a radial frequency need separate estimates. -/
theorem observation_radial_profile (A : ℝ → ℝ) (p k φ : ℝ) (ha : HasDerivAt A p 0) :
    HasDerivAt (fun s => A s * Real.sin (φ+s*k))
      (p * Real.sin φ + A 0 * (Real.cos φ * k)) 0 ∧
    |p * Real.sin φ + A 0 * (Real.cos φ * k)| ≤ |p| + |A 0| * |k| := by
  constructor
  · simpa using ha.mul (((hasDerivAt_id' (0:ℝ)).mul_const k).const_add φ).sin
  · refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [abs_mul]
      simpa using mul_le_mul_of_nonneg_left (Real.abs_sin_le_one φ) (abs_nonneg p)
    · rw [abs_mul, abs_mul]
      apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
      simpa using mul_le_mul_of_nonneg_right (Real.abs_cos_le_one φ) (abs_nonneg k)

/-- A bounded sine on the radial axis or on the energy axis about E=1
can have any prescribed slope at the origin of the chart. -/
theorem observation_growing_modes (k : ℝ) :
    (∀ s : ℝ, |Real.sin (s*k)| ≤ 1) ∧
    HasDerivAt (fun s : ℝ => Real.sin (s*k)) k 0 ∧
    HasDerivAt (fun E : ℝ => Real.sin ((E-1)*k)) k 1 := by
  exact ⟨fun _ => Real.abs_sin_le_one _, by
    simpa using ((hasDerivAt_id' (0:ℝ)).mul_const k).sin, by
    simpa using (((hasDerivAt_id' (1:ℝ)).sub_const 1).mul_const k).sin⟩

/-- Wave numbers (m²,m) have vanishing radial-to-transverse ratio
but unbounded radial response. -/
theorem observation_transverse_ratio :
    Tendsto (fun m : ℕ => (m:ℝ)/(m:ℝ)^2) atTop (𝓝 0) ∧
    ∀ R : ℝ, ∃ m : ℕ, R < (m:ℝ) ∧
      HasDerivAt (fun s : ℝ => Real.sin (s*(m:ℝ))) (m:ℝ) 0 := by
  constructor
  · have h : Tendsto (fun m : ℕ => (1:ℝ)/(m:ℝ)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
    apply h.congr'
    filter_upwards [eventually_gt_atTop 0] with m hm
    have hp : 0 < (m:ℝ) := by exact_mod_cast hm
    field_simp
    exact pow_two _
  · intro R
    obtain ⟨m, hm⟩ := exists_nat_gt R
    exact ⟨m, hm, (observation_growing_modes m).2.1⟩

/-- Local assumptions for the radial delay, two intrinsic angular
directions and receiver modulation, in the chosen target units. -/
structure ObservationGeometry (F : SkyArguments → ℝ) (x : SkyArguments)
    (R M K A : ℝ) : Prop where
  smooth : DifferentiableAt ℝ F x
  radial : ∃ p : ℝ, HasDerivAt (fun s : ℝ => F (x + s • skyAxis 2)) p 0 ∧ |p| ≤ R
  intrinsic : ∀ i : Fin 9, i = 3 ∨ i = 4 → SkyLowEmission F x i M
  modulation : ∃ k τ : ℝ, HasDerivAt (fun s : ℝ => F (x + s • skyAxis 8)) (k*τ) 0 ∧
    |k| ≤ K ∧ |τ| ≤ A

def observationBudget (v : SkyArguments) (R M S K A : ℝ) : ℝ :=
  |v 2| * R + |v 3| * (3 * M) + |v 4| * (3 * M) + |v 5| * S + |v 8| * (K * A)

/-- All five estimates at one rank. Energy is supplied separately so
that a spectral slope bound is never inferred from a moment bound. -/
theorem observation_five (F : SkyArguments → ℝ) (x : SkyArguments)
    (R M S K A : ℝ) (h : ObservationGeometry F x R M K A) (he : |skyPartial F x 5| ≤ S) :
    |skyPartial F x 2| ≤ R ∧ |skyPartial F x 3| ≤ 3*M ∧ |skyPartial F x 4| ≤ 3*M ∧
    |skyPartial F x 5| ≤ S ∧ |skyPartial F x 8| ≤ K*A := by
  obtain ⟨p,hp,hr⟩ := h.radial
  obtain ⟨k,τ,hk,hK,hA⟩ := h.modulation
  refine ⟨?_, sky_low_emission_bound F x 3 M h.smooth (h.intrinsic 3 (.inl rfl)),
    sky_low_emission_bound F x 4 M h.smooth (h.intrinsic 4 (.inr rfl)), he, ?_⟩
  · rw [(ob_axis F x 2 h.smooth).unique hp]
    exact hr
  · rw [(ob_axis F x 8 h.smooth).unique hk, abs_mul]
    exact mul_le_mul hK hA (abs_nonneg _) ((abs_nonneg _).trans hK)

/-- The two transverse source shifts and two receiver aberrations are
left unrestricted. The five-term bound is independent of observed rank. -/
theorem observation_bound (F : ℕ → SkyArguments → ℝ) (x v : SkyArguments)
    (n₀ : ℕ) (R M S K A : ℝ) (hg : ∀ n ≥ n₀, ObservationGeometry (F n) x R M K A)
    (he : ∀ n ≥ n₀, |skyPartial (F n) x 5| ≤ S) :
    ∀ n ≥ n₀, |fderiv ℝ (F n) x v - skyScreen (F n) x v| ≤ observationBudget v R M S K A := by
  have h := fun n hn => observation_five (F n) x R M S K A (hg n hn) (he n hn)
  exact sky_enhanced_classification F x v n₀ R M S (K*A)
    (fun n hn => (hg n hn).smooth) (fun n hn => (h n hn).1)
    (fun n hn => (hg n hn).intrinsic) he (fun n hn => (h n hn).2.2.2.2)

/-- Tab. IV at a fixed physical energy. The assumed uniform response
is E times the derivative of the first-order spectrum. -/
theorem observation_spectral_map (F : ℕ → SkyArguments → ℝ) (x v : SkyArguments)
    (n₀ : ℕ) (R M S K A E : ℝ) (hE : 0 < E)
    (hg : ∀ n ≥ n₀, ObservationGeometry (F n) x R M K A)
    (f : ℕ → ℝ → ℝ) (q : ℕ → ℝ) (hd : ∀ n ≥ n₀, HasDerivAt (f n) (q n) E)
    (hp : ∀ n ≥ n₀, ∀ᶠ s : ℝ in 𝓝 0, F n (x + s • skyAxis 5) = f n (E*(1+s)))
    (hs : ∀ n ≥ n₀, E * |q n| ≤ S) :
    ∀ n ≥ n₀, |fderiv ℝ (F n) x v - skyScreen (F n) x v| ≤ observationBudget v R M S K A := by
  apply observation_bound F x v n₀ R M S K A hg
  intro n hn
  rw [observation_fractional_response _ _ _ _ _ (hg n hn).smooth (hd n hn) (hp n hn),
    abs_mul, abs_of_pos hE]
  exact hs n hn

/-- Bolometric alternative, using the same geometry in brightness units.
The amplitude bound concerns the integrated sky. -/
theorem observation_bolometric_map (G : ℕ → SkyArguments × ℝ → ℝ) (x v : SkyArguments)
    (n₀ : ℕ) (R M P K A : ℝ)
    (hg : ∀ n ≥ n₀, ObservationGeometry (rayBrightness (G n)) x R M K A)
    (hp : ∀ n ≥ n₀, |rayBrightness (G n) x| ≤ P)
    (D : ℕ → ℝ → SkyArguments →L[ℝ] ℝ) (q : ℕ → ℝ → ℝ)
    (dom : ∀ n ≥ n₀, BrightnessDomination (G n) x (D n))
    (hc : ∀ n ≥ n₀, ∀ E ∈ Ioi (0:ℝ), HasFDerivAt (fun y => G n (y,E)) (D n E) x)
    (hd : ∀ n ≥ n₀, ∀ E ∈ Ioi (0:ℝ), HasDerivAt (fun a => G n (x,a)) (q n E) E)
    (hpath : ∀ n ≥ n₀, ∀ E ∈ Ioi (0:ℝ), ∀ᶠ s : ℝ in 𝓝 0,
      G n (x + s • skyAxis 5,E) = G n (x,E*(1+s)))
    (h₄ : ∀ n ≥ n₀, IntegrableOn (fun E => E^4 * q n E) (Ioi (0:ℝ)))
    (hz : ∀ n ≥ n₀, Tendsto (fun E => E^4 * G n (x,E)) (𝓝[>] 0) (𝓝 0))
    (hi : ∀ n ≥ n₀, Tendsto (fun E => E^4 * G n (x,E)) atTop (𝓝 0)) :
    ∀ n ≥ n₀, |fderiv ℝ (rayBrightness (G n)) x v - skyScreen (rayBrightness (G n)) x v| ≤
      observationBudget v R M (4*P) K A := by
  apply observation_bound (fun n => rayBrightness (G n)) x v n₀ R M (4*P) K A hg
  intro n hn
  have h := observation_bolometric_response (G n) x (D n) (q n) (dom n hn)
    (hc n hn) (hd n hn) (hpath n hn) (h₄ n hn) (hz n hn) (hi n hn)
  rw [h.2, abs_mul, abs_neg, abs_of_pos (by norm_num : (0:ℝ) < 4)]
  exact mul_le_mul_of_nonneg_left (hp n hn) (by norm_num)

/-- Subtract the time-energy background, intrinsic and collision sources
and the screen pairs. The retained limit is precisely the five other slots. -/
theorem observation_retained_limit (B : TimeEnergyPoint → ℝ) (γ u : ℝ → TimeEnergyPoint)
    (w : TimeEnergyPoint) (hB : ∀ᶠ y in 𝓝 (γ 0), DifferentiableAt ℝ B y)
    (h₂ : DifferentiableAt ℝ (fderiv ℝ B) (γ 0))
    (hγ : ∀ᶠ s in 𝓝 0, HasDerivAt γ (u s) s) (hu : HasDerivAt u ((2:ℝ) • w) 0)
    (F : SkyArguments → ℝ) (η : ℝ → SkyArguments) (v : SkyArguments)
    (emission collision : ℝ) (hF : DifferentiableAt ℝ F (η 0)) (hη : HasDerivAt η v 0) :
    let x := η 0
    Tendsto (fun s => (B (γ s) + s * F (η s) + s^2 * (emission + collision) -
      B (γ 0) - s * (backgroundLinear B (γ 0) (u 0) + F x))/s^2 -
      emission - collision - backgroundQuadratic B (γ 0) (u 0) w - skyScreen F x v)
      (𝓝[≠] 0) (𝓝 (v 2 * skyPartial F x 2 + v 3 * skyPartial F x 3 +
        v 4 * skyPartial F x 4 + v 5 * skyPartial F x 5 + v 8 * skyPartial F x 8)) := by
  intro x
  have ht := time_energy_separation B γ u w hB h₂ hγ hu F η v emission collision hF hη
  have h := (ht.sub_const (backgroundQuadratic B (γ 0) (u 0) w)).sub_const (skyScreen F (η 0) v)
  rw [add_sub_cancel_left, sky_nine_slots, add_sub_cancel_left] at h
  exact h

/-- The five-slot residual divided by rank tends to zero. The two explicit
velocity products of T22 can be added separately under their own bounds. -/
theorem observation_rank_limit (F : ℕ → SkyArguments → ℝ) (x v : SkyArguments)
    (n₀ : ℕ) (C : ℝ)
    (h : ∀ n ≥ n₀, |fderiv ℝ (F n) x v - skyScreen (F n) x v| ≤ C)
    (a b : ℕ → ℝ) (M N : ℝ) (ha : ∀ n ≥ 4, |a n| ≤ M) (hb : ∀ n ≥ 4, |b n| ≤ N) :
    Tendsto (fun n : ℕ => (fderiv ℝ (F n) x v - skyScreen (F n) x v)/(n:ℝ)) atTop (𝓝 0) ∧
    Tendsto (fun n : ℕ => (fderiv ℝ (F n) x v - skyScreen (F n) x v +
      (a n + velocityUpperWeight n * b n))/(n:ℝ)) atTop (𝓝 0) := by
  have hm := sky_screen_asymptotic F x v n₀ C h
  have hc := (collision_signed_comparison .rotation a b M N ha hb).1
  refine ⟨hm, ?_⟩
  simpa only [add_div, zero_add] using hm.add hc

/-- A common physical receiver gives the same *total* quadratic
coefficient under a change of intermediate observers. Both expansions
use the same zeroth and first coefficients on the selected rays. -/
theorem observation_receiver_total {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [NormedAddCommGroup W] [InnerProductSpace ℝ W]
    (u : V) (e : W → V) (x : W) (hx : inner (𝕜 := ℝ) x x = 1)
    (f g : ℝ → V → ℝ) (c : ∀ᶠ s in 𝓝[≠] 0, Nonempty (ReceiverComparison u e (f s) (g s)))
    (p q L R : ℝ)
    (hf : Tendsto (fun s => (directionalBrightness (f s) u (e x) - p - s*q)/s^2)
      (𝓝[≠] 0) (𝓝 L))
    (hg : Tendsto (fun s => (directionalBrightness (g s) u (e x) - p - s*q)/s^2)
      (𝓝[≠] 0) (𝓝 R)) :
    L = R := by
  apply tendsto_nhds_unique _ hg
  apply hf.congr'
  filter_upwards [c] with s hs
  obtain ⟨cs⟩ := hs
  rw [fixed_receiver_brightness cs x hx]

/-- In two descriptions of one measured coefficient, any change of the
sum of the other sources must be retained when comparing the screen pairs. -/
theorem observation_tilt_bound (F G : SkyArguments → ℝ) (x y v w : SkyArguments)
    (P Q C D : ℝ) (ht : P + fderiv ℝ F x v = Q + fderiv ℝ G y w)
    (hf : |fderiv ℝ F x v - skyScreen F x v| ≤ C)
    (hg : |fderiv ℝ G y w - skyScreen G y w| ≤ D) :
    |(skyScreen F x v - skyScreen G y w) - (Q-P)| ≤ C+D := by
  rw [show (skyScreen F x v - skyScreen G y w) - (Q-P) =
    (fderiv ℝ G y w - skyScreen G y w) - (fderiv ℝ F x v - skyScreen F x v) by linarith]
  exact (abs_sub _ _).trans ((add_le_add hg hf).trans (le_of_eq (add_comm _ _)))

end CMBLean
