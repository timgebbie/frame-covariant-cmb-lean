import CMBLean.CurvaturePotential
import CMBLean.ConformalNormalisation
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Topology.Order.ProjIcc

noncomputable section
open MeasureTheory Set
namespace CMBLean

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Eq. (54) along any differentiable sky curve. At fixed x the endpoint
moves by -(s-r)v. The second slot is the intrinsic directional variation
when the curve lies on the unit sphere. -/
theorem emission_direction_chain (τ : V × V → ℝ) (x : V) (s r : ℝ)
    (e : ℝ → V) (v : V) (he : HasDerivAt e v 0)
    (D : V × V →L[ℝ] ℝ) (hτ : HasFDerivAt τ D (x - (s-r) • e 0, e 0)) :
    HasDerivAt (fun t => τ (x - (s-r) • e t, e t))
      (-(s-r) * D (v, 0) + D (0, v)) 0 := by
  have hp := ((he.const_smul (s-r)).const_sub x).prodMk he
  have h := hτ.comp_hasDerivAt 0 hp
  have hv : (-((s-r) • v), v) = (-(s-r)) • (v, (0 : V)) + ((0 : V), v) := by
    apply Prod.ext
    · change -((s-r) • v) = (-(s-r)) • v + 0
      rw [neg_smul, add_zero]
    · change v = (-(s-r)) • (0 : V) + v
      rw [smul_zero, zero_add]
  rw [hv, map_add, map_smul, smul_eq_mul] at h
  exact h

/-- Accumulated change of direction with the observer at zero. -/
def rayDeflection (F : ℝ → V) (x : ℝ) : V := -(∫ r in (0:ℝ)..x, F r)

@[simp]
theorem ray_deflection_zero (F : ℝ → V) : rayDeflection F 0 = 0 := by
  simp [rayDeflection]

variable [CompleteSpace V]

theorem ray_deflection_rate (F : ℝ → V) (hF : Continuous F) (x : ℝ) :
    HasDerivAt (rayDeflection F) (-F x) x := by
  exact (intervalIntegral.integral_hasDerivAt_right (hF.intervalIntegrable 0 x)
    hF.aestronglyMeasurable.stronglyMeasurableAtFilter hF.continuousAt).neg

private theorem ray_cont (F : ℝ → V) (hF : Continuous F) :
    Continuous (rayDeflection F) :=
  continuous_iff_continuousAt.mpr fun x => (ray_deflection_rate F hF x).continuousAt

/-- Eq. (68). The angular derivative is a covector. Its pairing at the
source has a minus sign, and its pairing at the observer vanishes. -/
theorem ray_emitter_term (F : ℝ → V) (hF : Continuous F) (s : ℝ)
    (G dG : ℝ → V →L[ℝ] ℝ) (hG : ∀ x, HasDerivAt G (dG x) x)
    (hdG : Continuous dG) :
    (∫ r in (0:ℝ)..s, G r (F r)) =
      -(G s (rayDeflection F s)) + ∫ r in (0:ℝ)..s, dG r (rayDeflection F r) := by
  have cG : Continuous G := continuous_iff_continuousAt.mpr fun x => (hG x).continuousAt
  have hd (x : ℝ) : HasDerivAt (fun r => G r (rayDeflection F r))
      (dG x (rayDeflection F x) - G x (F x)) x := by
    simpa only [map_neg, sub_eq_add_neg] using (hG x).clm_apply (ray_deflection_rate F hF x)
  have hi : IntervalIntegrable (fun r => dG r (rayDeflection F r)) volume 0 s :=
    (hdG.clm_apply (ray_cont F hF)).intervalIntegrable 0 s
  have hj : IntervalIntegrable (fun r => G r (F r)) volume 0 s :=
    (cG.clm_apply hF).intervalIntegrable 0 s
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hd x) (hi.sub hj)
  rw [intervalIntegral.integral_sub hi hj, ray_deflection_zero, map_zero, sub_zero] at h
  linarith

private theorem displacement_cont (F : ℝ → V) (hF : Continuous F) (s : ℝ) :
    (∫ x in (0:ℝ)..s, rayDeflection F x) = -(∫ r in (0:ℝ)..s, (s-r) • F r) := by
  have hd (x : ℝ) : HasDerivAt (fun r => (s-r) • rayDeflection F r)
      (-((s-x) • F x) - rayDeflection F x) x := by
    simpa only [id_eq, smul_neg, neg_smul, one_smul, sub_eq_add_neg] using
      ((hasDerivAt_id x).const_sub s).smul (ray_deflection_rate F hF x)
  have cw : Continuous (fun r => (s-r) • F r) :=
    (continuous_const.sub continuous_id).smul hF
  have hi : IntervalIntegrable (fun r => -((s-r) • F r)) volume 0 s :=
    cw.neg.intervalIntegrable 0 s
  have hj : IntervalIntegrable (rayDeflection F) volume 0 s :=
    (ray_cont F hF).intervalIntegrable 0 s
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hd x) (hi.sub hj)
  rw [intervalIntegral.integral_sub hi hj, intervalIntegral.integral_neg, sub_self,
    zero_smul, ray_deflection_zero, smul_zero, sub_zero] at h
  exact (sub_eq_zero.mp h).symm

