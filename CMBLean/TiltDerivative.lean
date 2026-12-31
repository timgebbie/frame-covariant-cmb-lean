import CMBLean.TransportMoment
import CMBLean.MultipoleRelabelling
import Mathlib.Analysis.Calculus.Taylor

/-! Paper 1 v5 (v1.2.5), App. I, Eq. (I5). Differentiate the two
sides of (I4) on the same ray, then hold the input field fixed.
The real tilt parameter is distinct from the affine ray parameter. -/

noncomputable section
namespace CMBLean
open Filter Set
open scoped Topology

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- Forward sky map and energy of a unit-energy photon at one direction. -/
structure TiltLabel (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℝ V] where
  e : V
  v : V
  w : ℝ
  D : ℝ → ℝ
  label : ℝ → V
  energy : D 0 = 1
  doppler : HasDerivAt D (-w) 0
  origin : label 0 = e
  forward : HasDerivAt label (-screen e v) 0

/-- Obtain both tangents from the T06 boost without a temperature assumption. -/
theorem tilt_photon {M : Type*} [NormedAddCommGroup M] [NormedSpace ℝ M]
    (g : M →L[ℝ] M →L[ℝ] ℝ) (u e v : M) (r : M →L[ℝ] V)
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1) (he : g e u = 0)
    (hv : g v u = 0) (hr : r u = 0)
    (hpair : inner (𝕜 := ℝ) (r v) (r e) = g v e) :
    let obs := fun t : ℝ => boostedObserver g u (t • v)
    let D := fun t => photonEnergy g (u+e) (obs t)
    let y := fun t => r (photonDirection (D t) (u+e) (obs t))
    D 0 = 1 ∧ HasDerivAt D (-(g v e)) 0 ∧ y 0 = r e ∧
      HasDerivAt y (-screen (r e) (r v)) 0 := by
  intro obs D y
  have hz : D 0 = 1 := by
    unfold D obs
    rw [boosted_photon_energy g (u+e) u e ((0 : ℝ) • v) 1 hs hu he (by simp) (by simp)]
    simp [photonBoostGamma]
  obtain ⟨hD, hd⟩ := photon_boost_first_variation g (u+e) u e v 1 hs hu he hv
    (by norm_num) (by simp)
  refine ⟨hz, by simpa only [neg_mul, one_mul] using hD, ?_, ?_⟩
  · dsimp only [y, photonDirection]
    rw [hz]
    simp [obs, boostedObserver, photonBoostGamma]
  · have h := r.hasFDerivAt.comp_hasDerivAt (0:ℝ) hd
    have hx : r (-v + g v e • (u+e)) = -screen (r e) (r v) := by
      rw [screen, real_inner_comm, hpair]
      simp only [map_add, map_smul, map_neg, hr, zero_add]
      abel
    rw [hx] at h
    exact h

/-- T27 in a form usable at each tilt. The affine parameter is s. -/
theorem tilt_ray_weights {C N A B τ : ℝ → ℝ} {s q zC zN a b : ℝ}
    (hc : 0 < C s) (hn : 0 < N s)
    (dc : HasDerivAt C (-((C s)^2) * zC) s) (dn : HasDerivAt N (-((N s)^2) * zN) s)
    (ha : HasDerivAt A a s) (hb : HasDerivAt B b s)
    (hp : ∀ᶠ x in 𝓝 s, A x = (C x / N x) ^ 4 * B x)
    (ht : τ q = s) (hτ : HasDerivAt τ (C s)⁻¹ q) :
    A s = (C s / N s) ^ 4 * B s ∧
      a / C s + 4 * zC * A s = (C s / N s) ^ 3 * (b / N s + 4 * zN * B s) :=
  ⟨hp.self_of_nhds, moment_identity hc hn dc dn ha hb hp ht hτ⟩

def tiltAngular (l : TiltLabel V) (F : ℝ × V → ℝ) : ℝ :=
  fderiv ℝ (fun x => F (0,x)) l.e (screen l.e l.v)

