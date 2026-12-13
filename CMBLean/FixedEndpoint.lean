import CMBLean.BrightnessBoost
import CMBLean.SkyModeTest
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

noncomputable section
namespace CMBLean
open Set MeasureTheory Metric

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- A unit observer in the future component selected by this photon. -/
structure RayObserver (g : V →L[ℝ] V →L[ℝ] ℝ) (p : V) where
  u : V
  unit : g u u = -1
  positive : 0 < photonEnergy g p u

def readPhoton (g : V →L[ℝ] V →L[ℝ] ℝ) (u p : V) : ℝ × V :=
  (photonEnergy g p u, photonDirection (photonEnergy g p u) p u)

def writePhoton (u : V) (q : ℝ × V) : V := q.1 • (u + q.2)

variable {g : V →L[ℝ] V →L[ℝ] ℝ} {p : V}

/-- The direction is spatial and unit, and the energy-direction pair is lossless. -/
theorem observer_read_write (o : RayObserver g p) (hs : ∀ x y, g x y = g y x)
    (hn : g p p = 0) :
    writePhoton o.u (readPhoton g o.u p) = p ∧
    g (readPhoton g o.u p).2 o.u = 0 ∧
    g (readPhoton g o.u p).2 (readPhoton g o.u p).2 = 1 := by
  have h := photon_direction_split g p o.u hs o.unit hn o.positive (by simp [photonEnergy])
  exact ⟨h.1.symm, h.2⟩

/-- Each observer reads the preceding observer's reconstructed momentum. -/
def throughObservers (frames : List (RayObserver g p)) (q : V) : V :=
  frames.foldl (fun x o => writePhoton o.u (readPhoton g o.u x)) q

theorem through_observers_momentum (frames : List (RayObserver g p))
    (hs : ∀ x y, g x y = g y x) (hn : g p p = 0) :
    throughObservers frames p = p := by
  induction frames with
  | nil => rfl
  | cons o tail ih =>
    change throughObservers tail (writePhoton o.u (readPhoton g o.u p)) = p
    rw [(observer_read_write o hs hn).1, ih]

/-- Exact composition at an event. The initial and final labels may differ. -/
theorem photon_label_composition (first last : RayObserver g p)
    (frames : List (RayObserver g p)) (hs : ∀ x y, g x y = g y x) (hn : g p p = 0) :
    readPhoton g last.u (throughObservers frames (writePhoton first.u (readPhoton g first.u p))) =
      readPhoton g last.u p := by
  rw [(observer_read_write first hs hn).1, through_observers_momentum frames hs hn]

/-- A selected characteristic in a common frame along the ray. Its affine
duration may depend on received energy. A caustic branch, emission data and
the scalar source along this characteristic are supplied once for both descriptions. -/
structure SelectedRay (V : Type*) [NormedAddCommGroup V] [NormedSpace ℝ V] where
  finish : ℝ
  duration : 0 < finish
  metric : ℝ → V →L[ℝ] V →L[ℝ] ℝ
  momentum : ℝ → V
  connection : ℝ → V →L[ℝ] V
  symmetric : ∀ t x y, metric t x y = metric t y x
  null : ∀ t, metric t (momentum t) (momentum t) = 0
  affine : ∀ t ∈ uIcc 0 finish, HasDerivAt momentum (-(connection t (momentum t))) t
  compatible : ∀ t ∈ uIcc 0 finish, ∀ x y, HasDerivAt (fun s => metric s x y)
    (metric t (connection t x) y + metric t x (connection t y)) t
  emitter : RayObserver (metric 0) (momentum 0)
  receiver : RayObserver (metric finish) (momentum finish)
  emission : ℝ × V → ℝ
  source : ℝ → V → ℝ
  integrable : IntervalIntegrable (fun t => source t (momentum t)) volume 0 finish

abbrev ObserverField (r : SelectedRay V) :=
  ∀ t : ℝ, List (RayObserver (r.metric t) (r.momentum t))

def threadedMomentum (r : SelectedRay V) (frames : ObserverField r) (t : ℝ) :=
  throughObservers (frames t) (r.momentum t)

theorem threaded_momentum_eq (r : SelectedRay V) (frames : ObserverField r) (t : ℝ) :
    threadedMomentum r frames t = r.momentum t :=
  through_observers_momentum (frames t) (r.symmetric t) (r.null t)

