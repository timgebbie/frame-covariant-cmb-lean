import CMBLean.InfiniteAngularSky
import CMBLean.SkyModeTest
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-! Analytic input to Paper 1 v5 Eq. (16). Pull directions back to a fixed
unit sphere in a transported orthonormal frame. A varying basis or density
must be differentiated separately if this identification is not made. -/

noncomputable section
namespace CMBLean
open Filter MeasureTheory Metric
open scoped Topology

/-- Apply to values or first variations on the parameter and direction domain. -/
theorem sky_tail_uniform {X F : Type*} [NormedAddCommGroup F] [CompleteSpace F]
    {f : ℕ → X → F} {s : Set X} {u : ℕ → ℝ} (hu : Summable u)
    (h : ∀ n x, x ∈ s → ‖f n x‖ ≤ u n) :
    TendstoUniformlyOn (fun (I : Finset ℕ) x => ∑ n ∈ I, f n x)
      (fun x => ∑' n, f n x) atTop s :=
  tendstoUniformlyOn_tsum hu h

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Supply the convergence hypothesis in T02 from a summable majorant
on the derivatives in the sphere chart. Only the centre values must sum. -/
theorem sky_tail_pstf {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
    (b : OrthonormalBasis (Fin 3) ℝ V) (T : (n : ℕ) → RestSpaceForm V (n+1))
    (hT : ∀ n, tensorPSTFIn b (T n) = T n) (c : ℝ)
    (φ : E → sphere (0 : V) 1) (J : E → E →L[ℝ] V) {a x : E} {R : ℝ}
    (hφ : ∀ y ∈ ball a R, HasFDerivAt (fun z => (φ z : V)) (J y) y)
    (ha : Summable (fun n => diagonal (T n) (φ a)))
    {u : ℕ → ℝ} (hu : Summable u)
    (hb : ∀ n y, y ∈ ball a R → ‖(diagonalDeriv (T n) (φ y)).comp (J y)‖ ≤ u n)
    (hx : x ∈ ball a R) (v : E) (K : V) (hv : J x v = screen (φ x : V) K) :
    HasFDerivAt (fun y => c + ∑' n, tensorPairing b (angularPSTF b (n+1) (φ y)) (T n))
      (∑' n, (diagonalDeriv (T n) (φ x)).comp (J x)) x ∧
    HasSum (fun n => (n+1) • tensorPairing b (angularPSTF b n (φ x)) ((T n).curryLeft K) -
      inner (𝕜 := ℝ) (φ x : V) K * ((n+1) • tensorPairing b (angularPSTF b (n+1) (φ x)) (T n)))
      ((∑' n, (diagonalDeriv (T n) (φ x)).comp (J x)) v) := by
  have h := sky_tail_uniform
    (f := fun n y => (diagonalDeriv (T n) (φ y)).comp (J y)) hu hb
  exact infinite_pstf_sky_screen_derivative b T hT c φ J hφ ha
    (fun y => ∑' n, (diagonalDeriv (T n) (φ y)).comp (J y))
    h.tendstoLocallyUniformlyOn hx v K hv

private theorem tail_test_continuous {l : ℕ} (U : RestSpaceForm V l) :
    Continuous (fun e : sphere (0 : V) 1 => diagonal U e.val) := by
  have h : Continuous (diagonal U) :=
    continuous_iff_continuousAt.mpr fun x => (diagonal_hasFDerivAt U x).continuousAt
  exact h.comp continuous_subtype_val

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

/-- Test the sum against a fixed rank and tensor with the manuscript
normalisation. The net ranges over all finite sets of input modes. -/
theorem sky_tail_projection {l : ℕ} (U : RestSpaceForm V l)
    (f : ℕ → V → ℝ) (hc : ∀ n, Continuous (fun e : sphere (0 : V) 1 => f n e.val))
    {u : ℕ → ℝ} (hu : Summable u)
    (hb : ∀ n (e : sphere (0 : V) 1), ‖f n e.val‖ ≤ u n) :
    HasSum (fun n => skyModeTest U (f n)) (skyModeTest U (fun e => ∑' n, f n e)) := by
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  have ht := tail_test_continuous U
  unfold skyModeTest
  apply HasSum.div_const
  refine hasSum_integral_of_dominated_convergence
    (F := fun n (e : sphere (0 : V) 1) => f n e.val * diagonal U e.val)
    (f := fun e => (∑' n, f n e.val) * diagonal U e.val)
    (fun n e => u n * ‖diagonal U e.val‖)
    (fun n => ((hc n).mul ht).aestronglyMeasurable) ?_ ?_ ?_ ?_
  · intro n
    filter_upwards with e
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_right (hb n e) (norm_nonneg _)
  · exact Eventually.of_forall fun e => hu.mul_right _
  · simp only [tsum_mul_right]
    exact (continuous_const.mul ht.norm).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  · filter_upwards with e
    have h : Summable (fun n => f n e.val) := .of_norm_bounded u hu (fun n => hb n e)
    exact h.hasSum.mul_right _

/-- Along a transported frame parameter, a fixed test commutes with the
first derivative. Both projections are limits of finite-mode sums. -/
theorem sky_tail_projected_derivative {l : ℕ} (U : RestSpaceForm V l)
    (f d : ℕ → ℝ → V → ℝ) {x R : ℝ} (hR : 0 < R)
    (hf : ∀ n t, t ∈ ball x R → Continuous (fun e : sphere (0 : V) 1 => f n t e.val))
    (hd : ∀ n t, t ∈ ball x R → Continuous (fun e : sphere (0 : V) 1 => d n t e.val))
    (hder : ∀ n t, t ∈ ball x R → ∀ e : sphere (0 : V) 1,
      HasDerivAt (fun z => f n z e.val) (d n t e.val) t)
    {u w : ℕ → ℝ} (hu : Summable u) (hw : Summable w)
    (hfu : ∀ n t, t ∈ ball x R → ∀ e : sphere (0 : V) 1, ‖f n t e.val‖ ≤ u n)
    (hdw : ∀ n t, t ∈ ball x R → ∀ e : sphere (0 : V) 1, ‖d n t e.val‖ ≤ w n) :
    HasDerivAt (fun t => skyModeTest U (fun e => ∑' n, f n t e))
      (skyModeTest U (fun e => ∑' n, d n x e)) x ∧
    HasSum (fun n => skyModeTest U (f n x)) (skyModeTest U (fun e => ∑' n, f n x e)) ∧
    HasSum (fun n => skyModeTest U (d n x)) (skyModeTest U (fun e => ∑' n, d n x e)) := by
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  have hx : x ∈ ball x R := mem_ball_self hR
  refine ⟨?_, sky_tail_projection U (fun n => f n x) (fun n => hf n x hx) hu (fun n => hfu n x hx),
    sky_tail_projection U (fun n => d n x) (fun n => hd n x hx) hw (fun n => hdw n x hx)⟩
  have ht := tail_test_continuous U
  have hc (t : ℝ) (h : t ∈ ball x R) :
      Continuous (fun e : sphere (0 : V) 1 => (∑' n, f n t e.val) * diagonal U e.val) :=
    (continuous_tsum (f := fun n (e : sphere (0 : V) 1) => f n t e.val)
      (fun n => hf n t h) hu (fun n => hfu n t h)).mul ht
  have hdc := continuous_tsum (f := fun n (e : sphere (0 : V) 1) => d n x e.val)
    (fun n => hd n x hx) hw (fun n => hdw n x hx)
  have h := hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F := fun t (e : sphere (0 : V) 1) => (∑' n, f n t e.val) * diagonal U e.val)
    (F' := fun t (e : sphere (0 : V) 1) => (∑' n, d n t e.val) * diagonal U e.val)
    (μ := sphereArea V) (x₀ := x) (bound := fun e => (∑' n, w n) * ‖diagonal U e.val‖)
    hR (by
      filter_upwards [ball_mem_nhds x hR] with t ht'
      exact (hc t ht').aestronglyMeasurable)
    ((hc x hx).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    (hdc.mul ht).aestronglyMeasurable
    (by
      filter_upwards with e
      intro t ht'
      have hn : Summable (fun n => ‖d n t e.val‖) :=
        .of_nonneg_of_le (fun _ => norm_nonneg _) (fun n => hdw n t ht' e) hw
      rw [norm_mul]
      exact mul_le_mul_of_nonneg_right
        ((norm_tsum_le_tsum_norm hn).trans (hn.tsum_le_tsum (fun n => hdw n t ht' e) hw))
        (norm_nonneg _))
    ((continuous_const.mul ht.norm).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _))
    (by
      filter_upwards with e
      intro t ht'
      have h0 : Summable (fun n => f n x e.val) :=
        .of_norm_bounded u hu (fun n => hfu n x hx e)
      exact (hasDerivAt_tsum_of_isPreconnected (g := fun n z => f n z e.val)
        (g' := fun n z => d n z e.val) hw isOpen_ball (convex_ball x R).isPreconnected
        (fun n z hz => hder n z hz e) (fun n z hz => hdw n z hz e) hx h0 ht').mul_const _)
  exact h.2.div_const (skyDelta l)

/-- Small amplitude alone gives no derivative bound tending to zero.
Take the positive frequency to infinity and evaluate at the origin. -/
theorem sky_tail_amplitude_control (k : ℝ) (hk : 0 < k) :
    (∀ t : ℝ, |Real.sin (k*t) / k| ≤ 1/k) ∧
    HasDerivAt (fun t : ℝ => Real.sin (k*t) / k) 1 0 := by
  constructor
  · intro t
    rw [abs_div, abs_of_pos hk]
    exact div_le_div_of_nonneg_right (Real.abs_sin_le_one _) hk.le
  · have h := (((hasDerivAt_id' (0 : ℝ)).const_mul k).sin).div_const k
    simpa only [mul_zero, Real.cos_zero, one_mul, mul_one, div_self hk.ne'] using h

end CMBLean

