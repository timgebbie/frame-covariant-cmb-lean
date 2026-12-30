import CMBLean.MovingScreen
import CMBLean.BasisTransport

/-! Paper 1 v5 (v1.2.5), Sec. II A and Eqs. (17), (D4).
All derivatives are local in an identified frame. The spacetime pairing
varies with the frame and is separate from the norm used for calculus.
These are inputs to the rate comparison preceding (I3). -/

noncomputable section
namespace CMBLean
open Filter
open scoped Topology

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

def slotProject (g : V →L[ℝ] V →L[ℝ] ℝ) (u : V) : V →L[ℝ] V :=
  ContinuousLinearMap.id ℝ V + (g u).smulRight u

section Projection
variable {g : V →L[ℝ] V →L[ℝ] ℝ} {u : V}

theorem slot_observer (hu : g u u = -1) : slotProject g u u = 0 := by
  simp [slotProject, hu]

theorem slot_spatial (hu : g u u = -1) (x : V) :
    g u (slotProject g u x) = 0 := by
  simp [slotProject, hu]

theorem slot_fixed {x : V} (hx : g u x = 0) : slotProject g u x = x := by
  simp [slotProject, hx]

theorem slot_idempotent (hu : g u u = -1) (x : V) :
    slotProject g u (slotProject g u x) = slotProject g u x :=
  slot_fixed (slot_spatial hu x)

theorem slot_pairing (hu : g u u = -1) (hs : ∀ x y, g x y = g y x) (x y : V) :
    g (slotProject g u x) (slotProject g u y) = g x y + g x u * g y u := by
  change g (x + g u x • u) (y + g u y • u) = _
  simp only [map_add, map_smul, ContinuousLinearMap.add_apply,
    ContinuousLinearMap.smul_apply, smul_eq_mul, hu, hs u x, hs u y]
  ring

/-- Positive definiteness uses the Euclidean rest representation of T00
and nondegeneracy. Unit timelikeness alone would not suffice. -/
theorem slot_positive {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℝ W]
    [Fact (Module.finrank ℝ W = 3)] {k : ThreadingGradient g u}
    (r : PhotonRestData k W) (hnd : ∀ z, (∀ y, g z y = 0) → z = 0)
    (x : V) (hx : g x u = 0) (hne : x ≠ 0) : 0 < g x x := by
  have hp : r.project x ≠ 0 := by
    intro h
    apply hne
    apply hnd
    intro y
    have he := r.pairing x y
    rw [h, inner_zero_left, hx, zero_mul, add_zero] at he
    exact he.symm
  have he := r.pairing x x
  rw [real_inner_self_eq_norm_sq, hx, zero_mul, add_zero] at he
  rw [← he]
  exact pow_pos (norm_pos_iff.mpr hp) 2

/-- Use slot zero for the derivative and the remaining slots for the free
covariant indices. The same formula covers the scalar derivative (n = 0). -/
theorem slot_tensor {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ)
    (x : Fin (n+1) → V) (hu : g u u = -1) (i : Fin (n+1)) (hi : x i = u) :
    tensorPullback T (slotProject g u) x = 0 := by
  rw [tensor_pullback_apply]
  apply T.map_coord_zero i
  exact (congrArg (slotProject g u) hi).trans (slot_observer hu)

theorem slot_tensor_fixed {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ)
    (x : Fin (n+1) → V) (hx : ∀ i, g u (x i) = 0) :
    tensorPullback T (slotProject g u) x = T x := by
  rw [tensor_pullback_apply]
  exact congrArg T (funext fun i => slot_fixed (hx i))

/-- For a vector derivative, project the derivative input and vector output. -/
theorem slot_gradient (hu : g u u = -1) (A : V →L[ℝ] V) :
    slotProject g u (A (slotProject g u u)) = 0 ∧
      ∀ x, g u (slotProject g u (A (slotProject g u x))) = 0 := by
  refine ⟨?_, fun x => slot_spatial hu _⟩
  rw [slot_observer hu, map_zero, map_zero]

