import CMBLean.ShellCharts
import CMBLean.PhotonBoost

/-! Paper 1 v5, App. I, Eq. (I2). The energy divides the derivative
after differentiation. All energies are evaluated at corresponding
labels of a single physical shell point. -/

noncomputable section
namespace CMBLean

variable {S C N : Type*}
  [NormedAddCommGroup S] [NormedSpace ℝ S]
  [NormedAddCommGroup C] [NormedSpace ℝ C]
  [NormedAddCommGroup N] [NormedSpace ℝ N]

def shellRate (E : ℝ) (f : C → ℝ) (x v : C) : ℝ :=
  shellAction f x v / E

def shellRatio (φ : C → N) (ec : C → ℝ) (en : N → ℝ) (x : C) : ℝ :=
  ec x / en (φ x)

/-- Dividing the tangent or dividing the result gives the same rate. -/
theorem normalised_tangent (E : ℝ) (f : C → ℝ) (x v : C) :
    shellAction f x (E⁻¹ • v) = shellRate E f x v := by
  simp only [shellRate, shellAction, map_smul, smul_eq_mul, div_eq_mul_inv, mul_comm]

/-- Both rates represent one affine residual A. -/
theorem normalised_residual (A a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    A / a = (a / b)⁻¹ * (A / b) := by
  rw [inv_div]
  field_simp; ring

/-- Successive changes of energy unit telescope at the same shell point. -/
theorem normalised_compose (a b d : ℝ) (ha : 0 < a) (hb : 0 < b) (_hd : 0 < d) :
    (a / b)⁻¹ * (b / d)⁻¹ = (a / d)⁻¹ := by
  simp only [inv_div]
  field_simp; ring

/-- An unchanged residual is possible precisely at equal energies or on a zero. -/
theorem normalised_unchanged (A a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    A / a = A / b ↔ A = 0 ∨ a = b := by
  constructor
  · intro h
    have h' := (div_eq_div_iff ha.ne' hb.ne').mp h
    by_cases hz : A = 0
    · exact Or.inl hz
    · exact Or.inr (mul_left_cancel₀ hz h'.symm)
  · rintro (h | h)
    · simp [h]
    · rw [h]

variable {q : C → S} {r : S → C} {Q : N → S} {R : S → N} {y : S}

theorem normalised_ratio_point (c : ShellChartAt q r y)
    (R : S → N) (ec : C → ℝ) (en : N → ℝ) :
    shellRatio (R ∘ q) ec en (r y) = ec (r y) / en (R y) := by
  unfold shellRatio
  rw [shell_transition_point c R]

theorem normalised_ratio_positive (c : ShellChartAt q r y)
    {ec : C → ℝ} {en : N → ℝ} (hc : 0 < ec (r y)) (hn : 0 < en (R y)) :
    0 < shellRatio (R ∘ q) ec en (r y) := by
  rw [normalised_ratio_point c]
  exact div_pos hc hn

/-- Eq. (I2) with energy functions on their respective label spaces.
Neither field is required to solve a transport equation. -/
theorem normalised_transport (c : ShellChartAt q r y) (n : ShellChartAt Q R y)
    (Y : S) (f : N → ℝ) (hf : DifferentiableAt ℝ f (R y))
    {ec : C → ℝ} {en : N → ℝ} (hc : 0 < ec (r y)) (hn : 0 < en (R y)) :
    shellRate (ec (r y)) (f ∘ (R ∘ q)) (r y) (shellLift r y Y) =
      (shellRatio (R ∘ q) ec en (r y))⁻¹ *
        shellRate (en (R y)) f (R y) (shellLift R y Y) := by
  unfold shellRate
  rw [shell_affine_transport c n Y f hf, normalised_ratio_point c]
  exact normalised_residual _ _ _ hc hn

/-- The same law when each coordinate tangent is supplied independently. -/
theorem normalised_representatives (c : ShellChartAt q r y) (n : ShellChartAt Q R y)
    (v : C) (w : N) (h : fderiv ℝ q (r y) v = fderiv ℝ Q (R y) w)
    (f : N → ℝ) (hf : DifferentiableAt ℝ f (R y))
    {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    shellRate a (f ∘ (R ∘ q)) (r y) v = (a / b)⁻¹ * shellRate b f (R y) w := by
  unfold shellRate
  rw [shell_affine_representatives c n v w h f hf]
  exact normalised_residual _ _ _ ha hb

/-- Pull back a prescribed normalised source as well as the field.
This is an equivalence of equations evaluated at corresponding points. -/
theorem normalised_source_iff (c : ShellChartAt q r y) (n : ShellChartAt Q R y)
    (Y : S) (f : N → ℝ) (hf : DifferentiableAt ℝ f (R y))
    {ec : C → ℝ} {en : N → ℝ} (hc : 0 < ec (r y)) (hn : 0 < en (R y))
    (source : N → ℝ) :
    shellRate (ec (r y)) (f ∘ (R ∘ q)) (r y) (shellLift r y Y) =
        (shellRatio (R ∘ q) ec en (r y))⁻¹ * (source ∘ (R ∘ q)) (r y) ↔
      shellRate (en (R y)) f (R y) (shellLift R y Y) = source (R y) := by
  have hD := inv_pos.mpr (normalised_ratio_positive c hc hn)
  have hs : (source ∘ (R ∘ q)) (r y) = source (R y) := congrArg source (shell_transition_point c R)
  rw [normalised_transport c n Y f hf hc hn, hs]
  exact ⟨fun h => mul_left_cancel₀ hD.ne' h, fun h => congrArg (fun t : ℝ => (shellRatio (R ∘ q) ec en (r y))⁻¹ * t) h⟩

/-- A common affine right-hand side is divided by each local energy once. -/
theorem normalised_affine_source (c : ShellChartAt q r y) (n : ShellChartAt Q R y)
    (Y : S) (f : N → ℝ) (hf : DifferentiableAt ℝ f (R y))
    {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (A : ℝ) (hA : shellAction f (R y) (shellLift R y Y) = A) :
    shellRate a (f ∘ (R ∘ q)) (r y) (shellLift r y Y) = A / a ∧
    shellRate b f (R y) (shellLift R y Y) = A / b ∧
    A / a = (a / b)⁻¹ * (A / b) := by
  unfold shellRate
  rw [shell_affine_transport c n Y f hf, hA]
  exact ⟨rfl, rfl, normalised_residual _ _ _ ha hb⟩

/-- A homogeneous equation cannot diagnose the power of the Doppler factor. -/
theorem normalised_collisionless_iff (c : ShellChartAt q r y) (n : ShellChartAt Q R y)
    (Y : S) (f : N → ℝ) (hf : DifferentiableAt ℝ f (R y))
    {ec : C → ℝ} {en : N → ℝ} (hc : 0 < ec (r y)) (hn : 0 < en (R y)) :
    shellRate (ec (r y)) (f ∘ (R ∘ q)) (r y) (shellLift r y Y) = 0 ↔
      shellRate (en (R y)) f (R y) (shellLift R y Y) = 0 := by
  simpa only [Function.comp_apply, mul_zero] using
    normalised_source_iff c n Y f hf hc hn (fun _ => 0)

/-- Detect precisely when omission of the inverse factor goes unnoticed. -/
theorem normalised_equal_rates_iff (c : ShellChartAt q r y) (n : ShellChartAt Q R y)
    (Y : S) (f : N → ℝ) (hf : DifferentiableAt ℝ f (R y))
    {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    shellRate a (f ∘ (R ∘ q)) (r y) (shellLift r y Y) =
      shellRate b f (R y) (shellLift R y Y) ↔
    shellAction f (R y) (shellLift R y Y) = 0 ∨ a = b := by
  unfold shellRate
  rw [shell_affine_transport c n Y f hf]
  exact normalised_unchanged _ _ _ ha hb

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
variable {g : V →L[ℝ] V →L[ℝ] ℝ} {p : V}

/-- Use energies measured on the same physical photon in both frames. -/
theorem normalised_observers (c : ShellChartAt q r y) (n : ShellChartAt Q R y)
    (Y : S) (f : N → ℝ) (hf : DifferentiableAt ℝ f (R y))
    (oc onew : RayObserver g p) :
    shellRate (photonEnergy g p oc.u) (f ∘ (R ∘ q)) (r y) (shellLift r y Y) =
      (photonEnergy g p oc.u / photonEnergy g p onew.u)⁻¹ *
        shellRate (photonEnergy g p onew.u) f (R y) (shellLift R y Y) := by
  unfold shellRate
  rw [shell_affine_transport c n Y f hf]
  exact normalised_residual _ _ _ oc.positive onew.positive

/-- Identify the denominator ratio for a finite spatial tilt using T06. -/
theorem normalised_boost_ratio (o : RayObserver g p) (e v : V)
    (hs : ∀ x y, g x y = g y x) (he : g e o.u = 0) (hv : g v o.u = 0)
    (hp : p = photonEnergy g p o.u • (o.u + e)) (hsub : g v v < 1) :
    photonEnergy g p (boostedObserver g o.u v) / photonEnergy g p o.u =
      photonBoostGamma (g v v) * (1 - g v e) ∧
    0 < photonBoostGamma (g v v) := by
  constructor
  · rw [boosted_photon_energy g p o.u e v _ hs o.unit he hv hp]
    exact (div_eq_iff o.positive.ne').mpr (by ring)
  · exact inv_pos.mpr (Real.sqrt_pos.mpr (sub_pos.mpr hsub))

/-- The v2.3.0 mixed-field example has E_C=3 and E_N=6.
The affine derivative is 12. The two rates are 4 and 2 respectively. -/
theorem normalised_mixed_test :
    shellRate 3 (shellProbe ∘ shellRescale) (2, 3) (1, 0) = 4 ∧
    shellRate 6 shellProbe (2, 6) (1, 3) = 2 ∧
    ((3 : ℝ) / 6)⁻¹ * 2 = 4 ∧ (3 : ℝ) / 6 * 2 ≠ 4 ∧ (2 : ℝ) ≠ 4 := by
  norm_num [shellRate, shell_mixed_test.1, shell_mixed_test.2.1]

end CMBLean
