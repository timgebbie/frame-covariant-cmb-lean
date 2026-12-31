import CMBLean.SpatialSlots
import CMBLean.NormalisedFlow
import CMBLean.TiltDerivative

/-! Paper 1 v5 (v1.2.5), App. I, Eqs. (I6)–(I7).
First differentiate along the Newtonian horizontal curve. Only then
vary the threading at an identified event. Γ includes the spatial connection. -/

noncomputable section
namespace CMBLean
open Filter Set
open scoped Topology

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Ordinary direction velocity for observer gradient k along the base. -/
def horizontalVelocity (g : V →L[ℝ] V →L[ℝ] ℝ) (u e k : V) (Γ : V →L[ℝ] V) :=
  g k e • u - Γ e

/-- The constructed velocity preserves the direction constraints to first
order and has zero spatial covariant derivative. -/
theorem horizontal_constraints (g : V →L[ℝ] V →L[ℝ] ℝ) (u e k : V)
    (Γ : V →L[ℝ] V) (hu : g u u = -1) (he : g e u = 0) :
    let q := horizontalVelocity g u e k Γ + Γ e
    slotProject g u q = 0 ∧ g u q = -g k e ∧ g e q = 0 := by
  simp [horizontalVelocity, slotProject, hu, he]

/-- Compatibility and orthogonality fix the temporal component. -/
theorem horizontal_unique {g : ℝ → V →L[ℝ] V →L[ℝ] ℝ} {dg : V →L[ℝ] V →L[ℝ] ℝ}
    {u e : ℝ → V} {du de : V} {s : ℝ} (Γ : V →L[ℝ] V)
    (hg : HasDerivAt g dg s) (hu : HasDerivAt u du s) (he : HasDerivAt e de s)
    (hc : ∀ x y, dg x y = g s (Γ x) y + g s x (Γ y))
    (ho : ∀ᶠ t in 𝓝 s, g t (u t) (e t) = 0)
    (hh : slotProject (g s) (u s) (de + Γ (e s)) = 0) :
    de = horizontalVelocity (g s) (u s) (e s) (du + Γ (u s)) Γ := by
  have h := slot_orthogonality Γ hg hu he hc ho
  change de + Γ (e s) + g s (u s) (de + Γ (e s)) • u s = 0 at hh
  rw [h, neg_smul, ← sub_eq_add_neg, sub_eq_zero] at hh
  exact eq_sub_of_add_eq hh

theorem horizontal_flrw (g : V →L[ℝ] V →L[ℝ] ℝ) (u e : V) (H : ℝ)
    (Γ : V →L[ℝ] V) (he : g e e = 1) :
    let q := horizontalVelocity g u e (H • e) Γ + Γ e
    q = H • u ∧ H • e + q = H • (u + e) := by
  simp [horizontalVelocity, he, smul_add, add_comm]

/-- Along the source lift, e_C = r X − U with r = 1/D. The connection
acts on all three vector slots. b is the derivative of r along X. -/
theorem horizontal_direction {r : ℝ → ℝ} {X U : ℝ → V} {b s : ℝ} {dX dU : V}
    (Γ : V →L[ℝ] V) (hr : HasDerivAt r b s) (hx : HasDerivAt X dX s)
    (hu : HasDerivAt U dU s) :
    HasDerivAt (fun t => r t • X t - U t)
      (b • X s + r s • (dX + Γ (X s)) - (dU + Γ (U s)) -
        Γ (r s • X s - U s)) s := by
  have h := (hr.smul hx).sub hu
  convert h using 1
  simp only [map_sub, map_smul, smul_add]
  abel

/-- Exact split in the target direction chart. k is ∇_{X_C} U.
The base tangent is rescaled before subtracting the horizontal part. -/
theorem horizontal_split (g : V →L[ℝ] V →L[ℝ] ℝ) (U E k X Y R : V)
    (Γ : V →L[ℝ] V →L[ℝ] V) (D : ℝ) (hx : X = D • Y)
    (ho : g U R = -g (D • k) E) :
    (X, R - Γ X E) = D • (Y, horizontalVelocity g U E k (Γ Y)) +
      ((0 : V), slotProject g U R) := by
  apply Prod.ext
  · simp [hx]
  · change R - Γ X E = D • horizontalVelocity g U E k (Γ Y) + slotProject g U R
    simp only [horizontalVelocity, slotProject,
      ContinuousLinearMap.add_apply, ContinuousLinearMap.id_apply,
      ContinuousLinearMap.smulRight_apply, ho, hx, map_smul,
      ContinuousLinearMap.smul_apply, smul_eq_mul]
    module

