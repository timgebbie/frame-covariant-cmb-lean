import CMBLean.ObserverKernel

/-! Paper 1 v5, App. H, (H3) and the following footnote.
Both screens are sampled on the nearer foreground. Pointwise ratios
require r < s. The integrated comparisons include both endpoints. -/

noncomputable section
namespace CMBLean
open Set Filter Topology MeasureTheory

variable {s b r : ℝ}

/-- H3, with the denominator certified positive before division. -/
theorem foreground_ratio (hs : 0 < s) (hb : s ≤ b) (hr : r ∈ Ico (0:ℝ) s) :
    0 < observerEfficiency s r ∧
    observerEfficiency b r / observerEfficiency s r = s*(b-r)/(b*(s-r)) := by
  refine ⟨(observer_positive_iff hs).2 hr.2, ?_⟩
  rw [(observer_foreground (hs.trans_le hb) (hr.2.le.trans hb)).1,
    (observer_foreground hs hr.2.le).1]
  simp only [div_eq_mul_inv, mul_inv_rev, inv_inv]
  ring

theorem foreground_observer (hs : 0 < s) (hb : s ≤ b) :
    observerEfficiency b 0 / observerEfficiency s 0 = 1 := by
  rw [(observer_endpoints (hs.trans_le hb)).1, (observer_endpoints hs).1, div_one]

/-- The ratio increases strictly on the common half-open foreground. -/
theorem foreground_strict (hs : 0 < s) (hb : s < b) :
    StrictMonoOn (fun t => observerEfficiency b t / observerEfficiency s t) (Ico (0:ℝ) s) := by
  intro p hp q hq hpq
  have h := hs.trans hb
  change observerEfficiency b p / observerEfficiency s p <
    observerEfficiency b q / observerEfficiency s q
  rw [(foreground_ratio hs hb.le hp).2, (foreground_ratio hs hb.le hq).2,
      div_lt_div_iff₀ (mul_pos h (sub_pos.mpr hp.2)) (mul_pos h (sub_pos.mpr hq.2))]
  have he : s*(b-q)*(b*(s-p)) - s*(b-p)*(b*(s-q)) = s*b*(b-s)*(q-p) := by ring
  apply sub_pos.mp
  rw [he]
  exact mul_pos (mul_pos (mul_pos hs h) (sub_pos.mpr hb)) (sub_pos.mpr hpq)

/-- At the nearer source no real multiple of its weight recovers the far weight. -/
theorem foreground_source (hs : 0 < s) (hb : s < b) :
    observerEfficiency s s = 0 ∧ 0 < observerEfficiency b s ∧
    ∀ c : ℝ, c * observerEfficiency s s ≠ observerEfficiency b s := by
  have hz := (observer_endpoints hs).2 s le_rfl
  have hp := (observer_positive_iff (hs.trans hb)).2 hb
  refine ⟨hz, hp, fun c => ?_⟩
  rw [hz, mul_zero]
  exact hp.ne

theorem foreground_coincident (hs : 0 < s) :
    (∀ t ∈ Ico (0:ℝ) s, observerEfficiency s t / observerEfficiency s t = 1) ∧
    observerEfficiency s s = 0 := by
  exact ⟨fun _ ht => div_self ((observer_positive_iff hs).2 ht.2).ne',
    (observer_endpoints hs).2 s le_rfl⟩

/-- Removing the simple pole on the left gives a finite coefficient. -/
theorem foreground_scaled_limit (hs : 0 < s) (hb : s < b) :
    Tendsto (fun t => (s-t) * (observerEfficiency b t / observerEfficiency s t))
      (𝓝[<] s) (𝓝 (s*(b-s)/b)) := by
  have hc : Continuous (fun t : ℝ => s*(b-t)/b) :=
    (continuous_const.mul (continuous_const.sub continuous_id)).div_const _
  have ht : Tendsto (fun t : ℝ => s*(b-t)/b) (𝓝[<] s) (𝓝 (s*(b-s)/b)) :=
    hc.continuousAt.continuousWithinAt
  apply ht.congr'
  filter_upwards [Ioo_mem_nhdsLT hs] with t ht
  rw [(foreground_ratio (r := t) hs hb.le ⟨ht.1.le, ht.2⟩).2]
  have hne := (sub_pos.mpr ht.2).ne'
  rw [← mul_div_assoc, mul_comm (s-t), mul_div_mul_right _ _ hne]