/-- Eq. (69) requires continuity only between observer and source.
Clamp the continuation outside that interval and remove it from both integrals. -/
theorem source_displacement (s : ℝ) (hs : 0 < s) (F : ℝ → V)
    (hF : ContinuousOn F (Icc 0 s)) :
    (∫ x in (0:ℝ)..s, rayDeflection F x) = -(∫ r in (0:ℝ)..s, (s-r) • F r) := by
  let f := IccExtend hs.le ((Icc 0 s).restrict F)
  have cf : Continuous f := continuous_IccExtend_iff.mpr (continuousOn_iff_continuous_restrict.mp hF)
  have he (x : ℝ) (hx : x ∈ Icc 0 s) : f x = F x := by
    unfold f
    rw [IccExtend_of_mem hs.le _ hx]
    rfl
  have hd : EqOn (rayDeflection F) (rayDeflection f) (uIcc 0 s) := by
    rw [uIcc_of_le hs.le]
    intro x hx
    unfold rayDeflection
    apply congrArg Neg.neg
    apply intervalIntegral.integral_congr
    rw [uIcc_of_le hx.1]
    intro y hy
    exact (he y ⟨hy.1, hy.2.trans hx.2⟩).symm
  rw [intervalIntegral.integral_congr hd, displacement_cont f cf s]
  apply congrArg Neg.neg
  apply intervalIntegral.integral_congr
  rw [uIcc_of_le hs.le]
  intro r hr
  exact congrArg (fun y : V => (s-r) • y) (he r hr)

/-- Eq. (55) for the primary emitter. X and B are respectively the
position and intrinsic direction differentials at the emission event. -/
theorem primary_emission_integral (s : ℝ) (F : ℝ → V) (hF : Continuous F)
    (X B : V →L[ℝ] ℝ) :
    (∫ r in (0:ℝ)..s, -(s-r) * X (F r) + B (F r)) =
      X (∫ r in (0:ℝ)..s, rayDeflection F r) - B (rayDeflection F s) := by
  have cw : Continuous (fun r => (s-r) • F r) :=
    (continuous_const.sub continuous_id).smul hF
  have hv : (fun r => -(s-r) * X (F r) + B (F r)) =
      (fun r => -X ((s-r) • F r) + B (F r)) := by
    funext r
    rw [map_smul, smul_eq_mul, neg_mul]
  have hi : IntervalIntegrable (fun r => -X ((s-r) • F r)) volume 0 s :=
    (X.continuous.comp cw).neg.intervalIntegrable 0 s
  have hj : IntervalIntegrable (fun r => B (F r)) volume 0 s :=
    (B.continuous.comp hF).intervalIntegrable 0 s
  rw [hv, intervalIntegral.integral_add hi hj, intervalIntegral.integral_neg,
    X.intervalIntegral_comp_comm (cw.intervalIntegrable 0 s),
    B.intervalIntegral_comp_comm (hF.intervalIntegrable 0 s), displacement_cont F hF s]
  simp [rayDeflection, map_neg, sub_eq_add_neg]

/-- Eqs. (55)–(56) at Born order. The transverse derivative is linear on
the retained potential space. The spatial contribution has the opposite
sign to aK. Recover the curvature potential using T13 on its stated domain. -/
theorem scalar_born_displacement {P : Type*} [AddCommGroup P] [Module ℝ P]
    (s : ℝ) (hs : 0 < s) (a : ℝ → ℝ) (K : ℝ → V) (grad : ℝ → P →ₗ[ℝ] V)
    (A C H : P) (L : P →ₗ[ℝ] RestMatrix) (S : Set P) (hi : Set.InjOn L S)
    (hc : C ∈ S) (hh : H ∈ S) (R E πstress : RestMatrix)
    (h63 : R = -L C) (h64 : E + (1/2 : ℝ) • πstress = -L H)
    (h66 : R = E + (1/2 : ℝ) • πstress)
    (ha : ∀ r, a r • K r = grad r A)
    (hg : ContinuousOn (fun r => grad r (A-H)) (Icc 0 s)) :
    (∫ x in (0:ℝ)..s, rayDeflection (fun r => a r • K r - grad r C) x) =
      -(∫ r in (0:ℝ)..s, (s-r) • grad r (A-H)) := by
  have hCH := curvature_potential_on_domain L S hi C H hc hh R E πstress h63 h64 h66
  have hf : (fun r => a r • K r - grad r C) = (fun r => grad r (A-H)) := by
    funext r
    rw [ha, hCH, map_sub]
  rw [hf]
  exact source_displacement s hs _ hg