/-- Directional action on an arbitrary differentiable scalar probe. -/
theorem horizontal_action (f : V × V → ℝ) (z A B : V × V) (W : V)
    (D : ℝ) (h : A = D • B + ((0 : V), W)) :
    shellAction f z A = D * shellAction f z B + shellAction f z (0, W) := by
  simp only [h, shellAction, map_add, map_smul, smul_eq_mul]

/-- Write ∇_X X = k_N + a N and ∇_X U = k_N + w. Before differentiating,
subtract a U inside h_U. This leaves −a(U−N), including the projector change. -/
theorem horizontal_residual (g : V →L[ℝ] V →L[ℝ] ℝ) (N U X k w : V)
    (a b r : ℝ) (hu : g U U = -1) :
    slotProject g U (b • X + r • (k + a • N) - (k + w)) =
      slotProject g U (b • X + (r - 1) • (k + a • N) - w - a • (U - N)) := by
  have h : b • X + (r - 1) • (k + a • N) - w - a • (U - N) =
      b • X + r • (k + a • N) - (k + w) - a • U := by module
  rw [h, map_sub (slotProject g U) _ (a • U), map_smul, slot_observer hu,
    smul_zero, sub_zero]

/-- t now varies the tilt. Both the source tangent X and its rate A may
vary. v and L are variations of the observer and gradient differences. -/
structure HorizontalFamily (g : V →L[ℝ] V →L[ℝ] ℝ) (u e : V) (H : ℝ) where
  U : ℝ → V
  X : ℝ → V
  A : ℝ → V
  W : ℝ → V
  B : ℝ → V
  a : ℝ → ℝ
  b : ℝ → ℝ
  r : ℝ → ℝ
  dU : V
  dX : V
  dA : V
  L : V
  v : V
  da : ℝ
  db : ℝ
  dr : ℝ
  observer : U 0 = u
  ray : X 0 = u + e
  rate : A 0 = H • (u + e)
  gradient : W 0 = 0
  tilt : B 0 = 0
  expansion : a 0 = H
  longitudinal : b 0 = 0
  ratio : r 0 = 1
  hU : HasDerivAt U dU 0
  hX : HasDerivAt X dX 0
  hA : HasDerivAt A dA 0
  hW : HasDerivAt W L 0
  hB : HasDerivAt B v 0
  ha : HasDerivAt a da 0
  hb : HasDerivAt b db 0
  hr : HasDerivAt r dr 0

namespace HorizontalFamily
variable {g : V →L[ℝ] V →L[ℝ] ℝ} {u e : V} {H : ℝ}

def residual (F : HorizontalFamily g u e H) (t : ℝ) :=
  F.b t • F.X t + (F.r t - 1) • F.A t - F.W t - F.a t • F.B t

def vertical (F : HorizontalFamily g u e H) (t : ℝ) :=
  slotProject g (F.U t) (F.residual t)

def variation (F : HorizontalFamily g u e H) :=
  F.db • (u + e) + F.dr • (H • (u + e)) - F.L - H • F.v

end HorizontalFamily

variable {g : V →L[ℝ] V →L[ℝ] ℝ} {u e : V} {H : ℝ}

/-- Supply the exact streaming identity from the two chart velocities.
Here E is the CDM direction and D k its observer derivative along X. -/
theorem horizontal_chart (F : HorizontalFamily g u e H) (t : ℝ)
    (f : V × V → ℝ) (z : V × V) (Γ : V →L[ℝ] V →L[ℝ] V)
    (N K E k Y R : V) (D : ℝ)
    (hu : g (F.U t) (F.U t) = -1) (hx : F.X t = D • Y)
    (ha : F.A t = K + F.a t • N) (hb : F.B t = F.U t - N)
    (hw : K + F.W t = D • k)
    (hr : R = F.b t • F.X t + F.r t • F.A t - D • k)
    (ho : g (F.U t) R = -g (D • k) E) :
    shellAction f z (F.X t, R - Γ (F.X t) E) =
      D * shellAction f z (Y, horizontalVelocity g (F.U t) E k (Γ Y)) +
        shellAction f z (0, F.vertical t) := by
  apply horizontal_action
  have h : slotProject g (F.U t) R = F.vertical t := by
    unfold HorizontalFamily.vertical HorizontalFamily.residual
    rw [hr, ← hw, ha, hb]
    exact horizontal_residual g N (F.U t) (F.X t) K (F.W t) (F.a t) (F.b t) (F.r t) hu
  rw [horizontal_split g (F.U t) E k (F.X t) Y R Γ D hx ho, h]

theorem horizontal_zero (F : HorizontalFamily g u e H) :
    F.residual 0 = 0 ∧ F.vertical 0 = 0 := by
  simp [HorizontalFamily.vertical, HorizontalFamily.residual, F.longitudinal,
    F.ratio, F.gradient, F.tilt]

