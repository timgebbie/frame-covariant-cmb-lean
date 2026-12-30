import CMBLean.NormalisedFlow

/-! Paper 1 v5 (v1.2.5), App. I, lines 2262–2267 between (I1) and (I2).
The two solutions are independent. The input is a common characteristic
and data on its incoming section, never equality at reception. -/

noncomputable section
namespace CMBLean
open Set MeasureTheory Metric

/-- The defining function restricted to the ray vanishes with nonzero
derivative. The selected intersection precedes reception. -/
def IncomingHit (h : ℝ → ℝ) (a b t : ℝ) : Prop :=
  t ∈ Ico a b ∧ h t = 0 ∧ ∃ d : ℝ, HasDerivAt h d t ∧ d ≠ 0

theorem incoming_regular {h : ℝ → ℝ} {a b t : ℝ} (hit : IncomingHit h a b t) :
    ¬ HasDerivAt h 0 t := by
  obtain ⟨d, hd, hn⟩ := hit.2.2
  exact fun hz => hn (hd.unique hz)

theorem incoming_no_hit {h : ℝ → ℝ} {a b : ℝ}
    (miss : ∀ t ∈ Ico a b, h t ≠ 0) : ¬ ∃ t, IncomingHit h a b t := by
  rintro ⟨t, ht⟩
  exact miss t ht.1 ht.2.1

/-- Equality on an empty incoming section imposes no terminal condition,
even on two differentiable solutions with zero derivative. -/
theorem incoming_missing_test :
    ∃ F G : ℝ → ℝ, (∀ t, HasDerivAt F 0 t ∧ HasDerivAt G 0 t) ∧
      (∀ t, IncomingHit (fun _ => 1) 0 1 t → F t = G t) ∧ F 1 ≠ G 1 := by
  refine ⟨fun _ => 0, fun _ => 1, fun t => ⟨hasDerivAt_const t 0,
    hasDerivAt_const t 1⟩, ?_, zero_ne_one⟩
  intro t ht
  exact (one_ne_zero ht.2.1).elim

/-- Integrate a zero scalar derivative over any part of the common ray. -/
theorem incoming_constant {F : ℝ → ℝ} {a b : ℝ}
    (law : ∀ t ∈ uIcc a b, HasDerivAt F 0 t) : F b = F a := by
  have hi : IntervalIntegrable (fun _ : ℝ => (0 : ℝ)) volume a b :=
    intervalIntegrable_const
  have e := intervalIntegral.integral_eq_sub_of_hasDerivAt law hi
  have hz : F b - F a = 0 := by simpa using e.symm
  exact sub_eq_zero.mp hz

variable {S C N : Type*}
  [NormedAddCommGroup S] [NormedSpace ℝ S]
  [NormedAddCommGroup C] [NormedSpace ℝ C]
  [NormedAddCommGroup N] [NormedSpace ℝ N]

/-- Derive the scalar law from the local normalised equation and the
actual tangent of the characteristic. -/
theorem incoming_derivative {γ : ℝ → S} {t : ℝ} {Y : S} {r : S → C}
    {f : C → ℝ} {E : ℝ} (ray : HasDerivAt γ Y t)
    (hr : DifferentiableAt ℝ r (γ t)) (hf : DifferentiableAt ℝ f (r (γ t)))
    (he : 0 < E) (law : shellRate E f (r (γ t)) (shellLift r (γ t) Y) = 0) :
    HasDerivAt (fun s => f (r (γ s))) 0 t := by
  have h₁ : HasDerivAt (fun s => r (γ s)) (shellLift r (γ t) Y) t :=
    hr.hasFDerivAt.comp_hasDerivAt t ray
  have h : HasDerivAt (fun s => f (r (γ s)))
      (shellAction f (r (γ t)) (shellLift r (γ t) Y)) t :=
    hf.hasFDerivAt.comp_hasDerivAt t h₁
  have hz : shellAction f (r (γ t)) (shellLift r (γ t) Y) = 0 :=
    (div_eq_zero_iff.mp law).resolve_right he.ne'
  rw [← hz]
  exact h