/-- Every finite threshold is exceeded sufficiently close to s from below. -/
theorem foreground_left_limit (hs : 0 < s) (hb : s < b) :
    Tendsto (fun t => observerEfficiency b t / observerEfficiency s t) (𝓝[<] s) atTop := by
  refine tendsto_atTop.2 fun m => ?_
  have h := hs.trans hb
  have hc : Continuous (fun t : ℝ => m*(b*(s-t))) :=
    continuous_const.mul (continuous_const.mul (continuous_const.sub continuous_id))
  have hd : Continuous (fun t : ℝ => s*(b-t)) :=
    continuous_const.mul (continuous_const.sub continuous_id)
  have hn : {t : ℝ | m*(b*(s-t)) < s*(b-t)} ∈ 𝓝 s := by
    apply (isOpen_lt hc hd).mem_nhds
    simpa only [mem_setOf_eq, sub_self, mul_zero] using mul_pos hs (sub_pos.mpr hb)
  filter_upwards [Ioo_mem_nhdsLT hs, mem_nhdsWithin_of_mem_nhds hn] with t ht hm
  rw [(foreground_ratio (r := t) hs hb.le ⟨ht.1.le, ht.2⟩).2]
  exact ((lt_div_iff₀ (mul_pos h (sub_pos.mpr ht.2))).2 hm).le

theorem foreground_no_finite_limit (hs : 0 < s) (hb : s < b) (c : ℝ) :
    ¬ Tendsto (fun t => observerEfficiency b t / observerEfficiency s t) (𝓝[<] s) (𝓝 c) :=
  not_tendsto_nhds_of_tendsto_atTop (foreground_left_limit hs hb) c

theorem foreground_square (hs : 0 < s) (hr : r ∈ Icc (0:ℝ) s) :
    r * observerEfficiency s r = s/4 - (r-s/2)^2/s := by
  rw [(observer_foreground hs hr.2).1]
  field_simp
  ring

