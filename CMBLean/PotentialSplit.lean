import CMBLean.ObserverKernel
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-! Paper 1 v5 (manuscript v1.2.5), App. H, (H1) and (H4).
Compare b minus s at fixed angle. Remove a common radial cutoff only
after cancellation. A fixed reference direction gives a second identity. -/

noncomputable section
namespace CMBLean
open MeasureTheory Set Filter Topology

def potentialTerm (d : ℝ) (F : ℝ → ℝ) (r : ℝ) : ℝ := -observerKernel d r * F r

def cutoffPotential (d : ℝ) (F : ℝ → ℝ) (a : ℝ) : ℝ := ∫ r in a..d, potentialTerm d F r

def potentialSplit (s b : ℝ) (F : ℝ → ℝ) : ℝ :=
  -(s⁻¹ - b⁻¹) * (∫ r in (0:ℝ)..s, F r) - ∫ r in s..b, observerKernel b r * F r

variable {a s b : ℝ} {F G : ℝ → ℝ}

theorem potential_cancellation (s b : ℝ) (F : ℝ → ℝ) (r : ℝ) :
    potentialTerm b F r - potentialTerm s F r = -(s⁻¹ - b⁻¹) * F r := by
  unfold potentialTerm observerKernel
  ring

theorem potential_weight_integrable (ha : 0 < a) (hab : a ≤ b)
    (hF : IntervalIntegrable F volume a b) :
    IntervalIntegrable (fun r => observerKernel b r * F r) volume a b := by
  apply hF.continuousOn_mul
  rw [uIcc_of_le hab]
  exact (continuousOn_id.inv₀ (fun r hr => (ha.trans_le hr.1).ne')).sub continuousOn_const

theorem potential_term_integrable (ha : 0 < a) (hab : a ≤ b)
    (hF : IntervalIntegrable F volume a b) : IntervalIntegrable (potentialTerm b F) volume a b := by
  have he : potentialTerm b F = -(fun r => observerKernel b r * F r) := by
    funext r
    exact neg_mul (observerKernel b r) (F r)
  rw [he]
  exact (potential_weight_integrable ha hab hF).neg

/-- Also applies at a = 0 when both weighted differences are integrable. -/
theorem potential_split_integrable (has : a ≤ s) (hsb : s ≤ b)
    (hb : IntervalIntegrable (potentialTerm b F) volume a b)
    (hs : IntervalIntegrable (potentialTerm s F) volume a s) :
    cutoffPotential b F a - cutoffPotential s F a =
      -(s⁻¹ - b⁻¹) * (∫ r in a..s, F r) - ∫ r in s..b, observerKernel b r * F r := by
  have h₁ : IntervalIntegrable (potentialTerm b F) volume a s :=
    hb.mono (by rw [uIcc_of_le has, uIcc_of_le (has.trans hsb)]
                exact Icc_subset_Icc le_rfl hsb) le_rfl
  have h₂ : IntervalIntegrable (potentialTerm b F) volume s b :=
    hb.mono (by rw [uIcc_of_le hsb, uIcc_of_le (has.trans hsb)]
                exact Icc_subset_Icc has le_rfl) le_rfl
  unfold cutoffPotential
  rw [← intervalIntegral.integral_add_adjacent_intervals h₁ h₂, add_sub_right_comm,
    ← intervalIntegral.integral_sub h₁ hs]
  simp only [potential_cancellation, intervalIntegral.integral_const_mul]
  simp only [potentialTerm,
    neg_mul, intervalIntegral.integral_neg, sub_eq_add_neg]

theorem potential_split_cutoff (ha : 0 < a) (has : a ≤ s) (hsb : s ≤ b)
    (hF : IntervalIntegrable F volume 0 b) :
    cutoffPotential b F a - cutoffPotential s F a =
      -(s⁻¹ - b⁻¹) * (∫ r in a..s, F r) - ∫ r in s..b, observerKernel b r * F r := by
  have hab := has.trans hsb
  have hb := ha.le.trans hab
  apply potential_split_integrable has hsb
  · exact potential_term_integrable ha hab (hF.mono (by
      rw [uIcc_of_le hab, uIcc_of_le hb]
      exact Icc_subset_Icc ha.le le_rfl) le_rfl)
  · exact potential_term_integrable ha has (hF.mono (by
      rw [uIcc_of_le has, uIcc_of_le hb]
      exact Icc_subset_Icc ha.le hsb) le_rfl)

/-- H4 needs only an integrable radial profile. Neither absolute H1 integral is assumed. -/
theorem potential_split_limit (hs : 0 < s) (hsb : s ≤ b)
    (hF : IntervalIntegrable F volume 0 b) :
    Tendsto (fun a => cutoffPotential b F a - cutoffPotential s F a)
      (𝓝[>] 0) (𝓝 (potentialSplit s b F)) := by
  have hi : IntegrableOn F (uIcc 0 s) := by
    rw [uIcc_of_le hs.le]
    exact ((intervalIntegrable_iff_integrableOn_Icc_of_le (hs.le.trans hsb)).1 hF).mono_set
      (Icc_subset_Icc le_rfl hsb)
  have hc := intervalIntegral.continuousOn_primitive_interval_left hi
  rw [uIcc_of_le hs.le] at hc
  have ht : Tendsto (fun a => ∫ r in a..s, F r) (𝓝[>] 0) (𝓝 (∫ r in (0:ℝ)..s, F r)) := by
    apply (hc 0 ⟨le_rfl, hs.le⟩).tendsto.mono_left
    exact le_inf nhdsWithin_le_nhds (le_principal_iff.mpr
      (mem_of_superset (Ioo_mem_nhdsGT hs) Ioo_subset_Icc_self))
  apply ((ht.const_mul (-(s⁻¹ - b⁻¹))).sub
    (tendsto_const_nhds (x := ∫ r in s..b, observerKernel b r * F r))).congr'
  filter_upwards [Ioo_mem_nhdsGT hs] with a ha
  exact (potential_split_cutoff ha.1 ha.2.le hsb hF).symm

theorem potential_split_sub (hs : 0 < s) (hsb : s ≤ b)
    (hF : IntervalIntegrable F volume 0 b) (hG : IntervalIntegrable G volume 0 b) :
    potentialSplit s b (fun r => F r - G r) = potentialSplit s b F - potentialSplit s b G := by
  have h₁ : ∀ {f : ℝ → ℝ}, IntervalIntegrable f volume 0 b → IntervalIntegrable f volume 0 s :=
    fun h => h.mono (by rw [uIcc_of_le hs.le, uIcc_of_le (hs.le.trans hsb)]
                        exact Icc_subset_Icc le_rfl hsb) le_rfl
  have h₂ : ∀ {f : ℝ → ℝ}, IntervalIntegrable f volume 0 b →
      IntervalIntegrable (fun r => observerKernel b r * f r) volume s b :=
    fun h => potential_weight_integrable hs hsb (h.mono (by
      rw [uIcc_of_le hsb, uIcc_of_le (hs.le.trans hsb)]
      exact Icc_subset_Icc hs.le le_rfl) le_rfl)
  unfold potentialSplit
  simp only [mul_sub, intervalIntegral.integral_sub (h₁ hF) (h₁ hG),
    intervalIntegral.integral_sub (h₂ hF) (h₂ hG)]
  ring

theorem potential_split_coincident (s : ℝ) (F : ℝ → ℝ) : potentialSplit s s F = 0 := by
  simp [potentialSplit]

theorem potential_split_tail_only (hs : 0 < s) (h : ∀ r ∈ Icc (0:ℝ) s, F r = 0) :
    potentialSplit s b F = -(∫ r in s..b, observerKernel b r * F r) := by
  have hz : (∫ r in (0:ℝ)..s, F r) = ∫ _ in (0:ℝ)..s, (0:ℝ) := by
    apply intervalIntegral.integral_congr
    rw [uIcc_of_le hs.le]
    exact h
  simp [potentialSplit, hz]

theorem potential_split_foreground_only (hsb : s ≤ b) (h : ∀ r ∈ Icc s b, F r = 0) :
    potentialSplit s b F = -(s⁻¹ - b⁻¹) * (∫ r in (0:ℝ)..s, F r) := by
  have hz : (∫ r in s..b, observerKernel b r * F r) = ∫ _ in s..b, (0:ℝ) := by
    apply intervalIntegral.integral_congr
    rw [uIcc_of_le hsb]
    intro r hr
    exact mul_eq_zero_of_right _ (h r hr)
  simp [potentialSplit, hz]

theorem potential_split_constant (hs : 0 < s) (hsb : s ≤ b) (c : ℝ) :
    potentialSplit s b (fun _ => c) = -c * Real.log (b / s) := by
  have hb := hs.trans_le hsb
  have hi : IntervalIntegrable (fun r : ℝ => r⁻¹) volume s b :=
    (show ContinuousOn (fun r : ℝ => r⁻¹) (uIcc s b) by
      rw [uIcc_of_le hsb]
      exact continuousOn_id.inv₀ (fun r hr => (hs.trans_le hr.1).ne')).intervalIntegrable
  unfold potentialSplit
  rw [intervalIntegral.integral_mul_const]
  unfold observerKernel
  rw [intervalIntegral.integral_sub hi (intervalIntegrable_const (c := b⁻¹)),
    integral_inv_of_pos hs hb, intervalIntegral.integral_const, intervalIntegral.integral_const]
  simp only [smul_eq_mul, sub_zero]
  field_simp
  ring

theorem potential_constant_limit (hs : 0 < s) (hsb : s ≤ b) (c : ℝ) :
    Tendsto (fun a => cutoffPotential b (fun _ => c) a - cutoffPotential s (fun _ => c) a)
      (𝓝[>] 0) (𝓝 (-c * Real.log (b / s))) := by
  rw [← potential_split_constant hs hsb c]
  exact potential_split_limit hs hsb intervalIntegrable_const

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
  {U : ℝ → X → ℝ} {ref x : X} {D : ℝ → X → X →L[ℝ] ℝ}

theorem potential_split_observer (hs : 0 < s) (hsb : s ≤ b)
    (hsU : ObserverControl s U ref x D) (hbU : ObserverControl b U ref x D) :
    observerPotential b U ref x - observerPotential s U ref x =
      potentialSplit s b (fun r => U r (r • x) - U r (r • ref)) := by
  have h := potential_split_integrable (F := fun r => U r (r • x) - U r (r • ref)) hs.le hsb
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le (hs.le.trans hsb)).2
      (observer_integrable (hs.trans_le hsb) hbU (Metric.mem_ball_self hbU.positive)))
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le hs.le).2
      (observer_integrable hs hsU (Metric.mem_ball_self hsU.positive)))
  unfold cutoffPotential at h
  rw [intervalIntegral.integral_of_le (hs.le.trans hsb), intervalIntegral.integral_of_le hs.le] at h
  exact h

theorem potential_split_reference (hs : 0 < s) (hsb : s ≤ b)
    (hsU : ObserverControl s U ref x D) (hbU : ObserverControl b U ref x D)
    (hx : IntervalIntegrable (fun r => U r (r • x)) volume 0 b)
    (hr : IntervalIntegrable (fun r => U r (r • ref)) volume 0 b) :
    observerPotential b U ref x - observerPotential s U ref x =
      potentialSplit s b (fun r => U r (r • x)) - potentialSplit s b (fun r => U r (r • ref)) := by
  rw [potential_split_observer hs hsb hsU hbU]
  exact potential_split_sub hs hsb hx hr

end CMBLean