/-- Each incoming time is selected independently on the same ray.
Uniqueness concerns transverse intersections in the search interval.
The two local equations are needed only from the selected hit onwards. -/
structure IncomingBeam (S C N : Type*)
    [NormedAddCommGroup S] [NormedSpace ℝ S]
    [NormedAddCommGroup C] [NormedSpace ℝ C]
    [NormedAddCommGroup N] [NormedSpace ℝ N] where
  path : ℝ → S
  spray : S → S
  sectionFn : S → ℝ
  data : S → ℝ
  start : ℝ
  finish : ℝ
  left : ℝ
  right : ℝ
  hitC : IncomingHit (sectionFn ∘ path) start finish left
  hitN : IncomingHit (sectionFn ∘ path) start finish right
  unique : ∀ s t, IncomingHit (sectionFn ∘ path) start finish s →
    IncomingHit (sectionFn ∘ path) start finish t → s = t
  q : C → S
  r : S → C
  Q : N → S
  R : S → N
  f : C → ℝ
  g : N → ℝ
  ec : C → ℝ
  en : N → ℝ
  initialC : f (r (path left)) = data (path left)
  initialN : g (R (path right)) = data (path right)
  affine : ∀ t ∈ uIcc left finish, HasDerivAt path (spray (path t)) t
  chartC : ∀ t ∈ uIcc left finish, ShellChartAt q r (path t)
  chartN : ∀ t ∈ uIcc left finish, ShellChartAt Q R (path t)
  diffC : ∀ t ∈ uIcc left finish, DifferentiableAt ℝ f (r (path t))
  diffN : ∀ t ∈ uIcc left finish, DifferentiableAt ℝ g (R (path t))
  posC : ∀ t ∈ uIcc left finish, 0 < ec (r (path t))
  posN : ∀ t ∈ uIcc left finish, 0 < en (R (path t))
  lawC : ∀ t ∈ uIcc left finish,
    shellRate (ec (r (path t))) f (r (path t)) (shellLift r (path t) (spray (path t))) = 0
  lawN : ∀ t ∈ uIcc left finish,
    shellRate (en (R (path t))) g (R (path t)) (shellLift R (path t) (spray (path t))) = 0

variable (b : IncomingBeam S C N)

theorem incoming_same_hit : b.left = b.right :=
  b.unique _ _ b.hitC b.hitN

theorem incoming_initial :
    b.f (b.r (b.path b.left)) = b.g (b.R (b.path b.left)) := by
  rw [b.initialC, incoming_same_hit b, b.initialN]

theorem incoming_left (t : ℝ) (ht : t ∈ uIcc b.left b.finish) :
    HasDerivAt (fun s => b.f (b.r (b.path s))) 0 t :=
  incoming_derivative (b.affine t ht) (b.chartC t ht).readDiff
    (b.diffC t ht) (b.posC t ht) (b.lawC t ht)

/-- Pull the independent N solution into C before integrating. -/
theorem incoming_pullback (t : ℝ) (ht : t ∈ uIcc b.left b.finish) :
    HasDerivAt (fun s => (b.g ∘ (b.R ∘ b.q)) (b.r (b.path s))) 0 t := by
  have c := b.chartC t ht
  have n := b.chartN t ht
  have law := (normalised_collisionless_iff c n (b.spray (b.path t)) b.g
    (b.diffN t ht) (b.posC t ht) (b.posN t ht)).mpr (b.lawN t ht)
  have hd : DifferentiableAt ℝ (b.g ∘ (b.R ∘ b.q)) (b.r (b.path t)) := by
    apply DifferentiableAt.comp (b.r (b.path t))
    · rw [shell_transition_point c b.R]
      exact b.diffN t ht
    · apply DifferentiableAt.comp (b.r (b.path t))
      · rw [shell_chart_point c]
        exact n.readDiff
      · exact c.writeDiff
  exact incoming_derivative (b.affine t ht) c.readDiff hd (b.posC t ht) law

/-- A terminal point can be any point of the common domain reached from
the incoming section. No equality of outgoing fields is supplied. -/
theorem incoming_distribution :
    b.f (b.r (b.path b.finish)) =
      (b.g ∘ (b.R ∘ b.q)) (b.r (b.path b.finish)) := by
  have hc := incoming_constant (incoming_left b)
  have hn := incoming_constant (incoming_pullback b)
  refine hc.trans (Eq.trans ?_ hn.symm)
  change b.f (b.r (b.path b.left)) = b.g ((b.R ∘ b.q) (b.r (b.path b.left)))
  rw [shell_transition_point (b.chartC b.left left_mem_uIcc) b.R]
  exact incoming_initial b

theorem incoming_arrival :
    b.f (b.r (b.path b.finish)) = b.g (b.R (b.path b.finish)) := by
  have h := incoming_distribution b
  change _ = b.g ((b.R ∘ b.q) (b.r (b.path b.finish))) at h
  rw [shell_transition_point (b.chartC b.finish right_mem_uIcc) b.R] at h
  exact h

variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [NormedAddCommGroup W] [InnerProductSpace ℝ W]

