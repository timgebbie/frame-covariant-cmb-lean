import CMBLean.PhotonDirectionRate
import CMBLean.PhotonBoost

noncomputable section
namespace CMBLean
open Filter
open scoped Topology

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Original spacetime screen, with the signature of (1). -/
def photonScreen (g : V →L[ℝ] V →L[ℝ] ℝ) (u e : V) : V →L[ℝ] V :=
  ContinuousLinearMap.id ℝ V + (g u).smulRight u - (g e).smulRight e

theorem photon_screen_kernel (g : V →L[ℝ] V →L[ℝ] ℝ) (u e : V)
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1) (he : g e e = 1)
    (hue : g u e = 0) :
    photonScreen g u e u = 0 ∧ photonScreen g u e e = 0 := by
  have heu := (hs e u).trans hue
  simp [photonScreen, hu, he, hue, heu]

/-- Equation (76) in a parallel frame along the background ray. The derivative
of the direction is H u. Compare the two derivatives on the original screen. -/
theorem projected_tilt_derivative (P : V →L[ℝ] V) (u : V) (H : ℝ)
    (e v : ℝ → V) (a : ℝ → ℝ) (dv : V) (da : ℝ)
    (hu : P u = 0) (he : P (e 0) = 0)
    (hdir : HasDerivAt e (H • u) 0) (hv : HasDerivAt v dv 0)
    (ha : HasDerivAt a da 0) :
    HasDerivAt (fun t => P (v t - a t • e t)) (P dv) 0 := by
  have h := P.hasFDerivAt.comp_hasDerivAt (0:ℝ) (hv.sub (ha.smul hdir))
  simpa only [Function.comp_def, map_sub, map_add, map_smul, hu, he, smul_zero,
    add_zero, sub_zero] using h

/-- (D4) at the FLRW member. The affine geodesic has ∇ₚe = H p − ∇ₚu,
with ∇ₚu = EH e. -/
theorem flrw_direction_pairing (g : V →L[ℝ] V →L[ℝ] ℝ) (u e : V) (E H : ℝ)
    (hu : g u u = -1) (hue : g u e = 0) :
    g u (H • (E • (u+e)) - (E*H) • e) = -(E*H) := by
  simp only [map_sub, map_smul, map_add, smul_eq_mul, hu, hue]
  ring

/-- Differentiate h(U)R = R + g(U,R)U before projecting. Here R = ∇ₚe.
Only the variation of the free observer slot survives on the old screen. -/
theorem moving_projector_derivative (g : V →L[ℝ] V →L[ℝ] ℝ) (P : V →L[ℝ] V)
    (U R : ℝ → V) (dU dR : V) (hu : P (U 0) = 0)
    (hU : HasDerivAt U dU 0) (hR : HasDerivAt R dR 0) :
    HasDerivAt (fun t => P (R t + g (U t) (R t) • U t))
      (P dR + g (U 0) (R 0) • P dU) 0 := by
  have ha := (g.hasFDerivAt.comp_hasDerivAt (0:ℝ) hU).clm_apply hR
  have hd := P.hasFDerivAt.comp_hasDerivAt (0:ℝ) (hR.add (ha.smul hU))
  simpa only [Function.comp_def, map_add, map_smul, hu, smul_zero, add_zero, zero_add] using hd

/-- Data at one event in an identified orthonormal frame as the family parameter
varies through FLRW. A is the covariant gradient of U, q the affine derivative
of inverse energy, and K the screened rate. The affine direction derivative is
q p − A p by the geodesic equation. The last field is (D3) near zero. -/
structure ScreenRateFamily (g : V →L[ℝ] V →L[ℝ] ℝ) (p : ℝ → V)
    (u e : V) (E H : ℝ) where
  U : ℝ → V
  A : ℝ → V →L[ℝ] V
  q : ℝ → ℝ
  K : ℝ → V
  dU : V
  dA : V →L[ℝ] V
  dq : ℝ
  dK : V
  observer : U 0 = u
  gradient : A 0 (p 0) = (E*H) • e
  redshift : q 0 = H
  zeroRate : K 0 = 0
  hU : HasDerivAt U dU 0
  hA : HasDerivAt A dA 0
  hq : HasDerivAt q dq 0
  hK : HasDerivAt K dK 0
  rate : ∀ᶠ t in 𝓝 (0:ℝ),
    let R := q t • p t - A t (p t)
    R + g (U t) R • U t = (-photonEnergy g (p t) (U t)) • K t

variable {g : V →L[ℝ] V →L[ℝ] ℝ} {p : ℝ → V} {u e : V} {E H : ℝ}

