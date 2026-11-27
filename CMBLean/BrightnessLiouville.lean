import CMBLean.PhotonDirectionRate
import CMBLean.BolometricEnergy
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

noncomputable section
namespace CMBLean
open MeasureTheory Filter Set Topology

variable {X V W : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
  [NormedAddCommGroup V] [NormedSpace ℝ V]
  [NormedAddCommGroup W] [InnerProductSpace ℝ W] [Fact (Module.finrank ℝ W = 3)]

/-- Component data for an affine ray at parameter zero. Distinct positive energies
in the brightness integral may use distinct affine parametrisations. -/
structure BrightnessRay (V : Type*) [NormedAddCommGroup V] [NormedSpace ℝ V] where
  metric : ℝ → V →L[ℝ] V →L[ℝ] ℝ
  p : ℝ → V
  u : ℝ → V
  dg : V →L[ℝ] V →L[ℝ] ℝ
  dp : V
  du : V
  connection : V →L[ℝ] V
  metric_deriv : HasDerivAt metric dg 0
  momentum_deriv : HasDerivAt p dp 0
  observer_deriv : HasDerivAt u du 0
  compatible : ∀ x y, dg x y = metric 0 (connection x) y + metric 0 x (connection y)
  affine : dp + connection (p 0) = 0
  null : metric 0 (p 0) (p 0) = 0

def BrightnessRay.energy (j : BrightnessRay V) (s : ℝ) :=
  photonEnergy (j.metric s) (j.p s) (j.u s)

def BrightnessRay.dir (j : BrightnessRay V) (s : ℝ) :=
  photonDirection (j.energy s) (j.p s) (j.u s)

/-- All rays in the energy integral represent the same event, observer and direction. -/
structure BrightnessRay.AtEvent (j : BrightnessRay V)
    {g : V →L[ℝ] V →L[ℝ] ℝ} {u : V} (k : ThreadingGradient g u) (e : V) (a : ℝ) : Prop where
  metric_eq : j.metric 0 = g
  observer_eq : j.u 0 = u
  energy_eq : j.energy 0 = a
  direction_eq : j.dir 0 = e
  threading : j.du + j.connection (j.u 0) = k.gradient (j.p 0)

/-- Affine streaming, redshift and angular velocities on a single positive-energy fibre. -/
theorem brightness_ray_velocities {g : V →L[ℝ] V →L[ℝ] ℝ} {u e : V} {a : ℝ}
    (k : ThreadingGradient g u) (r : PhotonRestData k W) (j : BrightnessRay V)
    (atEvent : j.AtEvent k e a) (ha : 0 < a) (hsym : ∀ x y, g x y = g y x)
    (hunit : g u u = -1) :
    j.p 0 = a • (u + e) ∧
    HasDerivAt j.energy (-(a ^ 2) * (k.expansion / 3 + g e k.acceleration + k.shear e e)) 0 ∧
    r.project (deriv j.dir 0 + j.connection (j.dir 0)) =
      (-a) • screen (r.project e) (photonDeflection r (r.project e)) := by
  obtain ⟨hm, hu, hE, he, ht⟩ := atEvent
  subst g
  subst u
  subst a
  subst e
  have hmE : j.metric 0 (j.p 0) (j.u 0) = -(j.energy 0) := by simp [BrightnessRay.energy, photonEnergy]
  have hs := photon_direction_split (j.metric 0) (j.p 0) (j.u 0) hsym hunit j.null ha hmE
  have henergy := photon_energy_rate j.connection k j.metric_deriv j.momentum_deriv
    j.observer_deriv j.compatible j.affine ht hsym hunit j.null ha
  obtain ⟨de, hd, hv⟩ := photon_direction_rate j.connection k r j.metric_deriv j.momentum_deriv
    j.observer_deriv j.compatible j.affine ht hsym hunit j.null ha
  refine ⟨hs.1, henergy, ?_⟩
  change HasDerivAt j.dir de 0 at hd
  rw [hd.deriv]
  exact hv

/-- Bolometric directional brightness on a local event/direction chart. -/
def rayBrightness (F : X × ℝ → ℝ) (z : X) : ℝ :=
  ∫ a in Ioi (0 : ℝ), a ^ 3 * F (z, a)

/-- An integrable local Lipschitz bound in chart variables for the weighted distribution. -/
structure BrightnessDomination (F : X × ℝ → ℝ) (z : X) (D : ℝ → X →L[ℝ] ℝ) where
  radius : ℝ
  positive : 0 < radius
  bound : ℝ → ℝ
  bound_int : IntegrableOn bound (Ioi 0)
  meas : ∀ᶠ x in 𝓝 z, AEStronglyMeasurable (fun a => a ^ 3 * F (x,a)) (volume.restrict (Ioi 0))
  moment : IntegrableOn (fun a => a ^ 3 * F (z,a)) (Ioi 0)
  derivative_meas : AEStronglyMeasurable (fun a => a ^ 3 • D a) (volume.restrict (Ioi 0))
  lip : ∀ᵐ a ∂(volume.restrict (Ioi (0 : ℝ))), LipschitzOnWith (Real.nnabs (bound a))
    (fun x => a ^ 3 * F (x,a)) (Metric.ball z radius)

/-- One differentiation theorem covers all horizontal and angular chart velocities. -/
theorem ray_brightness_derivative {F : X × ℝ → ℝ} {z : X} {D : ℝ → X →L[ℝ] ℝ}
    (dom : BrightnessDomination F z D)
    (hd : ∀ a ∈ Ioi (0 : ℝ), HasFDerivAt (fun x => F (x,a)) (D a) z) :
    IntegrableOn (fun a => a ^ 3 • D a) (Ioi (0 : ℝ)) ∧
    HasFDerivAt (rayBrightness F) (∫ a in Ioi (0 : ℝ), a ^ 3 • D a) z := by
  apply hasFDerivAt_integral_of_dominated_loc_of_lip dom.positive dom.meas dom.moment
    dom.derivative_meas dom.lip dom.bound_int
  filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioi] with a ha
  exact (hd a ha).const_mul (a ^ 3)