/-- The nearer distance-weighted efficiency has a unique global peak on r ≥ 0. -/
theorem foreground_peak (hs : 0 < s) (hr : 0 ≤ r) :
    r * observerEfficiency s r ≤ s/4 ∧
      (r * observerEfficiency s r = s/4 ↔ r = s/2) := by
  rcases le_or_gt r s with h | h
  · rw [foreground_square (r := r) hs ⟨hr,h⟩]
    refine ⟨sub_le_self _ (div_nonneg (sq_nonneg _) hs.le), ?_⟩
    constructor
    · intro he
      have hz : (r-s/2)^2/s = 0 := by linarith
      have hz' := (div_eq_zero_iff.mp hz).resolve_right hs.ne'
      exact sub_eq_zero.mp (sq_eq_zero_iff.mp hz')
    · intro he
      rw [he, sub_self, zero_pow (by decide : 2 ≠ 0), zero_div, sub_zero]
  · rw [(observer_endpoints hs).2 r h.le, mul_zero]
    constructor
    · linarith
    · constructor <;> intro he <;> linarith

theorem foreground_peak_ratio (hs : 0 < s) (hb : s ≤ b) :
    observerEfficiency b (s/2) / observerEfficiency s (s/2) = 2-s/b ∧
    ((s/2)*observerEfficiency b (s/2)) / ((s/2)*observerEfficiency s (s/2)) = 2-s/b := by
  have hh : 0 < s/2 := half_pos hs
  have hk : s/2 ≤ s := (half_lt_self hs).le
  have ha : observerEfficiency s (s/2) = 1/2 := by
    rw [(observer_foreground hs hk).1]
    field_simp
    ring
  rw [mul_div_mul_left _ _ hh.ne', ha, (observer_foreground (hs.trans_le hb) (hk.trans hb)).2]
  constructor <;> ring

/-- Integrate both efficiencies only to the nearer plane, as in Fig. 2. -/
theorem foreground_area (hs : 0 < s) (hb : s ≤ b) :
    (∫ t in (0:ℝ)..s, observerEfficiency b t) = s - (s^2/2)/b := by
  have h : (∫ t in (0:ℝ)..s, observerEfficiency b t) =
      ∫ t in (0:ℝ)..s, (1 - t/b) := by
    apply intervalIntegral.integral_congr
    intro t ht
    rw [uIcc_of_le hs.le] at ht
    exact (observer_foreground (hs.trans_le hb) (ht.2.trans hb)).2
  have hi : IntervalIntegrable (fun t : ℝ => t/b) volume 0 s :=
    (continuous_id.div_const b).intervalIntegrable _ _
  rw [h, intervalIntegral.integral_sub intervalIntegrable_const hi,
    intervalIntegral.integral_const, intervalIntegral.integral_div, integral_id]
  simp

theorem foreground_moment (hs : 0 < s) (hb : s ≤ b) :
    (∫ t in (0:ℝ)..s, t * observerEfficiency b t) = s^2/2 - (s^3/3)/b := by
  have h : (∫ t in (0:ℝ)..s, t * observerEfficiency b t) =
      ∫ t in (0:ℝ)..s, (t - t^2/b) := by
    apply intervalIntegral.integral_congr
    intro t ht
    rw [uIcc_of_le hs.le] at ht
    change t * observerEfficiency b t = t - t^2/b
    rw [(observer_foreground (hs.trans_le hb) (ht.2.trans hb)).2]
    ring
  have hi : IntervalIntegrable (fun t : ℝ => t) volume 0 s :=
    continuous_id.intervalIntegrable _ _
  have hj : IntervalIntegrable (fun t : ℝ => t^2/b) volume 0 s :=
    ((continuous_id.pow 2).div_const b).intervalIntegrable _ _
  rw [h, intervalIntegral.integral_sub hi hj,
    intervalIntegral.integral_div, integral_id, integral_pow]
  norm_num

theorem foreground_normalisation (hs : 0 < s) :
    (∫ t in (0:ℝ)..s, observerEfficiency s t) = s/2 ∧
    (∫ t in (0:ℝ)..s, t * observerEfficiency s t) = s^2/6 ∧
    0 < (∫ t in (0:ℝ)..s, observerEfficiency s t) ∧
    0 < (∫ t in (0:ℝ)..s, t * observerEfficiency s t) := by
  rw [foreground_area hs le_rfl, foreground_moment hs le_rfl]
  have ha : s - s^2/2/s = s/2 := by field_simp; ring
  have hm : s^2/2 - s^3/3/s = s^2/6 := by field_simp; ring
  rw [ha, hm]
  exact ⟨rfl, rfl, half_pos hs, div_pos (sq_pos_of_pos hs) (by norm_num)⟩

theorem foreground_area_ratio (hs : 0 < s) (hb : s ≤ b) :
    (∫ t in (0:ℝ)..s, observerEfficiency b t) /
      (∫ t in (0:ℝ)..s, observerEfficiency s t) = 2-s/b := by
  apply (div_eq_iff (foreground_normalisation hs).2.2.1.ne').2
  rw [foreground_area hs hb, (foreground_normalisation hs).1]
  ring

theorem foreground_moment_ratio (hs : 0 < s) (hb : s ≤ b) :
    (∫ t in (0:ℝ)..s, t * observerEfficiency b t) /
      (∫ t in (0:ℝ)..s, t * observerEfficiency s t) = 3-2*(s/b) := by
  apply (div_eq_iff (foreground_normalisation hs).2.2.2.ne').2
  rw [foreground_moment hs hb, (foreground_normalisation hs).2.1]
  ring

/-- At half distance the peak and area give 3/2, but the first moment gives 2. -/
theorem foreground_half (hb : 0 < b) :
    observerEfficiency b (b/2/2) / observerEfficiency (b/2) (b/2/2) = 3/2 ∧
    (∫ t in (0:ℝ)..(b/2), observerEfficiency b t) /
      (∫ t in (0:ℝ)..(b/2), observerEfficiency (b/2) t) = 3/2 ∧
    (∫ t in (0:ℝ)..(b/2), t * observerEfficiency b t) /
      (∫ t in (0:ℝ)..(b/2), t * observerEfficiency (b/2) t) = 2 := by
  have hs := half_pos hb
  have h := (half_lt_self hb).le
  have hx : b/2/b = 1/2 := by field_simp; ring
  rw [(foreground_peak_ratio hs h).1, foreground_area_ratio hs h,
      foreground_moment_ratio hs h, hx]
  norm_num

end CMBLean