/-- Project the first variation of (D3) into the original screen. The perturbation
of the energy multiplies K(0)=0. The projector supplies the term −EH P dU. -/
theorem screened_rate_first_variation (F : ScreenRateFamily g p u e E H)
    (P : V →L[ℝ] V) (dp : V) (hp : HasDerivAt p dp 0) (hsplit : p 0 = E • (u+e))
    (hu : g u u = -1) (hue : g u e = 0) (henergy : photonEnergy g (p 0) u = E)
    (hPu : P u = 0) (hPe : P e = 0) :
    P (H • dp - (F.dA (p 0) + F.A 0 dp)) + (-(E*H)) • P F.dU =
      (-E) • P F.dK := by
  let R := fun t => F.q t • p t - F.A t (p t)
  have hR := (F.hq.smul hp).sub (F.hA.clm_apply hp)
  have left := moving_projector_derivative g P F.U R F.dU _ (by rw [F.observer, hPu]) F.hU hR
  have henergy' := ((g.hasFDerivAt.comp_hasDerivAt (0:ℝ) hp).clm_apply F.hU).neg
  have right := P.hasFDerivAt.comp_hasDerivAt (0:ℝ) (henergy'.neg.smul F.hK)
  have hpair : g (F.U 0) (R 0) = -(E*H) := by
    dsimp only [R]
    rw [F.observer, F.redshift, F.gradient, hsplit]
    exact flrw_direction_pairing g u e E H hu hue
  have eqn : (fun t => P (R t + g (F.U t) (R t) • F.U t)) =ᶠ[𝓝 (0:ℝ)]
      (fun t => P ((-photonEnergy g (p t) (F.U t)) • F.K t)) := by
    filter_upwards [F.rate] with t ht
    exact congrArg P ht
  have hh := (left.congr_of_eventuallyEq eqn.symm).unique right
  have hPp : P (p 0) = 0 := by rw [hsplit, map_smul, map_add, hPu, hPe, add_zero, smul_zero]
  rw [hpair] at hh
  simp only [photonEnergy] at henergy
  simp only [Function.comp_def, F.observer, F.zeroRate, F.redshift, smul_zero, add_zero,
    zero_add, map_add, map_sub, map_smul, hPp, henergy] at hh
  simp only [map_sub, map_add, map_smul]
  exact hh

/-- Two threadings share the photon family and the FLRW gradient at zero.
The differences of their observer and gradient variations are v and ∇v.
The first variation of their screened rate difference is (D5). -/
theorem moving_screen_rate_shift (F G : ScreenRateFamily g p u e E H)
    (dp : V) (hp : HasDerivAt p dp 0) (hsplit : p 0 = E • (u+e))
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1) (he : g e e = 1)
    (hue : g u e = 0) (hE : 0 < E) (hbase : G.A 0 = F.A 0) :
    let P := photonScreen g u e
    let v := G.dU - F.dU
    let L := G.dA - F.dA
    P (G.dK - F.dK) = P (L u + L e + H • v) := by
  let P := photonScreen g u e
  have henergy : photonEnergy g (p 0) u = E := by
    rw [hsplit]
    simp [photonEnergy, hu, (hs e u).trans hue]
  obtain ⟨hPu,hPe⟩ := photon_screen_kernel g u e hs hu he hue
  have a := screened_rate_first_variation F P dp hp hsplit hu hue henergy hPu hPe
  have b := screened_rate_first_variation G P dp hp hsplit hu hue henergy hPu hPe
  rw [hbase] at b
  change P (G.dK - F.dK) = P ((G.dA - F.dA) u + (G.dA - F.dA) e + H • (G.dU - F.dU))
  have hneg : (-E) • P (G.dK - F.dK) =
      (-E) • P ((G.dA - F.dA) u + (G.dA - F.dA) e + H • (G.dU - F.dU)) := by
    rw [map_sub P G.dK, smul_sub, ← b, ← a, hsplit]
    simp only [ContinuousLinearMap.sub_apply, map_add, map_sub, map_smul]
    module
  simpa only [smul_smul, inv_mul_cancel₀ (neg_ne_zero.mpr hE.ne'), one_smul] using
    congrArg (fun x : V => (-E)⁻¹ • x) hneg

section Kinematics

variable {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℝ W]
  [Fact (Module.finrank ℝ W = 3)]

/-- Independent route from (8). L is the spatial gradient of the tilt. The
shear slot is its symmetric trace-free part and the volume-form identity
fixes the orientation of curl. The isotropic trace drops out on the screen. -/
theorem kinematic_screen_rate_shift (o : Orientation ℝ W (Fin 3))
    (b : OrthonormalBasis (Fin 3) ℝ W) (e v du dA S curl : W)
    (L : W →L[ℝ] W) (H divV : ℝ) (he : inner (𝕜 := ℝ) e e = 1)
    (hA : dA = du + H • v)
    (hS : ∀ y, inner (𝕜 := ℝ) y S =
      (inner (𝕜 := ℝ) y (L e) + inner (𝕜 := ℝ) e (L y))/2 -
        (divV/3) * inner (𝕜 := ℝ) y e)
    (hc : ∀ y, o.volumeForm ![y,e,curl] =
      inner (𝕜 := ℝ) e (L y) - inner (𝕜 := ℝ) y (L e)) :
    screen e (dA + S - (1/2:ℝ) • shearEndomorphism b (rotationTwoForm o curl) e) =
      screen e (du + L e + H • v) := by
  have h : dA + S - (1/2:ℝ) • shearEndomorphism b (rotationTwoForm o curl) e =
      du + L e + H • v - (divV/3) • e := by
    apply ext_inner_left ℝ
    intro y
    rw [hA]
    simp only [inner_sub_right, inner_add_right, real_inner_smul_right,
      hS, rotation_action_inner, hc]
    ring
  rw [h]
  simp only [screen, inner_sub_right, real_inner_smul_right, he, mul_one, sub_smul]
  abel

/-- T00 rest components take the original spacetime screen to its Euclidean
rest-space representation, so the two versions of (9) can be compared. -/
theorem photon_screen_rest_components (g : V →L[ℝ] V →L[ℝ] ℝ) (u e x : V)
    (r : V →L[ℝ] W) (hru : r u = 0) (he : g e u = 0)
    (hpair : ∀ a b, inner (𝕜 := ℝ) (r a) (r b) = g a b + g a u * g b u) :
    r (photonScreen g u e x) = screen (r e) (r x) := by
  simp [photonScreen, screen, hpair, he, hru]

end Kinematics
end CMBLean