theorem tilt_power (l : TiltLabel V) (k : ℕ) (a : ℝ) :
    HasDerivAt (fun t => l.D t ^ k * a) (-((k : ℝ) * l.w * a)) 0 := by
  convert (l.doppler.pow k).mul_const a using 1
  rw [l.energy, one_pow]
  ring

/-- Undo the forward label motion by T09. This fixes the sign of g. -/
theorem tilt_fixed (l : TiltLabel V) (k : ℕ) (a : ℝ) (F : ℝ × V → ℝ)
    (hf : DifferentiableAt ℝ F (0,l.e))
    (h : ∀ᶠ t in 𝓝 (0:ℝ), F (t,l.label t) = l.D t ^ k * a) :
    HasDerivAt (fun t => F (t,l.e)) (tiltAngular l F - (k : ℝ) * l.w * a) 0 := by
  have he : (fun t => F (t,l.label t)) =ᶠ[𝓝 (0:ℝ)] (fun t => l.D t ^ k * a) := h
  have hd := fixed_label_variation F l.label l.e l.v _ hf l.origin l.forward
    ((tilt_power l k a).congr_of_eventuallyEq he)
  rw [sub_eq_add_neg, add_comm]
  exact hd

theorem tilt_brightness (l : TiltLabel V) (a : ℝ) (F : ℝ × V → ℝ)
    (hf : DifferentiableAt ℝ F (0,l.e))
    (h : ∀ᶠ t in 𝓝 (0:ℝ), F (t,l.label t) = l.D t ^ 4 * a) :
    HasDerivAt (fun t => F (t,l.e)) (tiltAngular l F - 4 * l.w * a) 0 := by
  simpa using tilt_fixed l 4 a F hf h

theorem tilt_residual (l : TiltLabel V) (a : ℝ) (F : ℝ × V → ℝ)
    (hf : DifferentiableAt ℝ F (0,l.e))
    (h : ∀ᶠ t in 𝓝 (0:ℝ), F (t,l.label t) = l.D t ^ 3 * a) :
    HasDerivAt (fun t => F (t,l.e)) (tiltAngular l F - 3 * l.w * a) 0 := by
  simpa using tilt_fixed l 3 a F hf h

/-- Identify the strong derivative from separating readings. Mere pointwise
differentiability is insufficient. X may include neighbouring ranks. -/
theorem tilt_input {ι : Type*} (P : ι → X →L[ℝ] ℝ)
    (sep : ∀ y z : X, (∀ i, P i y = P i z) → y = z)
    {A : ℝ → X} (hA : DifferentiableAt ℝ A 0) (gx wx : X)
    (readings : ∀ i, HasDerivAt (fun t => P i (A t)) (P i gx - 4 * P i wx) 0) :
    HasDerivAt A (gx - (4:ℝ) • wx) 0 := by
  have he : deriv A 0 = gx - (4:ℝ) • wx := by
    apply sep
    intro i
    rw [map_sub, map_smul, smul_eq_mul]
    exact ((P i).hasFDerivAt.comp_hasDerivAt (0:ℝ) hA.hasDerivAt).unique (readings i)
  rw [← he]
  exact hA.hasDerivAt

/-- The fourth-power law at each moving label determines the derivative
of the full input, provided the readings separate the chosen field space. -/
theorem tilt_readings {ι : Type*} (P : ι → X →L[ℝ] ℝ)
    (sep : ∀ y z : X, (∀ i, P i y = P i z) → y = z)
    (l : ι → TiltLabel V) (F : ι → ℝ × V → ℝ)
    {A : ℝ → X} (hA : DifferentiableAt ℝ A 0) (x gx wx : X)
    (hf : ∀ i, DifferentiableAt ℝ (F i) (0,(l i).e))
    (h : ∀ i, ∀ᶠ t in 𝓝 (0:ℝ), F i (t,(l i).label t) = (l i).D t ^ 4 * P i x)
    (he : ∀ i, ∀ᶠ t in 𝓝 (0:ℝ), P i (A t) = F i (t,(l i).e))
    (hg : ∀ i, P i gx = tiltAngular (l i) (F i))
    (hw : ∀ i, P i wx = (l i).w * P i x) :
    HasDerivAt A (gx - (4:ℝ) • wx) 0 := by
  apply tilt_input P sep hA
  intro i
  have eqn : (fun t => P i (A t)) =ᶠ[𝓝 (0:ℝ)] (fun t => F i (t,(l i).e)) := he i
  rw [hg i, hw i, ← mul_assoc]
  exact (tilt_brightness (l i) (P i x) (F i) (hf i) (h i)).congr_of_eventuallyEq eqn

