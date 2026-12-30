import CMBLean.NormalisedFlow
import CMBLean.SpatialSlots
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-! Paper 1 v5 (v1.2.5), App. I, Eq. (I3).
The argument starts with two readings of a single affine momentum. The
scalar field in the final rate depends on the event and C direction only. -/

noncomputable section
namespace CMBLean
open Filter
open scoped Topology

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Read the unit C-energy representative in the N frame. -/
def directionalRatio (g : V →L[ℝ] V →L[ℝ] ℝ) (c n e : V) : ℝ :=
  (photonEnergy g (c + e) n)⁻¹

def directionInN (g : V →L[ℝ] V →L[ℝ] ℝ) (c n e : V) : V :=
  photonDirection (photonEnergy g (c + e) n) (c + e) n

def ratioRedshift {g : V →L[ℝ] V →L[ℝ] ℝ} {u : V}
    (k : ThreadingGradient g u) (e : V) : ℝ :=
  k.expansion / 3 + g e k.acceleration + k.shear e e

section Readings
variable (g : V →L[ℝ] V →L[ℝ] ℝ) (p c n : V)

theorem ratio_scale_energy (a : ℝ) :
    photonEnergy g (a • p) c = a * photonEnergy g p c := by
  simp [photonEnergy]

theorem ratio_scale_direction {a : ℝ} (ha : 0 < a) :
    photonDirection (photonEnergy g (a • p) c) (a • p) c =
      photonDirection (photonEnergy g p c) p c := by
  rw [ratio_scale_energy]
  unfold photonDirection
  rw [smul_smul, mul_inv_rev, mul_assoc, inv_mul_cancel₀ ha.ne', mul_one]

theorem ratio_scale {a : ℝ} (ha : 0 < a) :
    photonEnergy g (a • p) c / photonEnergy g (a • p) n =
      photonEnergy g p c / photonEnergy g p n := by
  rw [ratio_scale_energy, ratio_scale_energy, mul_div_mul_left _ _ ha.ne']

/-- The energy derivative in L_C - T_C annihilates the logarithm. -/
theorem ratio_vertical {a : ℝ} (ha : 0 < a) :
    HasDerivAt (fun b : ℝ => Real.log (photonEnergy g (b • p) c /
      photonEnergy g (b • p) n)) 0 a := by
  apply (hasDerivAt_const a (Real.log (photonEnergy g p c / photonEnergy g p n))).congr_of_eventuallyEq
  filter_upwards [Ioi_mem_nhds ha] with b hb
  exact congrArg Real.log (ratio_scale g p c n hb)

/-- Evaluate D and the N direction on the C label of this photon. -/
theorem ratio_from_c (hc : 0 < photonEnergy g p c) :
    let e := photonDirection (photonEnergy g p c) p c
    directionalRatio g c n e = photonEnergy g p c / photonEnergy g p n ∧
    directionInN g c n e = photonDirection (photonEnergy g p n) p n := by
  have hx : c + photonDirection (photonEnergy g p c) p c =
      (photonEnergy g p c)⁻¹ • p := by unfold photonDirection; abel
  dsimp only [directionalRatio, directionInN]
  rw [hx]
  refine ⟨?_, ratio_scale_direction g p n (inv_pos.mpr hc)⟩
  rw [ratio_scale_energy, mul_inv_rev, inv_inv, div_eq_mul_inv, mul_comm]

theorem ratio_tangents (hc : 0 < photonEnergy g p c) (hn : 0 < photonEnergy g p n) :
    let e := photonDirection (photonEnergy g p c) p c
    0 < directionalRatio g c n e ∧
      n + directionInN g c n e = directionalRatio g c n e • (c + e) := by
  have split (u : V) (h : 0 < photonEnergy g p u) :
      p = photonEnergy g p u • (u + photonDirection (photonEnergy g p u) p u) := by
    unfold photonDirection
    rw [add_sub_cancel, smul_smul, mul_inv_cancel₀ h.ne', one_smul]
  obtain ⟨hd, he⟩ := ratio_from_c g p c n hc
  dsimp only
  rw [hd, he]
  exact slot_corresponding p _ _ _ _ hn hc (split n hn) (split c hc)

/-- T07 supplies positivity and the ray identity at all energies.
Here e is the original N direction, and e' is its C image. -/
theorem ratio_boost (e v : V)
    (hs : ∀ x y, g x y = g y x) (hu : g n n = -1)
    (hrest : ∀ x, g x n = 0 → 0 ≤ g x x)
    (he : g e n = 0) (hee : g e e = 1) (hv : g v n = 0) (hsub : g v v < 1) :
    let u := boostedObserver g n v
    let D := photonBoostGamma (g v v) * (1 - g v e)
    let e' := photonDirection D (n + e) u
    0 < D ∧ directionalRatio g u n e' = D ∧ directionInN g u n e' = e := by
  let u := boostedObserver g n v
  let D := photonBoostGamma (g v v) * (1 - g v e)
  have hD : 0 < D := (photon_boost_energy_ray g n e v hs hu hrest he hee hv hsub).1
  have h1 : photonEnergy g (n + e) n = 1 := by simp [photonEnergy, hu, he]
  have h2 : photonEnergy g (n + e) u = D := by
    unfold u D
    rw [boosted_photon_energy g (n + e) n e v 1 hs hu he hv (one_smul ℝ _).symm, mul_one]
  have hc : 0 < photonEnergy g (n + e) u := by rw [h2]; exact hD
  obtain ⟨h, k⟩ := ratio_from_c g (n + e) u n hc
  rw [h2, h1, div_one] at h
  rw [h2, h1] at k
  refine ⟨hD, h, k.trans ?_⟩
  simp [photonDirection]

end Readings

section Scalar
variable {C N : ℝ → ℝ} {t zC zN : ℝ}

/-- The two rates are initially per unit affine parameter. -/
theorem ratio_affine (hc : 0 < C t) (hn : 0 < N t)
    (dc : HasDerivAt C (-((C t)^2) * zC) t)
    (dn : HasDerivAt N (-((N t)^2) * zN) t) :
    HasDerivAt (fun s => Real.log (C s / N s)) (-C t * zC + N t * zN) t := by
  have hd := (dc.div dn hn.ne').log (div_pos hc hn).ne'
  convert hd using 1
  field_simp [hc.ne', hn.ne'] <;> ring

/-- Convert the N term using the same inverse ratio as (I2). -/
theorem ratio_parameter (a b zC zN : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (-a * zC + b * zN) / a = -zC + (a / b)⁻¹ * zN := by
  have h := normalised_residual (b * zN) a b ha hb
  have h1 : b * zN / b = zN := (div_eq_iff hb.ne').mpr (by ring)
  have h2 : -a * zC / a = -zC := (div_eq_iff ha.ne').mpr (by ring)
  rw [add_div, h, h1, h2]

/-- Any local parameter change with this tangent gives the same C rate. -/
theorem ratio_reparam {F : ℝ → ℝ} {a b : ℝ}
    (ha : 0 < a) (hb : 0 < b)
    (h : HasDerivAt F (-a * zC + b * zN) t)
    {τ : ℝ → ℝ} {s : ℝ} (ht : τ s = t) (hτ : HasDerivAt τ a⁻¹ s) :
    HasDerivAt (fun x => F (τ x)) (-zC + (a / b)⁻¹ * zN) s := by
  subst t
  rw [← ratio_parameter a b zC zN ha hb, div_eq_mul_inv]
  exact h.comp s hτ

theorem ratio_log_rate (hc : 0 < C t) (hn : 0 < N t)
    (dc : HasDerivAt C (-((C t)^2) * zC) t)
    (dn : HasDerivAt N (-((N t)^2) * zN) t)
    {τ : ℝ → ℝ} {s : ℝ} (ht : τ s = t) (hτ : HasDerivAt τ (C t)⁻¹ s) :
    HasDerivAt (fun x => Real.log (C (τ x) / N (τ x)))
      (-zC + (C t / N t)⁻¹ * zN) s :=
  ratio_reparam hc hn (ratio_affine hc hn dc dn) ht hτ

/-- The ratio derivative in the form needed by the next product rule. -/
theorem ratio_rate (hc : 0 < C t) (hn : 0 < N t)
    (dc : HasDerivAt C (-((C t)^2) * zC) t)
    (dn : HasDerivAt N (-((N t)^2) * zN) t)
    {τ : ℝ → ℝ} {s : ℝ} (ht : τ s = t) (hτ : HasDerivAt τ (C t)⁻¹ s) :
    HasDerivAt (fun x => C (τ x) / N (τ x))
      (C t / N t * (-zC + (C t / N t)⁻¹ * zN)) s := by
  subst t
  have h := (dc.div dn hn.ne').comp s hτ
  convert h using 1
  field_simp [hc.ne', hn.ne'] <;> ring

/-- In a directional chart, the derivative is along the full projected path.
No assumption of a constant direction or flat connection is required. -/
theorem ratio_chart {S : Type*} [NormedAddCommGroup S] [NormedSpace ℝ S]
    {γ : ℝ → S} {Y : S} {F : S → ℝ}
    (hc : 0 < C t) (hn : 0 < N t)
    (dc : HasDerivAt C (-((C t)^2) * zC) t)
    (dn : HasDerivAt N (-((N t)^2) * zN) t)
    (hp : HasDerivAt γ Y t) (hf : DifferentiableAt ℝ F (γ t))
    (hv : ∀ᶠ x in 𝓝 t, F (γ x) = Real.log (C x / N x)) :
    shellAction F (γ t) ((C t)⁻¹ • Y) = -zC + (C t / N t)⁻¹ * zN := by
  have h : HasDerivAt (fun x => F (γ x)) (shellAction F (γ t) Y) t :=
    hf.hasFDerivAt.comp_hasDerivAt t hp
  have heq : (fun x => F (γ x)) =ᶠ[𝓝 t] (fun x => Real.log (C x / N x)) := hv
  have ha := (h.congr_of_eventuallyEq heq.symm).unique (ratio_affine hc hn dc dn)
  rw [normalised_tangent, shellRate, ha, ratio_parameter _ _ _ _ hc hn]

end Scalar

/-- Derive (I3) from the metric and both observer gradients on one geodesic.
The left side uses only the event and C direction. The N rate on the right
is evaluated at the corresponding N direction, i.e. the U₀ pullback. -/
theorem ratio_transport
    {g : ℝ → V →L[ℝ] V →L[ℝ] ℝ} {dg : V →L[ℝ] V →L[ℝ] ℝ}
    {p c n : ℝ → V} {dp dc dn : V} {t : ℝ} (Γ : V →L[ℝ] V)
    (kc : ThreadingGradient (g t) (c t)) (kn : ThreadingGradient (g t) (n t))
    (hg : HasDerivAt g dg t) (hp : HasDerivAt p dp t)
    (hcd : HasDerivAt c dc t) (hnd : HasDerivAt n dn t)
    (hcompat : ∀ x y, dg x y = g t (Γ x) y + g t x (Γ y))
    (ha : dp + Γ (p t) = 0)
    (hkc : dc + Γ (c t) = kc.gradient (p t)) (hkn : dn + Γ (n t) = kn.gradient (p t))
    (hs : ∀ x y, g t x y = g t y x) (hnull : g t (p t) (p t) = 0)
    (hcu : g t (c t) (c t) = -1) (hnu : g t (n t) (n t) = -1)
    (hc : 0 < photonEnergy (g t) (p t) (c t))
    (hn : 0 < photonEnergy (g t) (p t) (n t))
    {τ : ℝ → ℝ} {s : ℝ} (ht : τ s = t)
    (hτ : HasDerivAt τ (photonEnergy (g t) (p t) (c t))⁻¹ s) :
    let e := fun x => photonDirection (photonEnergy (g x) (p x) (c x)) (p x) (c x)
    let D := fun x => directionalRatio (g x) (c x) (n x) (e x)
    HasDerivAt (fun x => Real.log (D (τ x)))
      (-ratioRedshift kc (e t) + (D t)⁻¹ *
        ratioRedshift kn (directionInN (g t) (c t) (n t) (e t))) s := by
  let C := fun x => photonEnergy (g x) (p x) (c x)
  let N := fun x => photonEnergy (g x) (p x) (n x)
  let e := fun x => photonDirection (C x) (p x) (c x)
  let D := fun x => directionalRatio (g x) (c x) (n x) (e x)
  let zC := ratioRedshift kc (e t)
  let zN := ratioRedshift kn (photonDirection (N t) (p t) (n t))
  have hC : HasDerivAt C (-((C t)^2) * zC) t :=
    photon_energy_rate Γ kc hg hp hcd hcompat ha hkc hs hcu hnull hc
  have hN : HasDerivAt N (-((N t)^2) * zN) t :=
    photon_energy_rate Γ kn hg hp hnd hcompat ha hkn hs hnu hnull hn
  have hpC : ∀ᶠ x in 𝓝 t, 0 < C x := hC.continuousAt (Ioi_mem_nhds hc)
  have hl : (fun x => Real.log (D x)) =ᶠ[𝓝 t] (fun x => Real.log (C x / N x)) := by
    filter_upwards [hpC] with x hx
    exact congrArg Real.log (ratio_from_c (g x) (p x) (c x) (n x) hx).1
  have hlog := (ratio_affine (C := C) (N := N) hc hn hC hN).congr_of_eventuallyEq hl
  have hfinal := ratio_reparam (a := C t) (b := N t) (zC := zC) (zN := zN) hc hn hlog ht hτ
  have hD : D t = C t / N t := (ratio_from_c (g t) (p t) (c t) (n t) hc).1
  have he : directionInN (g t) (c t) (n t) (e t) = photonDirection (N t) (p t) (n t) :=
    (ratio_from_c (g t) (p t) (c t) (n t) hc).2
  change HasDerivAt (fun x => Real.log (D (τ x)))
    (-zC + (D t)⁻¹ * ratioRedshift kn (directionInN (g t) (c t) (n t) (e t))) s
  rw [hD, he]
  exact hfinal

/-- Zero tilt throughout the comparison gives the same two readings. -/
theorem ratio_zero_tilt {E : ℝ → ℝ} {t z : ℝ} (h : 0 < E t)
    (hd : HasDerivAt E (-((E t)^2) * z) t)
    {τ : ℝ → ℝ} {s : ℝ} (ht : τ s = t) (hτ : HasDerivAt τ (E t)⁻¹ s) :
    HasDerivAt (fun x => Real.log (E (τ x) / E (τ x))) 0 s := by
  have hr := ratio_log_rate h h hd hd ht hτ
  rw [div_self h.ne', inv_one, one_mul, neg_add_cancel] at hr
  exact hr

theorem ratio_constant_iff {D : ℝ} (hD : 0 < D) (zC zN : ℝ) :
    -zC + D⁻¹ * zN = 0 ↔ zN = D * zC := by
  have h : -zC + D⁻¹ * zN = 0 ↔ zN / D = zC := by
    rw [div_eq_mul_inv, mul_comm zN]
    constructor <;> intro he <;> linarith only [he]
  rw [h, div_eq_iff hD.ne', mul_comm]

/-- At unit ratio alone, different gradients can still give a nonzero rate. -/
theorem ratio_crossing_test :
    HasDerivAt (fun s : ℝ => Real.log ((1 - 2*s) / (1 - 3*s))) 1 0 := by
  have hc := (hasDerivAt_const (0:ℝ) (1:ℝ)).sub ((hasDerivAt_id' (0:ℝ)).const_mul 2)
  have hn := (hasDerivAt_const (0:ℝ) (1:ℝ)).sub ((hasDerivAt_id' (0:ℝ)).const_mul 3)
  have h := (hc.div hn (by norm_num)).log (by norm_num)
  convert h using 1 <;> norm_num

/-- Explicit varying energies with E_C=2, E_N=4, Z_C=3 and Z_N=1.
The correct C derivative is -1. Omitting or reversing the factor fails. -/
theorem ratio_mixed_test :
    HasDerivAt (fun s : ℝ => Real.log ((2 - 6*s) / (4 - 8*s))) (-1) 0 ∧
      -(3:ℝ) + 1 ≠ -1 ∧ -(3:ℝ) + (2 / 4) * 1 ≠ -1 := by
  have hc := (hasDerivAt_const (0:ℝ) (2:ℝ)).sub ((hasDerivAt_id' (0:ℝ)).const_mul 6)
  have hn := (hasDerivAt_const (0:ℝ) (4:ℝ)).sub ((hasDerivAt_id' (0:ℝ)).const_mul 8)
  have h := (hc.div hn (by norm_num)).log (by norm_num)
  refine ⟨?_, by norm_num, by norm_num⟩
  convert h using 1 <;> norm_num

end CMBLean
