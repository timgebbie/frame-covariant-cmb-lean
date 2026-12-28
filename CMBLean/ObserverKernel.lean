import CMBLean.LineOfSight
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.Analysis.SpecialFunctions.Integrals

/-! Paper 1 v5 App. H, (H1)–(H2). Distances are nonnegative and the
source distance is positive. Only the efficiency has an observer value.
The potential kernel is used on (0,s], always with one fixed reference. -/

noncomputable section
namespace CMBLean
open MeasureTheory Set Filter Topology

def observerEfficiency (s r : ℝ) : ℝ := if r < s then (s-r)/s else 0

def observerKernel (s r : ℝ) : ℝ := r⁻¹ - s⁻¹

theorem observer_foreground {s r : ℝ} (hs : 0 < s) (hr : r ≤ s) :
    observerEfficiency s r = (s-r)/s ∧ observerEfficiency s r = 1-r/s := by
  have h : observerEfficiency s r = (s-r)/s := by
    rcases hr.eq_or_lt with h | h
    · subst r
      simp [observerEfficiency]
    · exact if_pos h
  exact ⟨h, by rw [h, sub_div, div_self hs.ne']⟩

theorem observer_endpoints {s : ℝ} (hs : 0 < s) :
    observerEfficiency s 0 = 1 ∧ ∀ r ≥ s, observerEfficiency s r = 0 := by
  refine ⟨by simpa using (observer_foreground hs hs.le).2, ?_⟩
  exact fun _ h => if_neg (not_lt.mpr h)

/-- Positive denominator exactly on the foreground. -/
theorem observer_positive_iff {s r : ℝ} (hs : 0 < s) :
    0 < observerEfficiency s r ↔ r < s := by
  constructor
  · intro hp
    by_contra h
    rw [(observer_endpoints hs).2 r (le_of_not_gt h)] at hp
    exact lt_irrefl _ hp
  · intro h
    rw [(observer_foreground hs h.le).1]
    exact div_pos (sub_pos.mpr h) hs

theorem observer_unit_bound {s r : ℝ} (hs : 0 < s) (hr : 0 ≤ r) :
    0 ≤ observerEfficiency s r ∧ observerEfficiency s r ≤ 1 := by
  rcases lt_or_ge r s with h | h
  · refine ⟨((observer_positive_iff hs).2 h).le, ?_⟩
    rw [(observer_foreground hs h.le).2]
    exact sub_le_self _ (div_nonneg hr hs.le)
  · rw [(observer_endpoints hs).2 r h]
    exact ⟨le_rfl, zero_le_one⟩

theorem observer_kernel_weight {s r : ℝ} (hs : 0 < s) (hr : 0 < r) (hrs : r ≤ s) :
    observerKernel s r = (s-r)/(s*r) ∧ observerKernel s r * r = observerEfficiency s r := by
  have hk : observerKernel s r = (s-r)/(s*r) := by
    unfold observerKernel
    field_simp
    <;> ring_nf <;> simp
  refine ⟨hk, ?_⟩
  rw [hk, (observer_foreground hs hrs).1]
  simpa only [smul_eq_mul, mul_one] using lens_potential_weight s r hr (1:ℝ)

/-- A nonzero constant field already prevents an absolute H1 integral. -/
theorem observer_constant_diverges {s c : ℝ} (hs : 0 < s) (hc : c ≠ 0) :
    ¬ IntegrableOn (fun r => observerKernel s r * c) (Ioc (0:ℝ) s) := by
  intro h
  have hk : IntegrableOn (observerKernel s) (Ioc (0:ℝ) s) := by
    simpa only [mul_assoc, mul_inv_cancel₀ hc, mul_one] using
      (show Integrable (fun r => observerKernel s r * c * c⁻¹)
        (volume.restrict (Ioc (0:ℝ) s)) from Integrable.mul_const h c⁻¹)
  have hi : IntervalIntegrable (fun r : ℝ => r⁻¹) volume 0 s := by
    have hj := (intervalIntegrable_iff_integrableOn_Ioc_of_le hs.le).2 hk
    simpa only [observerKernel, sub_add_cancel] using
      hj.add (intervalIntegrable_const (c := s⁻¹))
  simp [intervalIntegrable_inv_iff, hs.ne] at hi

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- U r is the spatial potential difference on the time slice at r. -/
def observerTerm (s : ℝ) (U : ℝ → X → ℝ) (ref x : X) (r : ℝ) : ℝ :=
  -observerKernel s r * (U r (r • x) - U r (r • ref))

def observerPotential (s : ℝ) (U : ℝ → X → ℝ) (ref x : X) : ℝ :=
  ∫ r in Ioc (0:ℝ) s, observerTerm s U ref x r

theorem observer_reference_zero (s : ℝ) (U : ℝ → X → ℝ) (ref : X) :
    observerPotential s U ref ref = 0 := by
  simp [observerPotential, observerTerm]

theorem observer_offset (s : ℝ) (U : ℝ → X → ℝ) (c : ℝ → ℝ) (ref x : X) :
    observerPotential s (fun r y => U r y + c r) ref x = observerPotential s U ref x := by
  simp only [observerPotential, observerTerm, add_sub_add_right_eq_sub]

/-- The spatial differential acquires the factor r before integration. -/
theorem observer_pointwise {s r : ℝ} (hs : 0 < s) (hr : r ∈ Ioc (0:ℝ) s)
    (U : ℝ → X → ℝ) (ref x : X) (D : X →L[ℝ] ℝ) (hd : HasFDerivAt (U r) D (r • x)) :
    HasFDerivAt (fun y => observerTerm s U ref y r) ((-observerEfficiency s r) • D) x := by
  have hx : HasFDerivAt (fun y : X => r • y) (r • ContinuousLinearMap.id ℝ X) x :=
    (hasFDerivAt_id (𝕜 := ℝ) x).const_smul r
  have h := ((hd.comp x hx).sub_const (U r (r • ref))).const_mul (-observerKernel s r)
  have he : (-observerKernel s r) • (D.comp (r • ContinuousLinearMap.id ℝ X)) =
      (-observerEfficiency s r) • D := by
    ext v
    simp only [ContinuousLinearMap.smul_apply, ContinuousLinearMap.comp_apply,
      ContinuousLinearMap.id_apply, map_smul, smul_smul, neg_mul,
      (observer_kernel_weight hs hr.1 hr.2).2]
  rw [he] at h
  exact h

/-- The same ball contains the reference and all directions varied in the proof.
The majorant bounds the spatial derivative before multiplying by the efficiency. -/
structure ObserverControl (s : ℝ) (U : ℝ → X → ℝ) (ref x : X)
    (D : ℝ → X → X →L[ℝ] ℝ) where
  radius : ℝ
  positive : 0 < radius
  reference : ref ∈ Metric.ball x radius
  bound : ℝ → ℝ
  integrable : IntegrableOn bound (Ioc (0:ℝ) s)
  meas : ∀ y ∈ Metric.ball x radius, AEStronglyMeasurable (observerTerm s U ref y)
    (volume.restrict (Ioc (0:ℝ) s))
  derivative_meas : AEStronglyMeasurable (fun r => (-observerEfficiency s r) • D r x)
    (volume.restrict (Ioc (0:ℝ) s))
  spatial : ∀ r ∈ Ioc (0:ℝ) s, ∀ y ∈ Metric.ball x radius,
    HasFDerivAt (U r) (D r y) (r • y)
  majorant : ∀ r ∈ Ioc (0:ℝ) s, ∀ y ∈ Metric.ball x radius, ‖D r y‖ ≤ bound r

variable {s : ℝ} {U : ℝ → X → ℝ} {ref x : X} {D : ℝ → X → X →L[ℝ] ℝ}

theorem observer_difference_bound (hs : 0 < s) (h : ObserverControl s U ref x D)
    {r : ℝ} (hr : r ∈ Ioc (0:ℝ) s) {y z : X}
    (hy : y ∈ Metric.ball x h.radius) (hz : z ∈ Metric.ball x h.radius) :
    ‖observerTerm s U ref y r - observerTerm s U ref z r‖ ≤ h.bound r * ‖y-z‖ := by
  have hw := observer_unit_bound hs hr.1.le
  have hd : ∀ a ∈ Metric.ball x h.radius,
      HasFDerivWithinAt (fun t => observerTerm s U ref t r)
        ((-observerEfficiency s r) • D r a) (Metric.ball x h.radius) a :=
    fun a ha => (observer_pointwise hs hr U ref a _ (h.spatial r hr a ha)).hasFDerivWithinAt
  have hb : ∀ a ∈ Metric.ball x h.radius, ‖(-observerEfficiency s r) • D r a‖ ≤ h.bound r := by
    intro a ha
    refine (norm_smul_le (-observerEfficiency s r) (D r a)).trans ?_
    rw [norm_neg, Real.norm_eq_abs, abs_of_nonneg hw.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) hw.2).trans (h.majorant r hr a ha)
  exact (convex_ball x h.radius).norm_image_sub_le_of_norm_hasFDerivWithin_le hd hb hz hy

