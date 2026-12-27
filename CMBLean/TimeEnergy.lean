import CMBLean.SkyObservation
import CMBLean.FixedEndpoint
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.LHopital
import Mathlib.Analysis.Calculus.Deriv.Pow

/-! Paper 1 v5 App. G. The background is a function of emission time
and energy. These are arguments of the background, not extra entries
in Tab. IV. The spectral response precedes any energy integration. -/

noncomputable section
namespace CMBLean
open Filter Topology Set

abbrev TimeEnergyPoint := ℝ × ℝ

/-- Contraction with the two partial derivatives in the (t,E) chart. -/
def backgroundLinear (B : TimeEnergyPoint → ℝ) (x v : TimeEnergyPoint) : ℝ :=
  v.1 * fderiv ℝ B x (1,0) + v.2 * fderiv ℝ B x (0,1)

/-- The quadratic coefficient for a path with first velocity v and
second derivative 2w. The mixed product occurs once. -/
def backgroundQuadratic (B : TimeEnergyPoint → ℝ) (x v w : TimeEnergyPoint) : ℝ :=
  let H := fderiv ℝ (fderiv ℝ B) x
  backgroundLinear B x w + v.1^2 * H (1,0) (1,0) / 2 +
    v.1 * v.2 * H (1,0) (0,1) + v.2^2 * H (0,1) (0,1) / 2