/-- Bracket AB - BA evaluated on x at a chosen output component.
gx and wx are the full input variations g x and w x. gH is g(H x). -/
def tiltBracketAt (H : X →L[ℝ] ℝ) (x gx wx : X) (gH w : ℝ) : ℝ :=
  (gH - 4 * w * H x) - H (gx - (4:ℝ) • wx)

theorem tilt_order (H : X →L[ℝ] ℝ) (x gx wx : X) (gH w : ℝ) :
    gH - 3 * w * H x - H (gx - (4:ℝ) • wx) =
      tiltBracketAt H x gx wx gH w + w * H x := by
  unfold tiltBracketAt
  ring

/-- Differentiate K(t)(A(t)) first. Subtract K(0) acting on the input
variation exactly once. No inverse of a projected boost is needed. -/
theorem tilt_product {K : ℝ → X →L[ℝ] ℝ} {A : ℝ → X} {x y : X} {b : ℝ}
    (hk : DifferentiableAt ℝ K 0) (hz : A 0 = x) (ha : HasDerivAt A y 0)
    (hb : HasDerivAt (fun t => K t (A t)) b 0) :
    HasDerivAt (fun t => K t x) (b - K 0 y) 0 := by
  have he := (hk.hasDerivAt.clm_apply ha).unique hb
  rw [hz] at he
  have hx := hk.hasDerivAt.clm_apply (hasDerivAt_const (0:ℝ) x)
  simp only [map_zero, add_zero, zero_add] at hx
  have h : b - K 0 y = (deriv K 0) x := by linarith only [he]
  rw [h]
  exact hx

/-- Eq. (I5) at one output component and an arbitrary fixed input x.
The Newtonian operator is K 0. The residual may be nonzero. -/
theorem tilt_transport (l : TiltLabel V) {K : ℝ → X →L[ℝ] ℝ} {A : ℝ → X}
    (x gx wx : X) (F : ℝ × V → ℝ)
    (hk : DifferentiableAt ℝ K 0) (hz : A 0 = x)
    (ha : HasDerivAt A (gx - (4:ℝ) • wx) 0)
    (hf : DifferentiableAt ℝ F (0,l.e))
    (hi : ∀ᶠ t in 𝓝 (0:ℝ), F (t,l.label t) = l.D t ^ 3 * K 0 x)
    (he : ∀ᶠ t in 𝓝 (0:ℝ), K t (A t) = F (t,l.e)) :
    HasDerivAt (fun t => K t x - K 0 x)
      (tiltBracketAt (K 0) x gx wx (tiltAngular l F) l.w + l.w * K 0 x) 0 := by
  have eqn : (fun t => K t (A t)) =ᶠ[𝓝 (0:ℝ)] (fun t => F (t,l.e)) := he
  have hb := (tilt_residual l (K 0 x) F hf hi).congr_of_eventuallyEq eqn
  rw [← tilt_order]
  exact (tilt_product hk hz ha hb).sub_const (K 0 x)