/-- Absolute integrability follows by comparison with the reference on the same ball. -/
theorem observer_integrable (hs : 0 < s) (h : ObserverControl s U ref x D)
    {y : X} (hy : y ∈ Metric.ball x h.radius) :
    IntegrableOn (observerTerm s U ref y) (Ioc (0:ℝ) s) := by
  refine (Integrable.mul_const h.integrable ‖y-ref‖).mono' (h.meas y hy) ?_
  filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioc] with r hr
  have he : observerTerm s U ref ref r = 0 := by simp [observerTerm]
  simpa only [he, sub_zero] using observer_difference_bound hs h hr hy h.reference

/-- The full angular Fréchet derivative of the reference-subtracted H1 integral. -/
theorem observer_derivative (hs : 0 < s) (h : ObserverControl s U ref x D) :
    IntegrableOn (fun r => (-observerEfficiency s r) • D r x) (Ioc (0:ℝ) s) ∧
    HasFDerivAt (observerPotential s U ref)
      (∫ r in Ioc (0:ℝ) s, (-observerEfficiency s r) • D r x) x := by
  have hx := Metric.mem_ball_self (x := x) h.positive
  refine hasFDerivAt_integral_of_dominated_loc_of_lip' (F := observerTerm s U ref)
    h.positive h.meas (observer_integrable hs h hx) h.derivative_meas ?_ h.integrable ?_
  · filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioc] with r hr
    exact fun y hy => observer_difference_bound hs h hr hy hx
  · filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioc] with r hr
    exact observer_pointwise hs hr U ref x _ (h.spatial r hr x hx)

