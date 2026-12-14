import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic

noncomputable section
namespace CMBLean
open Filter Topology

/-- Table IV, in order: x⊥ (0,1), χ (2), intrinsic direction (3,4),
fractional energy (5), receiver transverse (6,7) and longitudinal (8)
velocity. Coordinates and their variations are signed in the chosen chart. -/
abbrev SkyArguments := Fin 9 → ℝ

def skyAxis (i : Fin 9) : SkyArguments := Pi.single i 1

def skyPartial (F : SkyArguments → ℝ) (x : SkyArguments) (i : Fin 9) :=
  fderiv ℝ F x (skyAxis i)

/-- Exactly the two screen pairs. A second source uses the same slots with
its own displacement. The sum need not be nonzero. -/
def skyScreen (F : SkyArguments → ℝ) (x v : SkyArguments) :=
  (v 0 * skyPartial F x 0 + v 1 * skyPartial F x 1) +
  (v 6 * skyPartial F x 6 + v 7 * skyPartial F x 7)

theorem sky_nine_slots (F : SkyArguments → ℝ) (x v : SkyArguments) :
    fderiv ℝ F x v = skyScreen F x v +
      (v 2 * skyPartial F x 2 + v 3 * skyPartial F x 3 + v 4 * skyPartial F x 4 +
       v 5 * skyPartial F x 5 + v 8 * skyPartial F x 8) := by
  have hv : (∑ i : Fin 9, v i • skyAxis i) = v := by
    funext j
    simp [Finset.sum_apply, skyAxis, Pi.single_apply]
  calc
    _ = fderiv ℝ F x (∑ i : Fin 9, v i • skyAxis i) := congrArg (fderiv ℝ F x) hv.symm
    _ = ∑ i : Fin 9, v i * skyPartial F x i := by
      rw [map_sum]
      simp only [map_smul, smul_eq_mul, skyPartial]
    _ = _ := by
      simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty, add_zero, skyScreen]
      change v 0 * skyPartial F x 0 + (v 1 * skyPartial F x 1 +
        (v 2 * skyPartial F x 2 + (v 3 * skyPartial F x 3 +
        (v 4 * skyPartial F x 4 + (v 5 * skyPartial F x 5 +
        (v 6 * skyPartial F x 6 + (v 7 * skyPartial F x 7 + v 8 * skyPartial F x 8))))))) = _
      ring

/-- The mixed coefficient of the first-order field times the first-order
map shift. Intrinsic second-order emission and the separate collision
source enter additively and are removed before classifying the map. -/
theorem sky_retained_map (F : SkyArguments → ℝ) (γ : ℝ → SkyArguments)
    (v : SkyArguments) (emission collision : ℝ)
    (hF : DifferentiableAt ℝ F (γ 0)) (hγ : HasDerivAt γ v 0) :
    Tendsto (fun t : ℝ =>
      (t * F (γ t) + t^2 * (emission + collision) - t * F (γ 0)) / t^2 -
        emission - collision) (𝓝[≠] 0) (𝓝 (fderiv ℝ F (γ 0) v)) := by
  have hd := (hF.hasFDerivAt.comp_hasDerivAt 0 hγ).tendsto_slope_zero
  apply hd.congr'
  filter_upwards [self_mem_nhdsWithin] with t ht
  have ht' : t ≠ 0 := ht
  simp only [zero_add, Function.comp_apply, smul_eq_mul]
  field_simp
  <;> ring