/-- Existence is explicit. Only scalar initial data and the derivative along
the selected characteristic are prescribed. The two histories may be different
away from that ray. Zero source gives free propagation. -/
structure RaySolution (r : SelectedRay V) where
  frames : ObserverField r
  distribution : ℝ → V → ℝ
  initial : distribution 0 (threadedMomentum r frames 0) =
    r.emission (readPhoton (r.metric 0) r.emitter.u (threadedMomentum r frames 0))
  law : ∀ t ∈ uIcc 0 r.finish,
    HasDerivAt (fun s => distribution s (threadedMomentum r frames s))
      (r.source t (threadedMomentum r frames t)) t

variable {r : SelectedRay V}

def RaySolution.trace (s : RaySolution r) (t : ℝ) :=
  s.distribution t (threadedMomentum r s.frames t)

theorem scalar_trace_derivative (s : RaySolution r) (t : ℝ) (ht : t ∈ uIcc 0 r.finish) :
    HasDerivAt s.trace (r.source t (r.momentum t)) t := by
  have h := s.law t ht
  rw [threaded_momentum_eq r s.frames t] at h
  exact h

/-- Integrate the microscopic law before taking any energy or angular moment. -/
theorem scalar_arrival_formula (s : RaySolution r) :
    s.trace r.finish = r.emission (readPhoton (r.metric 0) r.emitter.u (r.momentum 0)) +
      ∫ t in (0:ℝ)..r.finish, r.source t (r.momentum t) := by
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (scalar_trace_derivative s) r.integrable
  have h0 : s.trace 0 = r.emission (readPhoton (r.metric 0) r.emitter.u (r.momentum 0)) := by
    exact s.initial.trans (by rw [threaded_momentum_eq])
  rw [h, h0]
  ring

theorem fixed_endpoint_arrival (s t : RaySolution r) :
    readPhoton (r.metric r.finish) r.receiver.u (threadedMomentum r s.frames r.finish) =
      readPhoton (r.metric r.finish) r.receiver.u (threadedMomentum r t.frames r.finish) ∧
    s.trace r.finish = t.trace r.finish := by
  rw [threaded_momentum_eq, threaded_momentum_eq, scalar_arrival_formula, scalar_arrival_formula]
  exact ⟨rfl, rfl⟩

/-- One physical emitter, receiver and selected characteristic for this
energy and direction. Each solution supplies its own terminal distribution. -/
structure RayComparison (u e : V) (a : ℝ) (f₁ f₂ : V → ℝ) where
  ray : SelectedRay V
  left : RaySolution ray
  right : RaySolution ray
  observer : ray.receiver.u = u
  terminal : ray.momentum ray.finish = a • (u+e)
  label : readPhoton (ray.metric ray.finish) u (ray.momentum ray.finish) = (a,e)
  left_value : left.trace ray.finish = f₁ (ray.momentum ray.finish)
  right_value : right.trace ray.finish = f₂ (ray.momentum ray.finish)

theorem fixed_endpoint_distribution {u e : V} {a : ℝ} {f₁ f₂ : V → ℝ}
    (c : RayComparison u e a f₁ f₂) :
    f₁ (a • (u+e)) = f₂ (a • (u+e)) := by
  rw [← c.terminal, ← c.left_value, ← c.right_value]
  exact (fixed_endpoint_arrival c.left c.right).2

variable {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℝ W]
  {u : V} {embedDir : W → V} {f₁ f₂ : V → ℝ}

/-- One common ray selection for each physical receiver direction and energy. -/
structure ReceiverComparison (u : V) (embedDir : W → V) (f₁ f₂ : V → ℝ) where
  metric : V →L[ℝ] V →L[ℝ] ℝ
  spatial : ∀ x, metric (embedDir x) u = 0
  isometry : ∀ x y, metric (embedDir x) (embedDir y) = inner (𝕜 := ℝ) x y
  rays : ∀ x : W, inner (𝕜 := ℝ) x x = 1 → ∀ a ∈ Ioi (0:ℝ), RayComparison u (embedDir x) a f₁ f₂
  same_metric : ∀ x hx a ha, (rays x hx a ha).ray.metric (rays x hx a ha).ray.finish = metric
  moment : ∀ x, inner (𝕜 := ℝ) x x = 1 →
    IntegrableOn (fun a : ℝ => a^3 * f₁ (a • (u + embedDir x))) (Ioi 0) ∧
    IntegrableOn (fun a : ℝ => a^3 * f₂ (a • (u + embedDir x))) (Ioi 0)

