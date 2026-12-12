import CMBLean.PhotonBoost
import CMBLean.BrightnessLiouville

noncomputable section
namespace CMBLean
open Set MeasureTheory

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- One scalar distribution at the event, evaluated on the momentum E(u+e). -/
def directionalBrightness (f : V → ℝ) (u e : V) : ℝ :=
  rayBrightness (fun z : V × ℝ => f (z.2 • (u + z.1))) e

/-- Fix the original unit-energy photon. Its boosted energy D determines the
energy and direction labels for the entire positive-energy ray. -/
theorem photon_boost_energy_ray (g : V →L[ℝ] V →L[ℝ] ℝ) (u e v : V)
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1)
    (hrest : ∀ x, g x u = 0 → 0 ≤ g x x)
    (he : g e u = 0) (hee : g e e = 1) (hv : g v u = 0) (hsub : g v v < 1) :
    let u' := boostedObserver g u v
    let D := photonBoostGamma (g v v) * (1 - g v e)
    let e' := photonDirection D (u+e) u'
    0 < D ∧ g e' u' = 0 ∧ g e' e' = 1 ∧
      ∀ E : ℝ, (D*E) • (u'+e') = E • (u+e) := by
  have hp : u+e = (1:ℝ) • (u+e) := (one_smul ℝ _).symm
  have h := photon_boost_split g (u+e) u e v 1 hs hu hrest he hee hv hsub one_pos hp
  dsimp only at h ⊢
  rw [boosted_photon_energy g (u+e) u e v 1 hs hu he hv hp, mul_one] at h
  refine ⟨h.1,h.2.1,h.2.2.1,?_⟩
  intro E
  rw [mul_comm _ E, ← smul_smul]
  exact congrArg (fun x : V => E • x) h.2.2.2.symm

/-- The positive-energy change of variables carries integrability to the new
frame. Three powers come from the integrand and one from the energy measure. -/
theorem bolometric_moment_boost (f : V → ℝ) (u e u' e' : V) (D : ℝ)
    (hD : 0 < D) (hray : ∀ E : ℝ, (D*E) • (u'+e') = E • (u+e))
    (hint : IntegrableOn (fun E : ℝ => E^3 * f (E • (u+e))) (Ioi 0)) :
    IntegrableOn (fun E : ℝ => E^3 * f (E • (u'+e'))) (Ioi 0) ∧
    directionalBrightness f u' e' = D^4 * directionalBrightness f u e := by
  let F := fun E : ℝ => E^3 * f (E • (u+e))
  let G := fun E : ℝ => E^3 * f (E • (u'+e'))
  have hscale : (fun E => G (D*E)) = (fun E => D^3 * F E) := by
    funext E
    dsimp only [G,F]
    rw [hray, mul_pow, mul_assoc]
  have hi := integrableOn_Ioi_comp_mul_left_iff G 0 hD
  rw [mul_zero, hscale] at hi
  have hchange := integral_comp_mul_left_Ioi G 0 hD
  rw [mul_zero, smul_eq_mul] at hchange
  have heq : (∫ E in Ioi (0:ℝ), G (D*E)) = D^3 * ∫ E in Ioi (0:ℝ), F E := by
    rw [← integral_const_mul]
    exact congrArg (fun H : ℝ → ℝ => ∫ E in Ioi (0:ℝ), H E) hscale
  refine ⟨hi.mp (Integrable.const_mul hint (D^3)), ?_⟩
  change (∫ E in Ioi (0:ℝ), G E) = D^4 * ∫ E in Ioi (0:ℝ), F E
  calc
    _ = D * (D⁻¹ * ∫ E in Ioi (0:ℝ), G E) := by rw [mul_inv_cancel_left₀ hD.ne']
    _ = _ := by rw [← hchange, heq]; ring

/-- Section VI B after (73). The two observers use the same scalar distribution
at the same event. Only its original weighted energy moment needs to be integrable. -/
theorem photon_brightness_boost (g : V →L[ℝ] V →L[ℝ] ℝ) (u e v : V) (f : V → ℝ)
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1)
    (hrest : ∀ x, g x u = 0 → 0 ≤ g x x)
    (he : g e u = 0) (hee : g e e = 1) (hv : g v u = 0) (hsub : g v v < 1)
    (hint : IntegrableOn (fun E : ℝ => E^3 * f (E • (u+e))) (Ioi 0)) :
    let u' := boostedObserver g u v
    let D := photonBoostGamma (g v v) * (1 - g v e)
    let e' := photonDirection D (u+e) u'
    0 < D ∧ directionalBrightness f u' e' = D^4 * directionalBrightness f u e := by
  let u' := boostedObserver g u v
  let D := photonBoostGamma (g v v) * (1 - g v e)
  let e' := photonDirection D (u+e) u'
  have h := photon_boost_energy_ray g u e v hs hu hrest he hee hv hsub
  exact ⟨h.1, (bolometric_moment_boost f u e u' e' D h.1 h.2.2.2 hint).2⟩

/-- Bolometric temperatures use the same positive proportionality constant in
both frames. Keep the two reference temperatures explicit in the ratio in (14). -/
theorem bolometric_temperature_boost (D a T T' : ℝ) (hD : 0 < D) (ha : 0 < a)
    (hT : 0 ≤ T) (hT' : 0 ≤ T') (hboost : a*T'^4 = D^4 * (a*T^4)) :
    T' = D*T ∧ ∀ R R' : ℝ, 0 < R → 0 < R' →
      T'/R' = D * (R/R') * (T/R) := by
  have heq : T'^4 = (D*T)^4 := by
    apply mul_left_cancel₀ ha.ne'
    rw [hboost]
    ring
  have ht : T' = D*T := by
    exact (pow_left_inj₀ hT' (mul_nonneg hD.le hT) (by decide : (4:ℕ) ≠ 0)).mp heq
  refine ⟨ht, ?_⟩
  intro R R' hR hR'
  rw [ht]
  field_simp [hR.ne',hR'.ne'] <;> ring

/-- Combine the actual boosted energy integral with the bolometric definition. -/
theorem photon_directional_temperature (g : V →L[ℝ] V →L[ℝ] ℝ) (u e v : V) (f : V → ℝ)
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1)
    (hrest : ∀ x, g x u = 0 → 0 ≤ g x x)
    (he : g e u = 0) (hee : g e e = 1) (hv : g v u = 0) (hsub : g v v < 1)
    (hint : IntegrableOn (fun E : ℝ => E^3 * f (E • (u+e))) (Ioi 0))
    (a T T' : ℝ) (ha : 0 < a) (hT : 0 ≤ T) (hT' : 0 ≤ T') :
    let u' := boostedObserver g u v
    let D := photonBoostGamma (g v v) * (1 - g v e)
    let e' := photonDirection D (u+e) u'
    directionalBrightness f u e = a*T^4 →
    directionalBrightness f u' e' = a*T'^4 →
    T' = D*T := by
  intro u' D e' h₁ h₂
  have h := photon_brightness_boost g u e v f hs hu hrest he hee hv hsub hint
  have hb : a*T'^4 = D^4 * (a*T^4) := by
    rw [← h₂, ← h₁]
    exact h.2
  exact (bolometric_temperature_boost D a T T' h.1 ha hT hT' hb).1

end CMBLean