private theorem te_resolve {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (A : TimeEnergyPoint →L[ℝ] F) (v : TimeEnergyPoint) :
    A v = v.1 • A (1,0) + v.2 • A (0,1) := by
  have h : v = v.1 • ((1,0) : TimeEnergyPoint) + v.2 • ((0,1) : TimeEnergyPoint) := by
    ext <;> simp
  exact (congrArg A h).trans (by rw [map_add, map_smul, map_smul])

private theorem te_linear (B : TimeEnergyPoint → ℝ) (x v : TimeEnergyPoint) :
    fderiv ℝ B x v = backgroundLinear B x v := by
  simpa only [backgroundLinear, smul_eq_mul] using te_resolve (fderiv ℝ B x) v

/-- Independent time and energy paths, differentiated at the same event. -/
theorem time_energy_variation (B : TimeEnergyPoint → ℝ) (t E : ℝ → ℝ)
    (a b : ℝ) (ht : HasDerivAt t a 0) (he : HasDerivAt E b 0)
    (hB : DifferentiableAt ℝ B (t 0, E 0)) :
    HasDerivAt (fun s => B (t s, E s)) (backgroundLinear B (t 0,E 0) (a,b)) 0 := by
  rw [← te_linear]
  exact hB.hasFDerivAt.comp_hasDerivAt 0 (ht.prodMk he)

/-- A fractional shift b gives the absolute energy variation E b.
This identity applies pointwise to a spectrum before integration. -/
theorem time_energy_fractional (B : TimeEnergyPoint → ℝ) (t E a b : ℝ)
    (hB : DifferentiableAt ℝ B (t,E)) :
    HasDerivAt (fun s : ℝ => B (t+s*a, E*(1+s*b)))
      (a * fderiv ℝ B (t,E) (1,0) + b * (E * fderiv ℝ B (t,E) (0,1))) 0 := by
  have h := hasDerivAt_id' (0 : ℝ)
  have ht : HasDerivAt (fun s : ℝ => t+s*a) a 0 := by
    simpa using (h.mul_const a).const_add t
  have he : HasDerivAt (fun s : ℝ => E*(1+s*b)) (E*b) 0 := by
    simpa using ((h.mul_const b).const_add 1).const_mul E
  have hb : DifferentiableAt ℝ B (t+0*a,E*(1+0*b)) := by simpa using hB
  have hh := time_energy_variation B _ _ _ _ ht he hb
  simp only [backgroundLinear, zero_mul, add_zero, mul_one] at hh
  rw [show b * (E * fderiv ℝ B (t,E) (0,1)) = E*b * fderiv ℝ B (t,E) (0,1) by ring]
  exact hh

/-- Fixing the two arguments kills every pure angular or transverse
variation in an arbitrary local chart, without any smoothness of B. -/
theorem time_energy_fixed_slots {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (B : TimeEnergyPoint → ℝ) (x : TimeEnergyPoint) (y : X) :
    HasFDerivAt (fun _ : X => B x) (0 : X →L[ℝ] ℝ) y :=
  hasFDerivAt_const (B x) y

/-- A vanishing time partial suffices for the first variation at one event. -/
theorem time_energy_no_time (B : TimeEnergyPoint → ℝ) (x v : TimeEnergyPoint)
    (h : fderiv ℝ B x (1,0) = 0) :
    backgroundLinear B x v = v.2 * fderiv ℝ B x (0,1) := by
  simp [backgroundLinear, h]

/-- Recover T20 in its own energy chart, with arbitrary time motion. -/
theorem time_energy_static (F : ℝ → ℝ) (x w : SkyArguments) (t a : ℝ)
    (hf : DifferentiableAt ℝ F (x 5)) :
    backgroundLinear (fun z => F z.2) (t, x 5) (a, w 5) = deriv F (x 5) * w 5 := by
  have ht : HasDerivAt (fun s : ℝ => t+s*a) a 0 := by
    simpa using ((hasDerivAt_id' (0 : ℝ)).mul_const a).const_add t
  have he : HasDerivAt (fun s : ℝ => (x + s • w) 5) (w 5) 0 := by
      change HasDerivAt (fun s : ℝ => x 5 + s * w 5) (w 5) 0
      simpa using ((hasDerivAt_id' (0 : ℝ)).mul_const (w 5)).const_add (x 5)
  have hb : DifferentiableAt ℝ (fun z : TimeEnergyPoint => F z.2) (t,x 5) :=
    hf.comp (t,x 5) differentiableAt_snd
  have hc : DifferentiableAt ℝ (fun z : TimeEnergyPoint => F z.2)
      (t + 0*a, (x + (0:ℝ) • w) 5) := by simpa using hb
  have hv := time_energy_variation (fun z => F z.2) _ _ _ _ ht he hc
  have h := hv.unique (sky_background_energy F x w hf)
  simpa using h

private theorem te_second_limit (f g : ℝ → ℝ) (q : ℝ)
    (hf : ∀ᶠ s in 𝓝 0, HasDerivAt f (g s) s) (hg : HasDerivAt g q 0) :
    Tendsto (fun s => (f s - f 0 - s*g 0)/s^2) (𝓝[≠] 0) (𝓝 (q/2)) := by
  have hn : ∀ᶠ s in 𝓝 0, HasDerivAt (fun r => f r - f 0 - r*g 0) (g s - g 0) s := by
    filter_upwards [hf] with s hs
    simpa using (hs.sub_const (f 0)).sub ((hasDerivAt_id' s).mul_const (g 0))
  have hd (s : ℝ) : HasDerivAt (fun r : ℝ => r^2) (2*s) s := by
    simpa using (hasDerivAt_id' s).pow 2
  refine HasDerivAt.lhopital_zero_nhdsNE (f := fun s => f s - f 0 - s*g 0)
    (g := fun s => s^2) (f' := fun s => g s - g 0)
    (g' := fun s => 2*s) (hn.filter_mono nhdsWithin_le_nhds)
    (Eventually.of_forall hd) ?_ ?_ ?_ ?_
  · filter_upwards [self_mem_nhdsWithin] with s hs
    exact mul_ne_zero (by norm_num) (show s ≠ 0 from hs)
  · have hz := hn.self_of_nhds.continuousAt.tendsto
    apply Tendsto.mono_left _ nhdsWithin_le_nhds
    simpa using hz
  · apply Tendsto.mono_left _ nhdsWithin_le_nhds
    simpa using (hd 0).continuousAt.tendsto
  · apply (hg.tendsto_slope_zero.div_const 2).congr'
    filter_upwards [self_mem_nhdsWithin] with s hs
    have h : s ≠ 0 := hs
    simp only [zero_add, smul_eq_mul]
    field_simp <;> ring

private theorem te_hessian (B : TimeEnergyPoint → ℝ) (x v w : TimeEnergyPoint)
    (hB : ∀ᶠ y in 𝓝 x, DifferentiableAt ℝ B y)
    (h₂ : DifferentiableAt ℝ (fderiv ℝ B) x) :
    (fderiv ℝ (fderiv ℝ B) x v v + fderiv ℝ B x ((2:ℝ) • w))/2 =
      backgroundQuadratic B x v w := by
  let H := fderiv ℝ (fderiv ℝ B) x
  have hs : H (0,1) (1,0) = H (1,0) (0,1) :=
    second_derivative_symmetric_of_eventually (hB.mono fun _ h => h.hasFDerivAt)
      h₂.hasFDerivAt (0,1) (1,0)
  have hq : H v v = v.1 * (v.1 * H (1,0) (1,0) + v.2 * H (1,0) (0,1)) +
      v.2 * (v.1 * H (0,1) (1,0) + v.2 * H (0,1) (0,1)) := by
    rw [te_resolve H v]
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
      te_resolve (H (1,0)) v, te_resolve (H (0,1)) v, smul_eq_mul]
  rw [hs] at hq
  change (H v v + fderiv ℝ B x ((2:ℝ) • w))/2 = _
  rw [hq, map_smul, smul_eq_mul, te_linear B x w]
  unfold backgroundQuadratic
  dsimp only [H]
  ring

/-- The second-order Taylor limit needs only local data. The derivative
of the path is u near zero and its second derivative is 2w at zero.
Differentiability on a compact neighbourhood suffices for the first premise. -/
theorem time_energy_taylor (B : TimeEnergyPoint → ℝ) (γ u : ℝ → TimeEnergyPoint)
    (w : TimeEnergyPoint) (hB : ∀ᶠ y in 𝓝 (γ 0), DifferentiableAt ℝ B y)
    (h₂ : DifferentiableAt ℝ (fderiv ℝ B) (γ 0))
    (hγ : ∀ᶠ s in 𝓝 0, HasDerivAt γ (u s) s) (hu : HasDerivAt u ((2:ℝ) • w) 0) :
    Tendsto (fun s => (B (γ s) - B (γ 0) - s * backgroundLinear B (γ 0) (u 0))/s^2)
      (𝓝[≠] 0) (𝓝 (backgroundQuadratic B (γ 0) (u 0) w)) := by
  have h0 := hγ.self_of_nhds
  let g := fun s => fderiv ℝ B (γ s) (u s)
  have hf : ∀ᶠ s in 𝓝 0, HasDerivAt (fun t => B (γ t)) (g s) s := by
    filter_upwards [hγ, h0.continuousAt.tendsto.eventually hB] with s hs hb
    exact hb.hasFDerivAt.comp_hasDerivAt s hs
  have hg := (h₂.hasFDerivAt.comp_hasDerivAt 0 h0).clm_apply hu
  have ht := te_second_limit (fun t => B (γ t)) g _ hf hg
  change Tendsto (fun s => (B (γ s) - B (γ 0) - s * g 0)/s^2)
    (𝓝[≠] 0) (𝓝 ((fderiv ℝ (fderiv ℝ B) (γ 0) (u 0) (u 0) +
      fderiv ℝ B (γ 0) ((2:ℝ) • w))/2)) at ht
  rw [te_hessian B (γ 0) (u 0) w hB h₂] at ht
  rw [← te_linear]
  exact ht

/-- For B(t,E)=tE both pure second partials vanish. The affine path
leaves the mixed coefficient even when both pure terms are absent. -/
theorem time_energy_product (t E a b : ℝ) :
    ∀ s : ℝ, s ≠ 0 →
      ((t+s*a)*(E+s*b) - t*E - s*(E*a+t*b))/s^2 = a*b := by
  intro s hs
  field_simp
  <;> ring

/-- The background acts through second order, whereas the first-order
anisotropy samples only the first map velocity. Keep intrinsic emission
and the separate collision input out of the map coefficient. -/
theorem time_energy_separation (B : TimeEnergyPoint → ℝ) (γ u : ℝ → TimeEnergyPoint)
    (w : TimeEnergyPoint) (hB : ∀ᶠ y in 𝓝 (γ 0), DifferentiableAt ℝ B y)
    (h₂ : DifferentiableAt ℝ (fderiv ℝ B) (γ 0))
    (hγ : ∀ᶠ s in 𝓝 0, HasDerivAt γ (u s) s) (hu : HasDerivAt u ((2:ℝ) • w) 0)
    (F : SkyArguments → ℝ) (η : ℝ → SkyArguments) (v : SkyArguments)
    (emission collision : ℝ) (hF : DifferentiableAt ℝ F (η 0)) (hη : HasDerivAt η v 0) :
    Tendsto (fun s => (B (γ s) + s * F (η s) + s^2 * (emission + collision) -
      B (γ 0) - s * (backgroundLinear B (γ 0) (u 0) + F (η 0)))/s^2 -
      emission - collision) (𝓝[≠] 0)
      (𝓝 (backgroundQuadratic B (γ 0) (u 0) w + fderiv ℝ F (η 0) v)) := by
  have hb := time_energy_taylor B γ u w hB h₂ hγ hu
  have hf := sky_retained_map F η v emission collision hF hη
  apply (hb.add hf).congr'
  filter_upwards [self_mem_nhdsWithin] with s hs
  have h : s ≠ 0 := hs
  field_simp <;> ring

/-- Fixed physical receiver, common selected rays and a supplied
positive energy relabelling. Differentiate the *integrated* third moment
only after identifying it pointwise by T10 and applying T07. -/
theorem time_energy_receiver {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [NormedAddCommGroup W] [InnerProductSpace ℝ W]
    (u : V) (e : W → V) (x : W) (hx : inner (𝕜 := ℝ) x x = 1)
    (f g : ℝ → V → ℝ) (c : ∀ s, ReceiverComparison u e (f s) (g s))
    (U A : ℝ → V) (D : ℝ → ℝ) (p q : ℝ)
    (hd : ∀ s, 0 < D s) (hr : ∀ s E : ℝ, (D s*E) • (U s+A s) = E • (u+e x))
    (hD : HasDerivAt D p 0)
    (hf : HasDerivAt (fun s => directionalBrightness (f s) u (e x)) q 0) :
    HasDerivAt (fun s => directionalBrightness (g s) (U s) (A s))
      (4 * (D 0)^3 * p * directionalBrightness (f 0) u (e x) + (D 0)^4 * q) 0 := by
  have heq : (fun s => directionalBrightness (g s) (U s) (A s)) =
      fun s => (D s)^4 * directionalBrightness (f s) u (e x) := by
    funext s
    rw [(bolometric_moment_boost (g s) u (e x) (U s) (A s) (D s)
      (hd s) (hr s) ((c s).moment x hx).2).2, fixed_receiver_brightness (c s) x hx]
  rw [heq]
  simpa using (hD.pow 4).mul hf

end CMBLean