/-- Screening a spatial derivative in a rest direction agrees with
screening the unprojected covariant derivative. -/
theorem slot_screen (hu : g u u = -1) (hs : ∀ x y, g x y = g y x)
    (e : V) (hee : g e e = 1) (he : g u e = 0) (A : V →L[ℝ] V) :
    photonScreen g u e (slotProject g u (A (slotProject g u e))) =
      photonScreen g u e (A e) := by
  rw [slot_fixed he]
  change photonScreen g u e (A e + g u (A e) • u) = _
  rw [map_add, map_smul, (photon_screen_kernel g u e hs hu hee he).1, smul_zero, add_zero]

/-- Hold the input w fixed while changing the observer. Project the
variation onto the original rest space only after differentiating. -/
theorem slot_observer_variation (U : ℝ → V) (v w : V)
    (hu : g (U 0) (U 0) = -1) (hv : HasDerivAt U v 0)
    (hspace : g (U 0) v = 0) :
    HasDerivAt (fun t => slotProject g (U 0) (slotProject g (U t) w))
      (g (U 0) w • v) 0 := by
  have h := moving_projector_derivative g (slotProject g (U 0)) U (fun _ => w)
    v 0 (slot_observer hu) hv (hasDerivAt_const (0:ℝ) w)
  rw [map_zero, zero_add, slot_fixed hspace] at h
  exact h

theorem slot_frozen_test (U : ℝ → V) (v : V) (hu : g (U 0) (U 0) = -1)
    (hv : HasDerivAt U v 0) (hspace : g (U 0) v = 0) (hne : v ≠ 0) :
    ¬ HasDerivAt (fun t => slotProject g (U 0) (slotProject g (U t) (U 0))) 0 0 := by
  intro hf
  have h := (slot_observer_variation U v (U 0) hu hv hspace).unique hf
  rw [hu, neg_one_smul, neg_eq_zero] at h
  exact hne h

end Projection

section AlongRay
variable {g : ℝ → V →L[ℝ] V →L[ℝ] ℝ} {dg : V →L[ℝ] V →L[ℝ] ℝ}
  {p u e : ℝ → V} {dp du de : V} {t : ℝ}

/-- The ordinary derivative of the metric accounts for both connection terms. -/
theorem slot_orthogonality (Γ : V →L[ℝ] V)
    (hg : HasDerivAt g dg t) (hu : HasDerivAt u du t) (he : HasDerivAt e de t)
    (hc : ∀ x y, dg x y = g t (Γ x) y + g t x (Γ y))
    (ho : ∀ᶠ s in 𝓝 t, g s (u s) (e s) = 0) :
    g t (u t) (de + Γ (e t)) = -g t (du + Γ (u t)) (e t) := by
  have h := ray_metric_pairing_derivative Γ hg hu he hc
  have hlocal : (fun s => g s (u s) (e s)) =ᶠ[𝓝 t] (fun _ => (0:ℝ)) := ho
  have hz := (h.congr_of_eventuallyEq hlocal.symm).unique (hasDerivAt_const t (0:ℝ))
  linarith only [hz]

theorem slot_unit_rate (Γ : V →L[ℝ] V)
    (hg : HasDerivAt g dg t) (hu : HasDerivAt u du t)
    (hc : ∀ x y, dg x y = g t (Γ x) y + g t x (Γ y))
    (hs : ∀ x y, g t x y = g t y x)
    (hn : ∀ᶠ s in 𝓝 t, g s (u s) (u s) = -1) :
    g t (u t) (du + Γ (u t)) = 0 := by
  have h := ray_metric_pairing_derivative Γ hg hu hu hc
  have hlocal : (fun s => g s (u s) (u s)) =ᶠ[𝓝 t] (fun _ => (-1:ℝ)) := hn
  have hz := (h.congr_of_eventuallyEq hlocal.symm).unique (hasDerivAt_const t (-1:ℝ))
  rw [hs (du + Γ (u t)) (u t)] at hz
  linarith only [hz]

