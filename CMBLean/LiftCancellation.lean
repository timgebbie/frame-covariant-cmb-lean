import CMBLean.HorizontalLift
import CMBLean.EnergyRatio
import CMBLean.TiltDerivative

/-! Paper 1 v5 (v1.2.5), App. I, Eqs. (I8)–(I9).
The family parameter t is distinct from the ray parameter s. Angular
actions are tested on a single differentiable scalar probe at fixed rank. -/

noncomputable section
namespace CMBLean
open Filter Set
open scoped Topology

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- A change of direction label leaves the base point fixed. The first
slot includes the dependence of the direction map on position. -/
theorem lift_chart {f : V × V → V} {z : V × V} {A : V × V →L[ℝ] V}
    (h : HasFDerivAt f A z) (x y : V) :
    fderiv ℝ (fun w : V × V => (w.1, f w)) z (x,y) =
      (x, A (x,0)) + ((0 : V), A (0,y)) := by
  have d := (hasFDerivAt_fst (𝕜 := ℝ) (p := z)).prodMk h
  rw [d.fderiv]
  change (x, A (x,y)) = (x, A (x,0)) + ((0 : V), A (0,y))
  have ha : A (x,y) = A (x,0) + A (0,y) := by rw [← map_add]; simp
  simp [ha]

/-- The vertical differential uses a fixed event. -/
theorem lift_fibre {f : V × V → V} {x y : V} {A : V × V →L[ℝ] V}
    (h : HasFDerivAt f A (x,y)) (v : V) :
    fderiv ℝ (fun e => f (x,e)) y v = A (0,v) := by
  have d := h.comp y (hasFDerivAt_prodMk_right (𝕜 := ℝ) x y)
  exact congrArg (fun L : V →L[ℝ] V => L v) d.fderiv

/-- At coincident labels the fibre map is locally the identity. -/
theorem lift_identity {f : V → V} {e : V} (h : f =ᶠ[𝓝 e] id) :
    fderiv ℝ f e = ContinuousLinearMap.id ℝ V :=
  ((hasFDerivAt_id (𝕜 := ℝ) e).congr_of_eventuallyEq h).fderiv

/-- A varying angular differential or fibre Jacobian multiplies the
zero background direction rate. -/
theorem lift_pushed_rate {B : ℝ → V →L[ℝ] V} {dB : V →L[ℝ] V}
    {J : ℝ → V →L[ℝ] ℝ} {dJ : V →L[ℝ] ℝ} {K : ℝ → V} {dK : V}
    (hb : HasDerivAt B dB 0) (hj : HasDerivAt J dJ 0) (hk : HasDerivAt K dK 0)
    (hid : B 0 = ContinuousLinearMap.id ℝ V) (hz : K 0 = 0) :
    HasDerivAt (fun t => J t (B t (K t))) (J 0 dK) 0 := by
  simpa only [hz, hid, ContinuousLinearMap.id_apply, map_zero, zero_add, add_zero]
    using hj.clm_apply (hb.clm_apply hk)

theorem lift_scaled_rate {D : ℝ → ℝ} {dD : ℝ} {J : ℝ → V →L[ℝ] ℝ}
    {dJ : V →L[ℝ] ℝ} {K : ℝ → V} {dK : V}
    (hd : HasDerivAt D dD 0) (hj : HasDerivAt J dJ 0) (hk : HasDerivAt K dK 0)
    (hone : D 0 = 1) (hz : K 0 = 0) :
    HasDerivAt (fun t => D t * J t (K t)) (J 0 dK) 0 := by
  simpa only [hz, hone, map_zero, mul_zero, one_mul, zero_add, add_zero]
    using hd.mul (hj.clm_apply hk)

/-- The full discrepancy in (I8), with horizontal and vertical parts
in the same target chart. S is pushed Newtonian streaming, T is CDM streaming. -/
def liftDefect (S D T : ℝ → ℝ) (J : ℝ → V →L[ℝ] ℝ) (B : ℝ → V →L[ℝ] V)
    (N C : ℝ → V) (t : ℝ) :=
  (S t - J t (B t (N t))) - D t * (T t - J t (C t))

variable {g : V →L[ℝ] V →L[ℝ] ℝ} {u e : V} {H E : ℝ} {p : ℝ → V}