theorem observer_reference_independent (hs : 0 < s) (h : ObserverControl s U ref x D)
    {other : X} (g : ObserverControl s U other x D) :
    fderiv ℝ (observerPotential s U ref) x = fderiv ℝ (observerPotential s U other) x := by
  rw [(observer_derivative hs h).2.fderiv, (observer_derivative hs g).2.fderiv]

/-- Directional evaluation keeps the minus sign in H1. -/
theorem observer_direction (hs : 0 < s) (h : ObserverControl s U ref x D) (v : X) :
    fderiv ℝ (observerPotential s U ref) x v =
      -(∫ r in (0:ℝ)..s, ((s-r)/s) • (D r x v)) := by
  obtain ⟨hi, hd⟩ := observer_derivative hs h
  rw [hd.fderiv, ContinuousLinearMap.integral_apply hi, intervalIntegral.integral_of_le hs.le,
      ← integral_neg]
  apply integral_congr_ae
  filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioc] with r hr
  rw [ContinuousLinearMap.smul_apply, (observer_foreground hs hr.2).1, neg_smul]

/-- With a continuous projected force this is precisely the displacement
per unit source distance established in Programme I, T14. -/
theorem observer_displacement (hs : 0 < s) (h : ObserverControl s U ref x D)
    (v : X) (hc : ContinuousOn (fun r => D r x v) (Icc (0:ℝ) s)) :
    fderiv ℝ (observerPotential s U ref) x v =
      s⁻¹ • (∫ t in (0:ℝ)..s, rayDeflection (fun r => D r x v) t) := by
  rw [observer_direction hs h v, source_angular_efficiency s hs _ hc]

end CMBLean