theorem horizontal_variation (F : HorizontalFamily g u e H) :
    HasDerivAt F.residual F.variation 0 := by
  have h := (((F.hb.smul F.hX).add ((F.hr.sub_const 1).smul F.hA)).sub F.hW).sub
    (F.ha.smul F.hB)
  simpa only [HorizontalFamily.residual, HorizontalFamily.variation, F.longitudinal,
    F.ratio, F.ray, F.rate, F.expansion, F.tilt, sub_self, zero_smul, smul_zero,
    add_zero, zero_add, add_comm] using h

/-- The residual vanishes at coincidence, so the remaining projector
can be evaluated at the background. -/
theorem horizontal_vertical (F : HorizontalFamily g u e H) :
    HasDerivAt F.vertical (slotProject g u F.variation) 0 := by
  have h := horizontal_variation F
  have p := (g.hasFDerivAt.comp_hasDerivAt (0:ℝ) F.hU).clm_apply h
  have d := h.add (p.smul F.hU)
  simpa only [HorizontalFamily.vertical, slotProject, ContinuousLinearMap.add_apply,
    ContinuousLinearMap.id_apply, ContinuousLinearMap.smulRight_apply, Function.comp_def,
    F.observer, (horizontal_zero F).1, map_zero, zero_smul, zero_add, add_zero] using d

theorem horizontal_screen (F : HorizontalFamily g u e H) (P : V →L[ℝ] V)
    (hu : P u = 0) (he : P e = 0) :
    P (slotProject g u F.variation) = -(P F.L + H • P F.v) := by
  simp only [HorizontalFamily.variation, slotProject, ContinuousLinearMap.add_apply,
    ContinuousLinearMap.id_apply, ContinuousLinearMap.smulRight_apply, map_add,
    map_sub, map_smul, hu, he, smul_zero, add_zero]
  abel

/-- (I6) on the original spacetime screen. -/
theorem horizontal_i6 (F : HorizontalFamily g u e H)
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1) (he : g e e = 1)
    (ho : g u e = 0) :
    let P := photonScreen g u e
    HasDerivAt (fun t => P (F.vertical t)) (-(P F.L + H • P F.v)) 0 := by
  obtain ⟨a,b⟩ := photon_screen_kernel g u e hs hu he ho
  have h := (photonScreen g u e).hasFDerivAt.comp_hasDerivAt (0:ℝ) (horizontal_vertical F)
  rw [horizontal_screen F _ a b] at h
  exact h

/-- (I7) on a varying angular differential J. Only its value at zero
must factor through the old screen. S and T are the two streaming actions. -/
theorem horizontal_i7 (F : HorizontalFamily g u e H) (P : V →L[ℝ] V)
    (hu : P u = 0) (he : P e = 0) (J : ℝ → V →L[ℝ] ℝ) (dJ : V →L[ℝ] ℝ)
    (hj : HasDerivAt J dJ 0) (hp : ∀ x, J 0 (P x) = J 0 x)
    (S D T : ℝ → ℝ)
    (h : ∀ᶠ t in 𝓝 (0:ℝ), S t = D t * T t + J t (F.vertical t)) :
    HasDerivAt (fun t => S t - D t * T t) (-(J 0 (P F.L + H • P F.v))) 0 := by
  have hd := hj.clm_apply (horizontal_vertical F)
  rw [(horizontal_zero F).2, map_zero, ← hp (slotProject g u F.variation),
    horizontal_screen F P hu he, map_neg] at hd
  have eqn : (fun t => S t - D t * T t) =ᶠ[𝓝 (0:ℝ)] (fun t => J t (F.vertical t)) := by
    filter_upwards [h] with t ht
    rw [ht, add_sub_cancel_left]
  simpa only [zero_add, add_zero] using hd.congr_of_eventuallyEq eqn

theorem horizontal_remainder {f : ℝ → ℝ} {d t a M : ℝ} (hd : 0 < d) (ht : t ∈ Icc 0 d)
    (hz : f 0 = 0) (h : HasDerivAt f (-a) 0) (hs : ContDiffOn ℝ 2 f (Icc 0 d))
    (hm : ∀ s ∈ Icc 0 d, ‖iteratedDerivWithin 2 f (Icc 0 d) s‖ ≤ M) :
    |f t + t * a| ≤ M * t ^ 2 := by
  simpa only [hz, zero_add, mul_neg, sub_neg_eq_add] using
    tilt_remainder hd ht h hs hm

theorem horizontal_frozen_test (P : V →L[ℝ] V) (v L : V)
    (hH : H ≠ 0) (hv : P v ≠ 0) :
    -(P L + H • P v) ≠ -(P L) := by
  intro h
  exact (smul_ne_zero hH hv) (add_left_cancel ((neg_injective h).trans
    (add_zero (P L)).symm))

end CMBLean
