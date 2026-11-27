import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-! Equation (17) in a local frame along the affinely parametrised photon ray.
The norm on the model vector space supplies the topology for differentiation.
The spacetime pairing is the separate real bilinear form `g`. -/

namespace CMBLean

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Measured photon energy for the signature (-,+,+,+). -/
def photonEnergy (g : V →L[ℝ] V →L[ℝ] ℝ) (p u : V) : ℝ := -g p u

/-- Spatial photon direction from its measured energy. -/
def photonDirection (E : ℝ) (p u : V) : V := E⁻¹ • p - u

/-- A positive-energy null vector splits into the unit threading and a unit rest direction. -/
theorem photon_direction_split (g : V →L[ℝ] V →L[ℝ] ℝ) (p u : V) {E : ℝ}
    (hsym : ∀ x y, g x y = g y x) (hu : g u u = -1) (hp : g p p = 0)
    (hEp : 0 < E) (hE : g p u = -E) :
    p = E • (u + photonDirection E p u) ∧
      g (photonDirection E p u) u = 0 ∧
      g (photonDirection E p u) (photonDirection E p u) = 1 := by
  have hsum : u + photonDirection E p u = E⁻¹ • p := by unfold photonDirection; abel
  have hup : g u p = -E := (hsym u p).trans hE
  refine ⟨?_, ?_, ?_⟩
  · rw [hsum, smul_smul, mul_inv_cancel₀ hEp.ne', one_smul]
  all_goals
    simp only [photonDirection, map_sub, map_smul, ContinuousLinearMap.sub_apply,
      ContinuousLinearMap.smul_apply, smul_eq_mul, hu, hp, hE, hup]
    field_simp [hEp.ne'] <;> ring

/-- Equation (1) tested on an arbitrary first slot x and derivative slot y.
The rotation form represents ε_abc ω^c. For the energy contraction only its
antisymmetry is used. The expansion is Θ, so its isotropic coefficient is Θ/3. -/
structure ThreadingGradient (g : V →L[ℝ] V →L[ℝ] ℝ) (u : V) where
  gradient : V →L[ℝ] V
  acceleration : V
  expansion : ℝ
  shear : V →L[ℝ] V →L[ℝ] ℝ
  rotation : V →L[ℝ] V →L[ℝ] ℝ
  acceleration_spatial : g u acceleration = 0
  shear_spatial : ∀ x, shear u x = 0
  shear_symm : ∀ x y, shear x y = shear y x
  rotation_skew : ∀ x y, rotation x y = -rotation y x
  decomposition : ∀ x y, g x (gradient y) =
    -(g x acceleration * g y u) +
    expansion / 3 * (g x y + g x u * g y u) + rotation x y + shear x y

/-- The null diagonal of the full threading gradient, including the skew term. -/
theorem photon_threading_contraction (g : V →L[ℝ] V →L[ℝ] ℝ) (p u e : V)
    (k : ThreadingGradient g u) {E : ℝ} (hE : g p u = -E)
    (hp : g p p = 0) (hsplit : p = E • (u + e)) :
    g p (k.gradient p) =
      E ^ 2 * (k.expansion / 3 + g e k.acceleration + k.shear e e) := by
  have hA : g p k.acceleration = E * g e k.acceleration := by
    rw [hsplit]
    simp [k.acceleration_spatial]
  have hsu : k.shear e u = 0 := (k.shear_symm e u).trans (k.shear_spatial e)
  have hs : k.shear p p = E ^ 2 * k.shear e e := by
    rw [hsplit]
    simp [k.shear_spatial, hsu, pow_two, mul_assoc]
  have hr : k.rotation p p = 0 := by linarith only [k.rotation_skew p p]
  rw [k.decomposition, hA, hE, hp, hr, hs]
  ring

/-- Along-ray metric product rule in a varying frame. Γ is the connection
matrix along the ray. The metric derivative is supplied on all pairs of
constant frame components, and the two vector fields have ordinary derivatives. -/
theorem ray_metric_pairing_derivative
    {g : ℝ → V →L[ℝ] V →L[ℝ] ℝ} {dg : V →L[ℝ] V →L[ℝ] ℝ}
    {p u : ℝ → V} {dp du : V} {t : ℝ} (Γ : V →L[ℝ] V)
    (hg : HasDerivAt g dg t) (hp : HasDerivAt p dp t) (hu : HasDerivAt u du t)
    (hcompat : ∀ x y, dg x y = g t (Γ x) y + g t x (Γ y)) :
    HasDerivAt (fun s => g s (p s) (u s))
      (g t (dp + Γ (p t)) (u t) + g t (p t) (du + Γ (u t))) t := by
  have h := (hg.clm_apply hp).clm_apply hu
  convert h using 1 <;>
    simp only [map_add, ContinuousLinearMap.add_apply, hcompat] <;> ring

/-- Equation (17) for the actual derivative of measured energy. All quantities
are evaluated along the same ray. Affine transport supplies ∇ₚp = 0 and the
threading derivative is ∇ₚu. The connection matrix may be nonzero. -/
theorem photon_energy_rate
    {g : ℝ → V →L[ℝ] V →L[ℝ] ℝ} {dg : V →L[ℝ] V →L[ℝ] ℝ}
    {p u : ℝ → V} {dp du : V} {t : ℝ} (Γ : V →L[ℝ] V)
    (k : ThreadingGradient (g t) (u t))
    (hg : HasDerivAt g dg t) (hp : HasDerivAt p dp t) (hu : HasDerivAt u du t)
    (hcompat : ∀ x y, dg x y = g t (Γ x) y + g t x (Γ y))
    (hgeo : dp + Γ (p t) = 0) (hthread : du + Γ (u t) = k.gradient (p t))
    (hsym : ∀ x y, g t x y = g t y x) (hunit : g t (u t) (u t) = -1)
    (hnull : g t (p t) (p t) = 0) (hpos : 0 < photonEnergy (g t) (p t) (u t)) :
    let E := photonEnergy (g t) (p t) (u t)
    let e := photonDirection E (p t) (u t)
    HasDerivAt (fun s => photonEnergy (g s) (p s) (u s))
      (-(E ^ 2) * (k.expansion / 3 + g t e k.acceleration + k.shear e e)) t := by
  let E := photonEnergy (g t) (p t) (u t)
  have hE : g t (p t) (u t) = -E := by simp [E, photonEnergy]
  have hsplit := photon_direction_split (g t) (p t) (u t) hsym hunit hnull hpos hE
  have hc := photon_threading_contraction (g t) (p t) (u t) _ k hE hnull hsplit.1
  have hd := (ray_metric_pairing_derivative Γ hg hp hu hcompat).neg
  rw [hgeo, hthread, map_zero, ContinuousLinearMap.zero_apply, zero_add, hc] at hd
  simpa only [photonEnergy, neg_mul] using hd

end CMBLean