/-- Divide the physical displacement by this source's distance. -/
theorem source_angular_efficiency (s : ℝ) (hs : 0 < s) (F : ℝ → V)
    (hF : ContinuousOn F (Icc 0 s)) :
    s⁻¹ • (∫ x in (0:ℝ)..s, rayDeflection F x) =
      -(∫ r in (0:ℝ)..s, ((s-r)/s) • F r) := by
  rw [source_displacement s hs F hF, smul_neg, ← intervalIntegral.integral_smul]
  apply congrArg Neg.neg
  apply intervalIntegral.integral_congr
  intro r _
  simp only [smul_smul, div_eq_mul_inv, mul_comm s⁻¹]

omit [CompleteSpace V] in
/-- Eq. (87) off the observer. The angular gradient contributes a factor r. -/
theorem lens_potential_weight (s r : ℝ) (hr : 0 < r) (g : V) :
    ((s-r)/(s*r)) • (r • g) = ((s-r)/s) • g := by
  rw [smul_smul]
  have h : (s-r)/(s*r)*r = (s-r)/s := by
    simp only [div_eq_mul_inv, mul_inv_rev]
    calc
      _ = (s-r) * s⁻¹ * (r⁻¹*r) := by ring
      _ = _ := by rw [inv_mul_cancel₀ hr.ne', mul_one]
  rw [h]

/-- Distributed sources. The density includes the source weight.
The integrability hypothesis is on the entire zero-extended triangle. -/
theorem distributed_source_swap (S : ℝ) (w : ℝ → ℝ) (F : ℝ → ℝ → V)
    (h : Integrable (fun p : ℝ × ℝ =>
      if 0 < p.2 ∧ p.2 ≤ p.1 ∧ p.1 ≤ S then
        (w p.1 * ((p.1-p.2)/p.1)) • F p.1 p.2 else 0)
      ((volume : Measure ℝ).prod (volume : Measure ℝ))) :
    (∫ s : ℝ, ∫ r : ℝ, if 0 < r ∧ r ≤ s ∧ s ≤ S then
      (w s * ((s-r)/s)) • F s r else 0) =
    ∫ r : ℝ, ∫ s : ℝ, if 0 < r ∧ r ≤ s ∧ s ≤ S then
      (w s * ((s-r)/s)) • F s r else 0 := by
  exact integral_integral_swap (f := fun s r : ℝ => if 0 < r ∧ r ≤ s ∧ s ≤ S then
    (w s * ((s-r)/s)) • F s r else 0) h

omit [CompleteSpace V] in
/-- Pull back the scalar potential integrand along the angular curve at a
fixed positive lens distance. This is a pointwise derivative, with no
interchange of the observer limit and an integral. -/
theorem lens_potential_direction (s r : ℝ) (hr : 0 < r)
    (U : V → ℝ) (D : V →L[ℝ] ℝ) (θ : ℝ → V) (v : V)
    (hθ : HasDerivAt θ v 0) (hU : HasFDerivAt U D (r • θ 0)) :
    HasDerivAt (fun t => -((s-r)/(s*r)) * U (r • θ t))
      (-((s-r)/s) * D v) 0 := by
  have h := (hU.comp_hasDerivAt 0 (hθ.const_smul r)).const_mul (-((s-r)/(s*r)))
  have hw := lens_potential_weight s r hr (D v)
  simp only [smul_eq_mul] at hw
  simpa only [Function.comp_apply, map_smul, smul_eq_mul, neg_mul, hw] using h

/-- Apply the conformal first variation from T12 to the angular operator
on one rank. The acceleration acts on the right and the spatial connection
on the left of the ray equation. -/
theorem born_screen_force {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℝ W]
    {n : ℕ} (P : RestSpaceForm W n) (φ a : ℝ) (e K gA gC : W)
    (hK : a • K = screen e gA) :
    HasDerivAt (fun ε : ℝ =>
      ε * fderiv ℝ (diagonal P) e (a • K) -
      fderiv ℝ (diagonal (Real.exp ((n:ℝ)*(ε*φ)) • P)) (Real.exp (-(ε*φ)) • e)
        (sectionScreen (ε*φ) e (ε • gC)))
      (fderiv ℝ (diagonal P) e (screen e gA - screen e gC)) 0 := by
  rw [hK, map_sub]
  simpa only [one_mul, id_eq] using
    (((hasDerivAt_id (0:ℝ)).mul_const (fderiv ℝ (diagonal P) e (screen e gA))).sub
      (conformal_screen_first_order P φ e gC))

end CMBLean