/-- The affine coefficient in (D4) from orthogonality and the null
diagonal of the threading gradient. Rotation is retained until contraction. -/
theorem slot_redshift (Γ : V →L[ℝ] V) (k : ThreadingGradient (g t) (u t))
    (hg : HasDerivAt g dg t) (hu : HasDerivAt u du t) (he : HasDerivAt e de t)
    (hc : ∀ x y, dg x y = g t (Γ x) y + g t x (Γ y))
    (hs : ∀ x y, g t x y = g t y x)
    (hn : ∀ᶠ s in 𝓝 t, g s (u s) (u s) = -1)
    (ho : ∀ᶠ s in 𝓝 t, g s (u s) (e s) = 0)
    {P : V} {E : ℝ} (hE : 0 < E) (hm : g t P (u t) = -E) (hp : g t P P = 0)
    (hsplit : P = E • (u t + e t)) (hk : du + Γ (u t) = k.gradient P) :
    g t (u t) (de + Γ (e t)) =
      -E * (k.expansion / 3 + g t (e t) k.acceleration + k.shear (e t) (e t)) := by
  have h := slot_orthogonality Γ hg hu he hc ho
  have h0 := slot_unit_rate Γ hg hu hc hs hn
  have hd := photon_threading_contraction (g t) P (u t) (e t) k hm hp hsplit
  rw [hk, hs (k.gradient P) (e t)] at h
  rw [hk] at h0
  have hl : g t P (k.gradient P) = E * g t (e t) (k.gradient P) := by
    calc
      _ = g t (E • (u t + e t)) (k.gradient P) :=
        congrArg (fun z => g t z (k.gradient P)) hsplit
      _ = _ := by simp [h0]
  apply mul_left_cancel₀ hE.ne'
  rw [h, mul_neg, ← hl, hd]
  ring

/-- Identify the coefficient with the logarithmic rate of a single
measured energy along the affine geodesic, before changing parameter. -/
theorem slot_energy (Γ : V →L[ℝ] V)
    (hg : HasDerivAt g dg t) (hp : HasDerivAt p dp t)
    (hu : HasDerivAt u du t) (he : HasDerivAt e de t)
    (hc : ∀ x y, dg x y = g t (Γ x) y + g t x (Γ y))
    (hs : ∀ x y, g t x y = g t y x)
    (hn : ∀ᶠ s in 𝓝 t, g s (u s) (u s) = -1)
    (ho : ∀ᶠ s in 𝓝 t, g s (u s) (e s) = 0)
    (ha : dp + Γ (p t) = 0)
    (hsplit : p t = photonEnergy (g t) (p t) (u t) • (u t + e t)) :
    HasDerivAt (fun s => photonEnergy (g s) (p s) (u s))
      (photonEnergy (g t) (p t) (u t) * g t (u t) (de + Γ (e t))) t := by
  have h := (ray_metric_pairing_derivative Γ hg hp hu hc).neg
  have h0 := slot_unit_rate Γ hg hu hc hs hn
  have h1 := slot_orthogonality Γ hg hu he hc ho
  rw [ha, map_zero, ContinuousLinearMap.zero_apply, zero_add] at h
  have hl : g t (p t) (du + Γ (u t)) =
      photonEnergy (g t) (p t) (u t) * g t (du + Γ (u t)) (e t) := by
    calc
      _ = g t (photonEnergy (g t) (p t) (u t) • (u t + e t)) (du + Γ (u t)) :=
        congrArg (fun z => g t z (du + Γ (u t))) hsplit
      _ = _ := by simp [h0, hs (e t) (du + Γ (u t))]
  rw [hl] at h
  rw [h1, mul_neg]
  exact h

