import CMBLean.PhotonEnergyRate
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Inv

noncomputable section
namespace CMBLean

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The positive Lorentz factor for a squared rest speed below one. -/
def photonBoostGamma (q : ℝ) : ℝ := (Real.sqrt (1-q))⁻¹

def boostedObserver (g : V →L[ℝ] V →L[ℝ] ℝ) (u v : V) : V :=
  photonBoostGamma (g v v) • (u+v)

/-- A subluminal spatial tilt preserves observer normalization and time orientation. -/
theorem boosted_observer_unit (g : V →L[ℝ] V →L[ℝ] ℝ) (u v : V)
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1) (hv : g v u = 0)
    (hsub : g v v < 1) :
    g (boostedObserver g u v) (boostedObserver g u v) = -1 ∧
    g (boostedObserver g u v) u < 0 := by
  have hpos : 0 < Real.sqrt (1-g v v) := Real.sqrt_pos.2 (by linarith)
  have hsq := Real.sq_sqrt (le_of_lt (sub_pos.mpr hsub))
  have huv := (hs u v).trans hv
  simp only [boostedObserver, photonBoostGamma, map_smul, map_add,
    ContinuousLinearMap.smul_apply, ContinuousLinearMap.add_apply, smul_eq_mul,
    hu, hv, huv, zero_add, add_zero]
  constructor
  · field_simp [hpos.ne'] <;> nlinarith [hsq]
  · exact mul_neg_of_pos_of_neg (inv_pos.mpr hpos) (by norm_num)

/-- Algebraic Doppler factor for the measured energy of the given photon. -/
theorem boosted_photon_energy (g : V →L[ℝ] V →L[ℝ] ℝ) (p u e v : V) (E : ℝ)
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1) (he : g e u = 0)
    (hv : g v u = 0) (hp : p = E • (u+e)) :
    photonEnergy g p (boostedObserver g u v) = photonBoostGamma (g v v)*E*(1-g v e) := by
  rw [hp]
  simp only [photonEnergy, boostedObserver, map_smul, map_add, ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.add_apply, smul_eq_mul, hu, he, (hs u v).trans hv, hs e v]
  ring

/-- Both observers split the same future-null momentum. Nonnegativity of the
spatial metric on the original rest space gives the strict Doppler bound. -/
theorem photon_boost_split (g : V →L[ℝ] V →L[ℝ] ℝ) (p u e v : V) (E : ℝ)
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1)
    (hrest : ∀ x, g x u = 0 → 0 ≤ g x x)
    (he : g e u = 0) (hee : g e e = 1) (hv : g v u = 0) (hsub : g v v < 1)
    (hE : 0 < E) (hp : p = E • (u+e)) :
    let u' := boostedObserver g u v
    let E' := photonEnergy g p u'
    let e' := photonDirection E' p u'
    0 < E' ∧ g e' u' = 0 ∧ g e' e' = 1 ∧ p = E' • (u'+e') := by
  have hnon := hrest (v-e) (by simp [hv,he])
  simp only [map_sub, ContinuousLinearMap.sub_apply, hee, hs e v] at hnon
  have hd : 0 < 1-g v e := by linarith
  have hnull : g p p = 0 := by
    rw [hp]
    simp [hu, he, (hs u e).trans he, hee]
  have hpos : 0 < photonEnergy g p (boostedObserver g u v) := by
    rw [boosted_photon_energy g p u e v E hs hu he hv hp]
    exact mul_pos (mul_pos (inv_pos.mpr (Real.sqrt_pos.2 (sub_pos.mpr hsub))) hE) hd
  obtain ⟨hr,ho,hn⟩ := photon_direction_split g p (boostedObserver g u v) hs
    (boosted_observer_unit g u v hs hu hv hsub).1 hnull hpos (by simp [photonEnergy])
  exact ⟨hpos,ho,hn,hr⟩

private theorem gamma_at_rest (q : ℝ) :
    HasDerivAt (fun t : ℝ => photonBoostGamma (t*t*q)) 0 0 := by
  have ht := hasDerivAt_id (0:ℝ)
  have h : HasDerivAt (fun t : ℝ => 1-t*t*q) 0 0 := by
    simpa using (hasDerivAt_const (0:ℝ) (1:ℝ)).sub ((ht.mul ht).mul_const q)
  have hs := h.sqrt (by norm_num : 1-(0:ℝ)*0*q ≠ 0)
  simpa [photonBoostGamma] using hs.inv (by norm_num : Real.sqrt (1-(0:ℝ)*0*q) ≠ 0)

/-- Appendix D at zero tilt, as derivatives of the finite observer map for v=t w. -/
theorem photon_boost_first_variation (g : V →L[ℝ] V →L[ℝ] ℝ) (p u e w : V) (E : ℝ)
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1) (he : g e u = 0)
    (hw : g w u = 0) (hE : 0 < E) (hp : p = E • (u+e)) :
    let observer := fun t : ℝ => boostedObserver g u (t • w)
    let energy := fun t : ℝ => photonEnergy g p (observer t)
    HasDerivAt energy (-E*g w e) 0 ∧
      HasDerivAt (fun t => photonDirection (energy t) p (observer t))
        (-w + g w e • (u+e)) 0 := by
  let obs := fun t : ℝ => boostedObserver g u (t • w)
  let en := fun t : ℝ => photonEnergy g p (obs t)
  have hg : HasDerivAt (fun t : ℝ => photonBoostGamma (g (t • w) (t • w))) 0 0 := by
    simpa only [map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul, mul_assoc] using
      gamma_at_rest (g w w)
  have ho : HasDerivAt obs w 0 := by
    have h := hg.smul ((hasDerivAt_const (0:ℝ) u).add ((hasDerivAt_id (0:ℝ)).smul_const w))
    simpa [obs, boostedObserver, photonBoostGamma] using h
  have hpair : g p w = E*g w e := by
    rw [hp]
    simp [hs e w, (hs u w).trans hw]
  have hd : HasDerivAt en (-E*g w e) 0 := by
    have h := ((g p).hasFDerivAt.comp_hasDerivAt (0:ℝ) ho).neg
    simpa [en, photonEnergy, hpair] using h
  have hzero : en 0 = E := by
    dsimp only [en,obs]
    rw [boosted_photon_energy g p u e (0 • w) E hs hu he (by simp) hp]
    simp [photonBoostGamma]
  have hi : HasDerivAt (fun t => (en t)⁻¹) (g w e / E) 0 := by
    convert hd.inv (hzero.symm ▸ hE.ne') using 1
    rw [hzero]
    field_simp [hE.ne'] <;> ring
  refine ⟨hd, ?_⟩
  have h := (hi.smul_const p).sub ho
  have hvec : (g w e / E) • p - w = -w + g w e • (u+e) := by
    rw [hp, smul_smul, div_mul_cancel₀ _ hE.ne']
    abel
  simpa only [photonDirection, hvec] using h

end CMBLean