/-- A quadratic bound at the chosen rank on a tilt segment. Reversing
the velocity covers the opposite segment. No uniform rank bound enters. -/
theorem tilt_remainder {f : ℝ → ℝ} {d t a M : ℝ} (hd : 0 < d) (ht : t ∈ Icc 0 d)
    (h : HasDerivAt f a 0) (hs : ContDiffOn ℝ 2 f (Icc 0 d))
    (hm : ∀ s ∈ Icc 0 d, ‖iteratedDerivWithin 2 f (Icc 0 d) s‖ ≤ M) :
    |f t - (f 0 + t * a)| ≤ M * t ^ 2 := by
  have he : iteratedDerivWithin 1 f (Icc 0 d) 0 = a := by
    rw [iteratedDerivWithin_one]
    exact h.hasDerivWithinAt.derivWithin (uniqueDiffOn_Icc hd 0 ⟨le_rfl, hd.le⟩)
  have hp : taylorWithinEval f 1 (Icc 0 d) 0 t = f 0 + t * a := by
    rw [taylorWithinEval_succ _ 0, taylor_within_zero_eval, he]
    norm_num [smul_eq_mul]
    <;> ring
  have hb := taylor_mean_remainder_bound (n := 1) hd.le hs ht hm
  rw [hp] at hb
  norm_num [Real.norm_eq_abs, Nat.factorial] at hb
  exact hb

theorem tilt_bound (l : TiltLabel V) {K : ℝ → X →L[ℝ] ℝ} {A : ℝ → X}
    (x gx wx : X) (F : ℝ × V → ℝ)
    (hk : DifferentiableAt ℝ K 0) (hz : A 0 = x)
    (ha : HasDerivAt A (gx - (4:ℝ) • wx) 0)
    (hf : DifferentiableAt ℝ F (0,l.e))
    (hi : ∀ᶠ t in 𝓝 (0:ℝ), F (t,l.label t) = l.D t ^ 3 * K 0 x)
    (he : ∀ᶠ t in 𝓝 (0:ℝ), K t (A t) = F (t,l.e))
    {d t M : ℝ} (hd : 0 < d) (ht : t ∈ Icc 0 d)
    (hs : ContDiffOn ℝ 2 (fun s => K s x - K 0 x) (Icc 0 d))
    (hm : ∀ s ∈ Icc 0 d,
      ‖iteratedDerivWithin 2 (fun q => K q x - K 0 x) (Icc 0 d) s‖ ≤ M) :
    |K t x - K 0 x - t * (tiltBracketAt (K 0) x gx wx (tiltAngular l F) l.w + l.w * K 0 x)|
      ≤ M * t ^ 2 := by
  have h := tilt_transport l x gx wx F hk hz ha hf hi he
  simpa only [sub_self, zero_add] using tilt_remainder hd ht h hs hm

theorem tilt_omission (H : X →L[ℝ] ℝ) (x gx wx : X) (gH w : ℝ) :
    tiltBracketAt H x gx wx gH w + w * H x = tiltBracketAt H x gx wx gH w ↔
      w = 0 ∨ H x = 0 := by
  rw [← mul_eq_zero]
  constructor <;> intro h <;> linarith only [h]

/-- In two coordinates g(a,b)=(b,0) and H(a,b)=(0,a). On (1,0)
the first output component of gH is one and that of Hg is zero. -/
theorem tilt_sign_test :
    let g := fun x : ℝ × ℝ => (x.2, (0:ℝ))
    let H := fun x : ℝ × ℝ => ((0:ℝ), x.1)
    let x : ℝ × ℝ := (1,0)
    (g (H x)).1 - (H (g x)).1 = 1 ∧ (H (g x)).1 - (g (H x)).1 = -1 := by
  norm_num

/-- A scalar operator with D(t)=1-t and H_N=1 has K(t)=D(t)⁻¹.
The bracket vanishes, but the derivative of K at zero is one. -/
theorem tilt_normalisation_test :
    HasDerivAt (fun t : ℝ => 1 / (1-t)) 1 0 ∧
      ∀ᶠ t in 𝓝 (0:ℝ), (1 / (1-t)) * (1-t)^4 = (1-t)^3 := by
  have hd := (hasDerivAt_const (0:ℝ) (1:ℝ)).sub (hasDerivAt_id' (0:ℝ))
  constructor
  · convert (hasDerivAt_const (0:ℝ) (1:ℝ)).div hd (by norm_num) using 1 <;> norm_num
  · filter_upwards [Iio_mem_nhds (show (0:ℝ) < 1 by norm_num)] with t ht
    have hn : 1-t ≠ 0 := sub_ne_zero.mpr (ne_of_gt ht)
    field_simp [hn] <;> ring

end CMBLean