theorem lift_zero (F : HorizontalFamily g u e H) (N C : ScreenRateFamily g p u e E H)
    (S D T : ℝ → ℝ) (J : ℝ → V →L[ℝ] ℝ) (B : ℝ → V →L[ℝ] V)
    (h : ∀ᶠ t in 𝓝 (0:ℝ), S t = D t * T t + J t (F.vertical t)) :
    liftDefect S D T J B N.K C.K 0 = 0 := by
  simp [liftDefect, h.self_of_nhds, (horizontal_zero F).2, N.zeroRate, C.zeroRate]

/-- Compare the measured T08 rate shift and the horizontal family at
corresponding directions. Only the screen value of the differential enters. -/
theorem lift_shift (F : HorizontalFamily g u e H) (N C : ScreenRateFamily g p u e E H)
    (dp : V) (hp : HasDerivAt p dp 0) (hsplit : p 0 = E • (u+e))
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1) (he : g e e = 1)
    (hue : g u e = 0) (hE : 0 < E) (hbase : C.A 0 = N.A 0)
    (hv : F.v = C.dU - N.dU) (hL : F.L = (C.dA - N.dA) (u+e))
    (J : V →L[ℝ] ℝ) (hj : ∀ x, J (photonScreen g u e x) = J x) :
    let P := photonScreen g u e
    J C.dK - J N.dK = J (P F.L + H • P F.v) := by
  have d := moving_screen_rate_shift N C dp hp hsplit hs hu he hue hE hbase
  have a := congrArg J d
  simp only [hj, map_sub] at a
  dsimp only
  rw [← map_smul, ← map_add, hj, hL, hv, map_add (C.dA - N.dA)]
  exact a

/-- Combine (I7) with the pushed and rescaled vertical actions.
There is precisely one change of angular rate. -/
theorem lift_i8 (F : HorizontalFamily g u e H) (N C : ScreenRateFamily g p u e E H)
    (S D T : ℝ → ℝ) (J : ℝ → V →L[ℝ] ℝ) (B : ℝ → V →L[ℝ] V)
    (dD : ℝ) (dJ : V →L[ℝ] ℝ) (dB : V →L[ℝ] V)
    (hd : HasDerivAt D dD 0) (hj : HasDerivAt J dJ 0) (hb : HasDerivAt B dB 0)
    (hone : D 0 = 1) (hid : B 0 = ContinuousLinearMap.id ℝ V)
    (h : ∀ᶠ t in 𝓝 (0:ℝ), S t = D t * T t + J t (F.vertical t))
    (dp : V) (hp : HasDerivAt p dp 0) (hsplit : p 0 = E • (u+e))
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1) (he : g e e = 1)
    (hue : g u e = 0) (hE : 0 < E) (hbase : C.A 0 = N.A 0)
    (hv : F.v = C.dU - N.dU) (hL : F.L = (C.dA - N.dA) (u+e))
    (hf : ∀ x, J 0 (photonScreen g u e x) = J 0 x) :
    HasDerivAt (liftDefect S D T J B N.K C.K) 0 0 := by
  obtain ⟨pu,pe⟩ := photon_screen_kernel g u e hs hu he hue
  have a := horizontal_i7 F _ pu pe J dJ hj hf S D T h
  have b := lift_pushed_rate hb hj N.hK hid N.zeroRate
  have c := lift_scaled_rate hd hj C.hK hone C.zeroRate
  have d := lift_shift F N C dp hp hsplit hs hu he hue hE hbase hv hL (J 0) hf
  have eqn : liftDefect S D T J B N.K C.K =
      fun t => (S t - D t * T t) + (D t * J t (C.K t) - J t (B t (N.K t))) := by
    funext t
    unfold liftDefect
    ring
  rw [eqn]
  have z := a.add (c.sub b)
  rw [d, neg_add_cancel] at z
  exact z

/-- Doubling the compensated shift changes a nonzero reading. -/
theorem lift_count_test (x n c : ℝ) (h : c - n = x) (hx : x ≠ 0) :
    -x + (c - n) = 0 ∧ -2*x + (c - n) ≠ 0 := by
  rw [h]
  constructor
  · ring
  · intro a
    exact hx (by linarith)