/-- A common receiver sky without a harmonic truncation. -/
theorem fixed_receiver_brightness (c : ReceiverComparison u embedDir f₁ f₂)
    (x : W) (hx : inner (𝕜 := ℝ) x x = 1) :
    directionalBrightness f₁ u (embedDir x) = directionalBrightness f₂ u (embedDir x) := by
  unfold directionalBrightness rayBrightness
  apply integral_congr_ae
  filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioi] with a ha
  exact congrArg (fun y : ℝ => a^3 * y) (fixed_endpoint_distribution (c.rays x hx a ha))

/-- Physical temperatures are the nonnegative fourth roots with the same
bolometric constant. The normalising mean can be taken in this common frame. -/
theorem fixed_receiver_temperature (c : ReceiverComparison u embedDir f₁ f₂)
    (T₁ T₂ : W → ℝ) (a : ℝ) (ha : 0 < a)
    (h₁ : ∀ x, inner (𝕜 := ℝ) x x = 1 →
      0 ≤ T₁ x ∧ directionalBrightness f₁ u (embedDir x) = a*(T₁ x)^4)
    (h₂ : ∀ x, inner (𝕜 := ℝ) x x = 1 →
      0 ≤ T₂ x ∧ directionalBrightness f₂ u (embedDir x) = a*(T₂ x)^4)
    (x : W) (hx : inner (𝕜 := ℝ) x x = 1) : T₁ x = T₂ x := by
  have hp := fixed_receiver_brightness c x hx
  rw [(h₁ x hx).2, (h₂ x hx).2] at hp
  exact (pow_left_inj₀ (h₁ x hx).1 (h₂ x hx).1 (by decide : (4:ℕ) ≠ 0)).mp
    (mul_left_cancel₀ ha.ne' hp)

variable [MeasurableSpace W] [BorelSpace W] [FiniteDimensional ℝ W]

/-- A common sky gives the same normalised integral against every receiver
test tensor. This applies to brightness, temperature or a common contrast. -/
theorem fixed_receiver_multipoles {j : ℕ} (U : RestSpaceForm W j)
    (F G : W → ℝ) (h : ∀ x, inner (𝕜 := ℝ) x x = 1 → F x = G x) :
    skyModeTest U F = skyModeTest U G := by
  unfold skyModeTest
  congr 1
  apply integral_congr_ae
  apply Filter.Eventually.of_forall
  intro x
  have hx : inner (𝕜 := ℝ) x.val x.val = 1 := by
    rw [real_inner_self_eq_norm_sq, show ‖x.val‖ = 1 from
      (by simpa only [mem_sphere, dist_zero_right] using x.property), one_pow]
  exact congrArg (fun a : ℝ => a * diagonal U x.val) (h x.val hx)

theorem transported_brightness_multipoles {j : ℕ} (U : RestSpaceForm W j)
    (c : ReceiverComparison u embedDir f₁ f₂) :
    skyModeTest U (fun x => directionalBrightness f₁ u (embedDir x)) =
    skyModeTest U (fun x => directionalBrightness f₂ u (embedDir x)) :=
  fixed_receiver_multipoles U _ _ (fixed_receiver_brightness c)

theorem transported_temperature_multipoles {j : ℕ} (U : RestSpaceForm W j)
    (c : ReceiverComparison u embedDir f₁ f₂)
    (T₁ T₂ : W → ℝ) (a : ℝ) (ha : 0 < a)
    (h₁ : ∀ x, inner (𝕜 := ℝ) x x = 1 →
      0 ≤ T₁ x ∧ directionalBrightness f₁ u (embedDir x) = a*(T₁ x)^4)
    (h₂ : ∀ x, inner (𝕜 := ℝ) x x = 1 →
      0 ≤ T₂ x ∧ directionalBrightness f₂ u (embedDir x) = a*(T₂ x)^4) :
    skyModeTest U T₁ = skyModeTest U T₂ :=
  fixed_receiver_multipoles U _ _ (fixed_receiver_temperature c T₁ T₂ a ha h₁ h₂)

end CMBLean