/-- Differentiate the actual normalised momentum X = p/E.
The affine connection cancels the ordinary momentum derivative. -/
theorem slot_normalised_ray (Γ : V →L[ℝ] V) {E : ℝ → ℝ} {Z : ℝ}
    (hp : HasDerivAt p dp t) (ha : dp + Γ (p t) = 0)
    (hE : 0 < E t) (hr : HasDerivAt E (-((E t)^2) * Z) t) :
    ∃ dX, HasDerivAt (fun s => (E s)⁻¹ • p s) dX t ∧
      dX + Γ ((E t)⁻¹ • p t) = Z • p t := by
  have hi : HasDerivAt (fun s => (E s)⁻¹) Z t := by
    convert hr.inv hE.ne' using 1
    change Z = -(-((E t)^2) * Z) / (E t)^2
    field_simp [hE.ne']
  refine ⟨(E t)⁻¹ • dp + Z • p t, hi.smul hp, ?_⟩
  rw [map_smul, add_right_comm, ← smul_add, ha, smul_zero, zero_add]


/-- Divide the affine derivative once for the normalised tangent. -/
theorem slot_normalised_contraction (g : V →L[ℝ] V →L[ℝ] ℝ)
    (u p dX : V) (E Z : ℝ) (hE : 0 < E) (hm : g u p = -E)
    (hd : dX = Z • p) :
    g u dX = -E * Z ∧ E⁻¹ • dX = Z • (E⁻¹ • p) ∧ g u (E⁻¹ • dX) = -Z := by
  rw [hd]
  simp only [map_smul, smul_eq_mul, hm, smul_smul]
  refine ⟨by ring, ?_, ?_⟩
  · rw [mul_comm]
  · field_simp [hE.ne']

/-- Connect the measured energy law of T00 directly to both contractions.
The derivative direction changes from p to X only in the last contraction. -/
theorem slot_measured_ray (Γ : V →L[ℝ] V) (k : ThreadingGradient (g t) (u t))
    (hg : HasDerivAt g dg t) (hp : HasDerivAt p dp t) (hu : HasDerivAt u du t)
    (hc : ∀ x y, dg x y = g t (Γ x) y + g t x (Γ y))
    (ha : dp + Γ (p t) = 0) (hk : du + Γ (u t) = k.gradient (p t))
    (hs : ∀ x y, g t x y = g t y x) (hn : g t (u t) (u t) = -1)
    (hnull : g t (p t) (p t) = 0) (hpos : 0 < photonEnergy (g t) (p t) (u t)) :
    let E := fun s => photonEnergy (g s) (p s) (u s)
    let e₀ := photonDirection (E t) (p t) (u t)
    let Z := k.expansion / 3 + g t e₀ k.acceleration + k.shear e₀ e₀
    let X := fun s => (E s)⁻¹ • p s
    ∃ dX, HasDerivAt X dX t ∧
      g t (u t) (dX + Γ (X t)) = -(E t) * Z ∧
      (E t)⁻¹ • (dX + Γ (X t)) = Z • X t ∧
      g t (u t) ((E t)⁻¹ • (dX + Γ (X t))) = -Z := by
  let E := fun s => photonEnergy (g s) (p s) (u s)
  let e₀ := photonDirection (E t) (p t) (u t)
  let Z := k.expansion / 3 + g t e₀ k.acceleration + k.shear e₀ e₀
  have hr : HasDerivAt E (-((E t)^2) * Z) t :=
    photon_energy_rate Γ k hg hp hu hc ha hk hs hn hnull hpos
  have hm : g t (u t) (p t) = -E t := by
    rw [hs (u t) (p t)]
    simp only [E, photonEnergy, neg_neg]
  obtain ⟨dX, hd, hcov⟩ := slot_normalised_ray Γ (E := E) hp ha hpos hr
  exact ⟨dX, hd, slot_normalised_contraction (g t) (u t) (p t) _ (E t) Z hpos hm hcov⟩

end AlongRay

/-- The D4 coefficient times first-order transverse tilt. A perturbation
of the coefficient is multiplied by the vanishing background tilt. -/
theorem slot_tilt (E Z : ℝ → ℝ) (v : ℝ → V) (dE dZ : ℝ) (dv : V)
    (he : HasDerivAt E dE 0) (hz : HasDerivAt Z dZ 0) (hv : HasDerivAt v dv 0)
    (zero : v 0 = 0) (H : ℝ) (hH : Z 0 = H) :
    HasDerivAt (fun s => (-E s * Z s) • v s) ((-E 0 * H) • dv) 0 := by
  have h := (he.neg.mul hz).smul hv
  rw [zero, smul_zero, add_zero, hH] at h
  exact h

theorem slot_corresponding (p XN XC : V) (EN EC : ℝ)
    (hn : 0 < EN) (hc : 0 < EC) (hN : p = EN • XN) (hC : p = EC • XC) :
    0 < EC / EN ∧ XN = (EC / EN) • XC := by
  refine ⟨div_pos hc hn, ?_⟩
  calc
    XN = EN⁻¹ • p := by rw [hN, smul_smul, inv_mul_cancel₀ hn.ne', one_smul]
    _ = (EC / EN) • XC := by rw [hC, smul_smul, div_eq_mul_inv, mul_comm]

end CMBLean
