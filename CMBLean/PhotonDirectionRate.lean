import CMBLean.PhotonEnergyRate
import CMBLean.Rotation
import Mathlib.Analysis.Calculus.Deriv.Inv

noncomputable section
namespace CMBLean

variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [NormedAddCommGroup W] [InnerProductSpace ℝ W] [Fact (Module.finrank ℝ W = 3)]

/-- Rest components at one event. The pullback of the Euclidean rest metric is
h = g + u♭ ⊗ u♭. Both lower-index forms are identified on arbitrary slots,
before raising an index or specialising to the photon direction. -/
structure PhotonRestData {g : V →L[ℝ] V →L[ℝ] ℝ} {u : V}
    (k : ThreadingGradient g u) (W : Type*) [NormedAddCommGroup W]
    [InnerProductSpace ℝ W] [Fact (Module.finrank ℝ W = 3)] where
  project : V →L[ℝ] W
  onto : Function.Surjective project
  observer_zero : project u = 0
  pairing : ∀ x y, inner (𝕜 := ℝ) (project x) (project y) =
    g x y + g x u * g y u
  basis : OrthonormalBasis (Fin 3) ℝ W
  orientation : Orientation ℝ W (Fin 3)
  shear : RestSpaceForm W 2
  vorticity : W
  shear_components : ∀ x y, k.shear x y = rankTwoBilinear shear (project x) (project y)
  rotation_components : ∀ x y, k.rotation x y =
    orientation.volumeForm ![project x, project y, vorticity]

variable {g₀ : V →L[ℝ] V →L[ℝ] ℝ} {u₀ : V} {k₀ : ThreadingGradient g₀ u₀}

/-- The vector K from (19) in rest-space components. -/
def photonDeflection (r : PhotonRestData k₀ W) (v : W) : W :=
  r.project k₀.acceleration + shearEndomorphism r.basis r.shear v +
    shearEndomorphism r.basis (rotationTwoForm r.orientation r.vorticity) v

/-- Raising the free slot in (1) and taking its spatial components. -/
theorem projected_threading_gradient (r : PhotonRestData k₀ W)
    (hsym : ∀ x y, g₀ x y = g₀ y x) (hunit : g₀ u₀ u₀ = -1) (y : V) :
    r.project (k₀.gradient y) =
      (-g₀ y u₀) • r.project k₀.acceleration + (k₀.expansion / 3) • r.project y +
      shearEndomorphism r.basis r.shear (r.project y) +
      shearEndomorphism r.basis (rotationTwoForm r.orientation r.vorticity) (r.project y) := by
  have hr (x z : V) : k₀.rotation x z = inner (𝕜 := ℝ) (r.project x)
      (shearEndomorphism r.basis (rotationTwoForm r.orientation r.vorticity) (r.project z)) :=
    (r.rotation_components x z).trans (rotation_action_inner _ _ _ _ _).symm
  have hgu : g₀ (k₀.gradient y) u₀ = 0 := by
    rw [hsym _ u₀, k₀.decomposition, k₀.acceleration_spatial, k₀.shear_spatial,
      hr, r.observer_zero, zero_inner, hunit, hsym u₀ y]
    ring
  have hAu : g₀ k₀.acceleration u₀ = 0 :=
    (hsym _ _).trans k₀.acceleration_spatial
  apply ext_inner_left ℝ
  intro w
  obtain ⟨x, rfl⟩ := r.onto w
  simp only [inner_add_right, real_inner_smul_right, r.pairing,
    shear_endomorphism_inner r.basis r.shear, ← hr, ← r.shear_components, hgu, hAu]
  rw [k₀.decomposition]
  ring

/-- The radial component of K. Rotation drops out only in this component. -/
theorem photon_deflection_radial (r : PhotonRestData k₀ W) (e : V)
    (he : g₀ e u₀ = 0) :
    inner (𝕜 := ℝ) (r.project e) (photonDeflection r (r.project e)) =
      g₀ e k₀.acceleration + k₀.shear e e := by
  simp only [photonDeflection, inner_add_right, r.pairing, he, zero_mul, add_zero,
    shear_endomorphism_inner r.basis r.shear, ← r.shear_components, rotation_action_tangent]