/-- The maps and ray may depend on the receiver sample. Terminal
identifications are supplied separately at the same physical momentum. -/
structure IncomingReceiver (S C N : Type*)
    [NormedAddCommGroup S] [NormedSpace ℝ S]
    [NormedAddCommGroup C] [NormedSpace ℝ C]
    [NormedAddCommGroup N] [NormedSpace ℝ N]
    (u : V) (e : W → V) (F G : V → ℝ) where
  event : V → S
  beam : ∀ x : W, inner (𝕜 := ℝ) x x = 1 → ∀ a ∈ Ioi (0:ℝ), IncomingBeam S C N
  terminal : ∀ x hx a ha, let k := beam x hx a ha; k.path k.finish = event (a • (u + e x))
  valueC : ∀ x hx a ha, let k := beam x hx a ha; F (a • (u + e x)) = k.f (k.r (event (a • (u + e x))))
  valueN : ∀ x hx a ha, let k := beam x hx a ha; G (a • (u + e x)) = k.g (k.R (event (a • (u + e x))))
  moment : ∀ x, inner (𝕜 := ℝ) x x = 1 →
    IntegrableOn (fun a : ℝ => a^3 * F (a • (u + e x))) (Ioi 0)

variable {u : V} {e : W → V} {F G : V → ℝ} (c : IncomingReceiver S C N u e F G)

section
include c

theorem incoming_sample (x : W) (hx : inner (𝕜 := ℝ) x x = 1)
    (a : ℝ) (ha : a ∈ Ioi (0:ℝ)) :
    F (a • (u + e x)) = G (a • (u + e x)) := by
  have h := incoming_arrival (c.beam x hx a ha)
  rw [c.terminal x hx a ha] at h
  exact (c.valueC x hx a ha).trans (h.trans (c.valueN x hx a ha).symm)

theorem incoming_weighted (x : W) (hx : inner (𝕜 := ℝ) x x = 1) :
    (fun a : ℝ => a^3 * F (a • (u + e x))) =ᵐ[volume.restrict (Ioi (0:ℝ))]
      (fun a : ℝ => a^3 * G (a • (u + e x))) := by
  filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioi] with a ha
  exact congrArg (fun y : ℝ => a^3 * y) (incoming_sample c x hx a ha)

theorem incoming_brightness (x : W) (hx : inner (𝕜 := ℝ) x x = 1) :
    IntegrableOn (fun a : ℝ => a^3 * G (a • (u + e x))) (Ioi 0) ∧
    directionalBrightness F u (e x) = directionalBrightness G u (e x) := by
  have h := incoming_weighted c x hx
  exact ⟨Integrable.congr (c.moment x hx) h, integral_congr_ae h⟩

variable [MeasurableSpace W] [BorelSpace W] [FiniteDimensional ℝ W]

theorem incoming_multipoles {j : ℕ} (U : RestSpaceForm W j)
    (hi : Integrable (fun x : sphere (0 : W) 1 =>
      directionalBrightness F u (e x.val) * diagonal U x.val) (sphereArea W)) :
    Integrable (fun x : sphere (0 : W) 1 =>
      directionalBrightness G u (e x.val) * diagonal U x.val) (sphereArea W) ∧
    skyModeTest U (fun x => directionalBrightness F u (e x)) =
      skyModeTest U (fun x => directionalBrightness G u (e x)) := by
  have h : ∀ x, inner (𝕜 := ℝ) x x = 1 →
      directionalBrightness F u (e x) = directionalBrightness G u (e x) :=
    fun x hx => (incoming_brightness c x hx).2
  refine ⟨hi.congr ?_, fixed_receiver_multipoles U _ _ h⟩
  apply Filter.Eventually.of_forall
  intro x
  have hx : inner (𝕜 := ℝ) x.val x.val = 1 := by
    rw [real_inner_self_eq_norm_sq, show ‖x.val‖ = 1 from
      (by simpa only [mem_sphere, dist_zero_right] using x.property), one_pow]
  exact congrArg (fun y : ℝ => y * diagonal U x.val) (h x.val hx)

end

/-- A different receiver, even for the same physical distribution, need
not see the same brightness. Use the T07 energy integral itself. -/
theorem incoming_changed_receiver (F : V → ℝ) (u e u' e' : V) (D : ℝ)
    (hD : 0 < D) (hne : D ≠ 1) (hray : ∀ E : ℝ, (D*E) • (u'+e') = E • (u+e))
    (hi : IntegrableOn (fun E : ℝ => E^3 * F (E • (u+e))) (Ioi 0))
    (hb : directionalBrightness F u e ≠ 0) :
    directionalBrightness F u' e' ≠ directionalBrightness F u e := by
  intro he
  have hp := (bolometric_moment_boost F u e u' e' D hD hray hi).2.symm.trans he
  have h4 : D^4 = (1:ℝ)^4 := by
    apply mul_right_cancel₀ hb
    rw [one_pow, one_mul]
    exact hp
  exact hne ((pow_left_inj₀ hD.le zero_le_one (by decide : (4:ℕ) ≠ 0)).mp h4)

end CMBLean