/-- Homogeneity and isotropy are imposed by factoring the background
through energy. Even a second-order shift w can only probe that slot. -/
theorem sky_background_energy (B : ℝ → ℝ) (x w : SkyArguments)
    (hB : DifferentiableAt ℝ B (x 5)) :
    HasDerivAt (fun t : ℝ => B ((x + t • w) 5)) (deriv B (x 5) * w 5) 0 := by
  have hw : HasDerivAt (fun t : ℝ => x 5 + t * w 5) (w 5) 0 := by
    simpa using (((hasDerivAt_id' (0 : ℝ)).mul_const (w 5)).const_add (x 5))
  have hb : HasDerivAt B (deriv B (x 5)) (x 5 + 0 * w 5) := by
    simpa using hB.hasDerivAt
  exact hb.comp 0 hw

/-- Tight-coupling hypothesis in a baryon-frame great-circle chart.
An intrinsic monopole, dipole and quadrupole restrict locally to these
frequencies. Only the odd amplitudes contribute at the chart origin. -/
def SkyLowEmission (F : SkyArguments → ℝ) (x : SkyArguments) (i : Fin 9) (M : ℝ) : Prop :=
  ∃ a b c d e : ℝ, |b| ≤ M ∧ |d| ≤ M ∧
    ∀ᶠ t : ℝ in 𝓝 0, F (x + t • skyAxis i) =
      a + b * Real.sin t + c * Real.cos t + d * Real.sin (2*t) + e * Real.cos (2*t)

theorem sky_low_emission_bound (F : SkyArguments → ℝ) (x : SkyArguments)
    (i : Fin 9) (M : ℝ) (hF : DifferentiableAt ℝ F x) (h : SkyLowEmission F x i M) :
    |skyPartial F x i| ≤ 3 * M := by
  obtain ⟨a,b,c,d,e,hb,hd,hp⟩ := h
  have ht := hasDerivAt_id' (0 : ℝ)
  have h₂ := ht.const_mul 2
  have hs := ((((hasDerivAt_const (0 : ℝ) a).add (ht.sin.const_mul b)).add
    (ht.cos.const_mul c)).add (h₂.sin.const_mul d)).add (h₂.cos.const_mul e)
  have hp' : HasDerivAt (fun t : ℝ => F (x + t • skyAxis i)) (b + 2*d) 0 := by
    convert hs.congr_of_eventuallyEq hp using 1
    simp
    <;> ring
  have hx : HasDerivAt (fun t : ℝ => x + t • skyAxis i) (skyAxis i) 0 := by
    simpa using ((ht.smul_const (skyAxis i)).const_add x)
  have hf := hF.hasFDerivAt.comp_hasDerivAt_of_eq 0 hx (by simp)
  have heq : skyPartial F x i = b + 2*d := hf.unique hp'
  rw [heq]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
  linarith

/-- The observed rank n is independent of the intrinsic rank cut.
The shifts are fixed as n varies. The remaining five slots have a
uniform bound even if the two screen gradients are unbounded. -/
theorem sky_enhanced_classification (F : ℕ → SkyArguments → ℝ) (x v : SkyArguments)
    (n₀ : ℕ) (R M E L : ℝ)
    (hf : ∀ n ≥ n₀, DifferentiableAt ℝ (F n) x)
    (hrad : ∀ n ≥ n₀, |skyPartial (F n) x 2| ≤ R)
    (htight : ∀ n ≥ n₀, ∀ i : Fin 9, i = 3 ∨ i = 4 → SkyLowEmission (F n) x i M)
    (henergy : ∀ n ≥ n₀, |skyPartial (F n) x 5| ≤ E)
    (hmod : ∀ n ≥ n₀, |skyPartial (F n) x 8| ≤ L) :
    ∀ n ≥ n₀, |fderiv ℝ (F n) x v - skyScreen (F n) x v| ≤
      |v 2| * R + |v 3| * (3*M) + |v 4| * (3*M) + |v 5| * E + |v 8| * L := by
  intro n hn
  have h₃ := sky_low_emission_bound (F n) x 3 M (hf n hn) (htight n hn 3 (.inl rfl))
  have h₄ := sky_low_emission_bound (F n) x 4 M (hf n hn) (htight n hn 4 (.inr rfl))
  rw [sky_nine_slots, add_sub_cancel_left]
  have step (a b A B : ℝ) (ha : |a| ≤ A) (hb : |b| ≤ B) : |a+b| ≤ A+B :=
    (abs_add_le a b).trans (add_le_add ha hb)
  refine step _ _ _ _ (step _ _ _ _ (step _ _ _ _ (step _ _ _ _ ?_ ?_) ?_) ?_) ?_
  · rw [abs_mul]; exact mul_le_mul_of_nonneg_left (hrad n hn) (abs_nonneg _)
  · rw [abs_mul]; exact mul_le_mul_of_nonneg_left h₃ (abs_nonneg _)
  · rw [abs_mul]; exact mul_le_mul_of_nonneg_left h₄ (abs_nonneg _)
  · rw [abs_mul]; exact mul_le_mul_of_nonneg_left (henergy n hn) (abs_nonneg _)
  · rw [abs_mul]; exact mul_le_mul_of_nonneg_left (hmod n hn) (abs_nonneg _)

/-- Transfer the uniform estimate to the coefficient of linear rank growth. -/
theorem sky_screen_asymptotic (F : ℕ → SkyArguments → ℝ) (x v : SkyArguments)
    (n₀ : ℕ) (B : ℝ)
    (h : ∀ n ≥ n₀, |fderiv ℝ (F n) x v - skyScreen (F n) x v| ≤ B) :
    Tendsto (fun n : ℕ => (fderiv ℝ (F n) x v - skyScreen (F n) x v) / (n : ℝ))
      atTop (𝓝 0) := by
  refine tendsto_bdd_div_atTop_nhds_zero (b := -B) (B := B) ?_ ?_
    tendsto_natCast_atTop_atTop
  · filter_upwards [eventually_ge_atTop n₀] with n hn
    exact (abs_le.mp (h n hn)).1
  · filter_upwards [eventually_ge_atTop n₀] with n hn
    exact (abs_le.mp (h n hn)).2

end CMBLean