/-- Equation (18) along the same ray as (17). The ordinary component
derivative de is exhibited before adding the connection and projecting. -/
theorem photon_direction_rate
    {g : ℝ → V →L[ℝ] V →L[ℝ] ℝ} {dg : V →L[ℝ] V →L[ℝ] ℝ}
    {p u : ℝ → V} {dp du : V} {t : ℝ} (Γ : V →L[ℝ] V)
    (k : ThreadingGradient (g t) (u t)) (r : PhotonRestData k W)
    (hg : HasDerivAt g dg t) (hp : HasDerivAt p dp t) (hu : HasDerivAt u du t)
    (hcompat : ∀ x y, dg x y = g t (Γ x) y + g t x (Γ y))
    (hgeo : dp + Γ (p t) = 0) (hthread : du + Γ (u t) = k.gradient (p t))
    (hsym : ∀ x y, g t x y = g t y x) (hunit : g t (u t) (u t) = -1)
    (hnull : g t (p t) (p t) = 0) (hpos : 0 < photonEnergy (g t) (p t) (u t)) :
    let energy := fun s => photonEnergy (g s) (p s) (u s)
    let dir := fun s => photonDirection (energy s) (p s) (u s)
    let v := r.project (dir t)
    ∃ de, HasDerivAt dir de t ∧
      r.project (de + Γ (dir t)) = (-energy t) • screen v (photonDeflection r v) := by
  let energy := fun s => photonEnergy (g s) (p s) (u s)
  let E := energy t
  let e := photonDirection E (p t) (u t)
  let v := r.project e
  let Q := k.expansion / 3 + g t e k.acceleration + k.shear e e
  have hE : g t (p t) (u t) = -E := by simp [E, energy, photonEnergy]
  have hne : E ≠ 0 := hpos.ne'
  obtain ⟨hsplit, hrest, _⟩ := photon_direction_split (g t) (p t) (u t)
    hsym hunit hnull hpos hE
  have hP : r.project (p t) = E • v := by
    calc
      _ = r.project (E • (u t + e)) := congrArg r.project hsplit
      _ = _ := by simp [v, r.observer_zero]
  have hdE : HasDerivAt energy (-(E ^ 2) * Q) t :=
    photon_energy_rate Γ k hg hp hu hcompat hgeo hthread hsym hunit hnull hpos
  have hi : HasDerivAt (fun s => (energy s)⁻¹) Q t := by
    convert hdE.inv hne using 1
    change Q = -(-(E ^ 2) * Q) / E ^ 2
    field_simp [hne] <;> ring
  refine ⟨E⁻¹ • dp + Q • p t - du, (hi.smul hp).sub hu, ?_⟩
  have hcov : E⁻¹ • dp + Q • p t - du + Γ e = Q • p t - k.gradient (p t) := by
    have hdp : dp = -Γ (p t) := eq_neg_of_add_eq_zero_left hgeo
    rw [← hthread, hdp]
    simp only [e, photonDirection, map_sub, map_smul]
    module
  have hgrad : r.project (k.gradient (p t)) =
      E • (photonDeflection r v + (k.expansion / 3) • v) := by
    rw [projected_threading_gradient r hsym hunit, hP, hE, neg_neg]
    simp only [map_smul, photonDeflection]
    module
  have hr : inner (𝕜 := ℝ) v (photonDeflection r v) =
      g t e k.acceleration + k.shear e e := photon_deflection_radial r e hrest
  change r.project (E⁻¹ • dp + Q • p t - du + Γ e) = (-E) • screen v (photonDeflection r v)
  rw [hcov, map_sub, map_smul, hP, hgrad, screen, hr]
  dsimp only [Q]
  module

/-- For e=b₁ and ω=b₂, the rotation contribution to the rate has b₀-component
−E in a positive orthonormal basis. -/
theorem photon_rotation_rate_sign (o : Orientation ℝ W (Fin 3))
    (b : OrthonormalBasis (Fin 3) ℝ W) (hb : b.toBasis.orientation = o) (E : ℝ) :
    inner (𝕜 := ℝ) (b 0) ((-E) • screen (b 1)
      (shearEndomorphism b (rotationTwoForm o (b 2)) (b 1))) = -E := by
  rw [screen_of_tangent _ _ (rotation_action_tangent _ _ _ _),
    real_inner_smul_right, rotation_orientation_sign o b hb, mul_one]

end CMBLean