/-- A vanishing first jet gives a quadratic estimate only with additional
regularity and a bound on the second derivative. -/
theorem lift_bound {f : ℝ → ℝ} {d t M : ℝ} (hd : 0 < d) (ht : t ∈ Icc 0 d)
    (hz : f 0 = 0) (h : HasDerivAt f 0 0) (hs : ContDiffOn ℝ 2 f (Icc 0 d))
    (hm : ∀ s ∈ Icc 0 d, ‖iteratedDerivWithin 2 f (Icc 0 d) s‖ ≤ M) :
    |f t| ≤ M * t ^ 2 := by
  simpa only [hz, mul_zero, add_zero, sub_zero] using tilt_remainder hd ht h hs hm

theorem lift_anisotropy (a b M A t : ℝ) (h : |a| ≤ M * t^2) (k : |b| ≤ A * |t|) :
    |a*b| ≤ M * A * |t|^3 := by
  rw [abs_mul]
  calc
    _ ≤ (M*t^2) * (A*|t|) := mul_le_mul h k (abs_nonneg _) ((abs_nonneg _).trans h)
    _ = _ := by rw [← sq_abs t]; ring

/-- The N-normalised derivative of log D from (I3). -/
theorem lift_log_rate {C N τ : ℝ → ℝ} {s q zC zN : ℝ}
    (hc : 0 < C s) (hn : 0 < N s)
    (dc : HasDerivAt C (-((C s)^2) * zC) s)
    (dn : HasDerivAt N (-((N s)^2) * zN) s)
    (ht : τ q = s) (hτ : HasDerivAt τ (N s)⁻¹ q) :
    HasDerivAt (fun r => Real.log (C (τ r) / N (τ r)))
      (zN - (C s / N s)*zC) q := by
  subst s
  have h := (ratio_affine hc hn dc dn).comp q hτ
  convert h using 1
  field_simp [hn.ne'] <;> ring

/-- Independent calculation of the same rate from D = 1 − g(X,B)
on the N-normalised geodesic. Here B is the observer difference. -/
theorem lift_metric_rate {G : ℝ → V →L[ℝ] V →L[ℝ] ℝ} {dG : V →L[ℝ] V →L[ℝ] ℝ}
    {X B : ℝ → V} {dX dB : V} {s z : ℝ} (Γ : V →L[ℝ] V)
    (hg : HasDerivAt G dG s) (hx : HasDerivAt X dX s) (hb : HasDerivAt B dB s)
    (hc : ∀ x y, dG x y = G s (Γ x) y + G s x (Γ y))
    (hr : dX + Γ (X s) = z • X s) (hd : 0 < 1 - G s (X s) (B s)) :
    HasDerivAt (fun r => Real.log (1 - G r (X r) (B r)))
      (-(z * G s (X s) (B s) + G s (X s) (dB + Γ (B s))) /
        (1 - G s (X s) (B s))) s := by
  have h := ray_metric_pairing_derivative Γ hg hx hb hc
  rw [hr, map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul] at h
  exact (h.const_sub 1).log hd.ne'

/-- Equate the two logarithmic derivatives and clear the positive ratio.
The two powers of D account for both slots of the normalised ray. -/
theorem lift_rate_bridge {f h : ℝ → ℝ} {s D a b zN zC : ℝ}
    (hd : 0 < D) (he : D = 1-a) (hs : f =ᶠ[𝓝 s] h)
    (hf : HasDerivAt f (zN-D*zC) s)
    (hh : HasDerivAt h (-(zN*a+b)/D) s) :
    D^2*zC = zN + b := by
  have q := (hf.congr_of_eventuallyEq hs.symm).unique hh
  have p := (eq_div_iff hd.ne').mp q
  rw [he] at p ⊢
  linear_combination -p

/-- Both first variations of the contractions use the vanishing
background difference. -/
theorem lift_pair {X B : ℝ → V} {dX dB : V}
    (hx : HasDerivAt X dX 0) (hb : HasDerivAt B dB 0) (hz : B 0 = 0)
    (g : V →L[ℝ] V →L[ℝ] ℝ) :
    HasDerivAt (fun t => g (X t) (B t)) (g (X 0) dB) 0 := by
  simpa only [Function.comp_def, hz, map_zero, add_zero, zero_add] using
    (g.hasFDerivAt.comp_hasDerivAt (0:ℝ) hx).clm_apply hb

/-- Spatial tilt on the background ray. The time component of the
direction derivative contributes zero to X(w). -/
theorem lift_longitudinal {G : ℝ → V →L[ℝ] V →L[ℝ] ℝ} {dG : V →L[ℝ] V →L[ℝ] ℝ}
    {N v e : ℝ → V} {dN dv de : V} {s : ℝ} (Γ : V →L[ℝ] V)
    (hg : HasDerivAt G dG s) (hn : HasDerivAt N dN s)
    (hv : HasDerivAt v dv s) (he : HasDerivAt e de s)
    (hc : ∀ x y, dG x y = G s (Γ x) y + G s x (Γ y))
    (ho : ∀ᶠ r in 𝓝 s, G r (N r) (v r) = 0)
    (hu : dN + Γ (N s) = H • e s) (hq : de + Γ (e s) = H • N s) :
    let L := dv + Γ (v s)
    G s (N s) L = -(H * G s (e s) (v s)) ∧
    HasDerivAt (fun r => G r (e r) (v r)) (G s (e s) L) s := by
  have a := slot_orthogonality Γ hg hn hv hc ho
  have b := ray_metric_pairing_derivative Γ hg he hv hc
  rw [hu, map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul] at a
  rw [hq, map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul, ho.self_of_nhds,
    mul_zero, zero_add] at b
  exact ⟨a,b⟩

/-- Differentiate the exact rate bridge at zero tilt. -/
theorem lift_redshift {D Z C b : ℝ → ℝ} {w H dz dc L : ℝ}
    (hd : HasDerivAt D (-w) 0) (hz : HasDerivAt Z dz 0)
    (hc : HasDerivAt C dc 0) (hb : HasDerivAt b L 0)
    (hone : D 0 = 1) (hH : C 0 = H)
    (he : ∀ᶠ t in 𝓝 (0:ℝ), D t ^ 2 * C t = Z t + b t) :
    HasDerivAt (fun t => C t - Z t) (L + 2*H*w) 0 := by
  have q : (fun t => D t ^ 2 * C t) =ᶠ[𝓝 (0:ℝ)] (fun t => Z t + b t) := he
  have a := ((((hd.pow 2).mul hc).congr_of_eventuallyEq q.symm).unique (hz.add hb))
  rw [hone,hH] at a
  norm_num at a
  convert hc.sub hz using 1
  linarith only [a]

theorem lift_i9 (F : HorizontalFamily g u e H) {Z C : ℝ → ℝ} {dz dc : ℝ}
    (hz : HasDerivAt Z dz 0) (hc : HasDerivAt C dc 0) (hH : C 0 = H)
    (hv : g u F.v = 0) (hL : g u F.L = -(H * g e F.v))
    (he : ∀ᶠ t in 𝓝 (0:ℝ),
      (1 - g (F.X t) (F.B t))^2 * C t = Z t + g (F.X t) (F.W t)) :
    HasDerivAt (fun t => C t - Z t) (g e F.L + H * g e F.v) 0 := by
  have a := (lift_pair F.hX F.hB F.tilt g).const_sub 1
  have b := lift_pair F.hX F.hW F.gradient g
  simp only [F.ray, map_add, ContinuousLinearMap.add_apply, hv, zero_add] at a
  have c := lift_redshift a hz hc b (by simp [F.tilt]) hH he
  rw [F.ray, map_add, ContinuousLinearMap.add_apply, hL] at c
  convert c using 1
  ring

theorem lift_split_gradient (g : V →L[ℝ] V →L[ℝ] ℝ) (u e v : V)
    (A : V →L[ℝ] V) (H : ℝ) :
    g e (A (u+e)) + H * g e v = g e (A u) + H * g e v + g e (A e) := by
  rw [map_add, map_add]
  ring

theorem lift_constant_test (w H : ℝ) (hw : w ≠ 0) (hH : H ≠ 0) :
    (0:ℝ) + H*w ≠ 0 := by
  rw [zero_add]
  exact mul_ne_zero hH hw

end CMBLean