/-- Brightness equation (20). The supplied microscopic collision law is the derivative
of f along an affine phase-space curve. The chart tangent identifies horizontal lift
and angular velocity at the event. No divided or integrated transport equation is assumed. -/
theorem brightness_liouville {g : V →L[ℝ] V →L[ℝ] ℝ} {u e : V}
    (k : ThreadingGradient g u) (r : PhotonRestData k W) (h : V →L[ℝ] X) (v : W →L[ℝ] X)
    (hsym : ∀ x y, g x y = g y x) (hunit : g u u = -1)
    (F : X × ℝ → ℝ) (z : X) (D : ℝ → X →L[ℝ] ℝ) (dE C : ℝ → ℝ)
    (dom : BrightnessDomination F z D)
    (hfull : ∀ a ∈ Ioi (0 : ℝ), HasFDerivAt F
      ((D a).coprod (dE a • ContinuousLinearMap.id ℝ ℝ)) (z,a))
    (h₄ : IntegrableOn (fun a => a ^ 4 * dE a) (Ioi (0 : ℝ)))
    (hzero : Tendsto (fun a => a ^ 4 * F (z,a)) (𝓝[>] 0) (𝓝 0))
    (hinfty : Tendsto (fun a => a ^ 4 * F (z,a)) atTop (𝓝 0))
    (hc : IntegrableOn (fun a => a ^ 2 * C a) (Ioi (0 : ℝ)))
    (ray : ℝ → BrightnessRay V) (atEvent : ∀ a ∈ Ioi (0 : ℝ), (ray a).AtEvent k e a)
    (path : ℝ → ℝ → X) (hz : ∀ a ∈ Ioi (0 : ℝ), path a 0 = z)
    (hpath : ∀ a ∈ Ioi (0 : ℝ), HasDerivAt (path a)
      (h ((ray a).p 0) + v (r.project (deriv (ray a).dir 0 + (ray a).connection ((ray a).dir 0)))) 0)
    (transport : ∀ a ∈ Ioi (0 : ℝ),
      HasDerivAt (fun s => F (path a s, (ray a).energy s)) (C a) 0) :
    let Q := k.expansion / 3 + g e k.acceleration + k.shear e e
    let Kperp := screen (r.project e) (photonDeflection r (r.project e))
    let B := fderiv ℝ (rayBrightness F) z
    B (h u) + B (h e) = -4 * Q * rayBrightness F z + B (v Kperp) +
      ∫ a in Ioi (0 : ℝ), a ^ 2 * C a := by
  let Q := k.expansion / 3 + g e k.acceleration + k.shear e e
  let K := screen (r.project e) (photonDeflection r (r.project e))
  let w := h u + h e - v K
  have hx (a : ℝ) (ha : a ∈ Ioi (0 : ℝ)) : HasFDerivAt (fun x => F (x,a)) (D a) z := by
    have hp := (hasFDerivAt_id z).prodMk (hasFDerivAt_const a z (𝕜 := ℝ))
    convert (hfull a ha).comp z hp using 1
    ext b
    simp
  obtain ⟨hInt, hB⟩ := ray_brightness_derivative dom hx
  have hd (a : ℝ) (ha : a ∈ Ioi (0 : ℝ)) : HasDerivAt (fun b => F (z,b)) (dE a) a := by
    have hp := (hasDerivAt_const a z).prodMk (hasDerivAt_id a)
    simpa using (hfull a ha).comp_hasDerivAt a hp
  have hIBP := bolometric_energy_Ioi hd dom.moment h₄ hzero hinfty
  have hpoint (a : ℝ) (ha : a ∈ Ioi (0 : ℝ)) :
      a ^ 3 * D a w = Q * (a ^ 4 * dE a) + a ^ 2 * C a := by
    obtain ⟨hp, henergy, hdir⟩ := brightness_ray_velocities k r (ray a) (atEvent a ha) ha hsym hunit
    have htotal : HasFDerivAt F ((D a).coprod (dE a • ContinuousLinearMap.id ℝ ℝ))
        (path a 0, (ray a).energy 0) := by
      rw [hz a ha, (atEvent a ha).energy_eq]
      exact hfull a ha
    have hj := (hpath a ha).prodMk henergy
    have hchain := (htotal.comp_hasDerivAt 0 hj).unique (transport a ha)
    change ((D a).coprod (dE a • ContinuousLinearMap.id ℝ ℝ))
      (h ((ray a).p 0) + v (r.project (deriv (ray a).dir 0 + (ray a).connection ((ray a).dir 0))),
       -(a ^ 2) * Q) = C a at hchain
    rw [hp, hdir] at hchain
    simp [K, map_smul, map_add, smul_eq_mul] at hchain
    simp only [w, map_sub, map_add]
    dsimp only [K, Q] at hchain ⊢
    linear_combination a ^ 2 * hchain
  have hEq : (∫ a in Ioi (0 : ℝ), a ^ 3 * D a w) =
      ∫ a in Ioi (0 : ℝ), Q * (a ^ 4 * dE a) + a ^ 2 * C a := by
    apply integral_congr_ae
    filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioi] with a ha
    exact hpoint a ha
  rw [integral_add (Integrable.const_mul h₄ Q) hc, integral_const_mul, hIBP] at hEq
  have hEval := ContinuousLinearMap.integral_apply hInt w
  change (∫ a in Ioi (0 : ℝ), a ^ 3 • D a) w =
    ∫ a in Ioi (0 : ℝ), a ^ 3 * D a w at hEval
  let B := fderiv ℝ (rayBrightness F) z
  have balance := hEval.trans hEq
  rw [← hB.fderiv] at balance
  simp only [w, map_add, map_sub] at balance
  change B (h u) + B (h e) - B (v K) =
    Q * (-4 * rayBrightness F z) + ∫ a in Ioi (0 : ℝ), a ^ 2 * C a at balance
  change B (h u) + B (h e) =
    -4 * Q * rayBrightness F z + B (v K) + ∫ a in Ioi (0 : ℝ), a ^ 2 * C a
  linear_combination balance

end CMBLean
