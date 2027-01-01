import CMBLean.LiftCancellation
import CMBLean.IncomingSky
import CMBLean.LowVelocity
import CMBLean.SkyTails

/-! Paper 1 v5 (v1.2.5), App. I, Eq. (I10) and the bolometric
paragraph. The input sky is Newtonian. Index i stores rank i+1.
The fourth-power law acts on brightness before any mean normalisation. -/

noncomputable section
namespace CMBLean
open MeasureTheory Metric Filter
open scoped Topology

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

def boostResponse (k : ℕ) (v : V) (f : V → ℝ) (e : V) : ℝ :=
  -(k : ℝ) * (inner (𝕜 := ℝ) v e * f e) + fderiv ℝ f e (screen e v)

/-- Differentiate the moving-label law at a fixed output direction.
Use a common extension of the input at tilt zero. -/
theorem boost_fixed_reading (k : ℕ) (v : V) (f : V → ℝ) (F : ℝ × V → ℝ)
    (l : TiltLabel V) (hv : l.v = v) (hw : l.w = inner (𝕜 := ℝ) v l.e)
    (h0 : (fun e => F (0,e)) = f) (hf : DifferentiableAt ℝ F (0,l.e))
    (h : ∀ᶠ t in 𝓝 (0:ℝ), F (t,l.label t) = l.D t ^ k * f l.e) :
    HasDerivAt (fun t => F (t,l.e)) (boostResponse k v f l.e) 0 := by
  have a := tilt_fixed l k (f l.e) F hf h
  unfold tiltAngular at a
  rw [h0, hv, hw] at a
  convert a using 1
  unfold boostResponse
  ring

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

/-- Project the pointwise variation. This step does not commute an
uncontrolled derivative past a sphere integral. -/
theorem boost_readings {j : ℕ} (U : RestSpaceForm V j) (k : ℕ) (v : V)
    (f : V → ℝ) (F : ℝ × V → ℝ) (h0 : (fun e => F (0,e)) = f)
    (h : ∀ e, inner (𝕜 := ℝ) e e = 1 → ∃ l : TiltLabel V,
      l.e = e ∧ l.v = v ∧ l.w = inner (𝕜 := ℝ) v l.e ∧ DifferentiableAt ℝ F (0,l.e) ∧
      ∀ᶠ t in 𝓝 (0:ℝ), F (t,l.label t) = l.D t ^ k * f l.e) :
    skyModeTest U (fun e => deriv (fun t => F (t,e)) 0) =
      skyModeTest U (boostResponse k v f) := by
  apply fixed_receiver_multipoles
  intro e he
  obtain ⟨l,rfl,hv,hw,hf,ha⟩ := h e he
  exact (boost_fixed_reading k v f F l hv hw h0 hf ha).deriv

/-- Angular piece with arbitrary finite support, without a radial weight. -/
theorem boost_i10 (b : OrthonormalBasis (Fin 3) ℝ V) (s : Finset ℕ)
    (T : ∀ i : ℕ, RestSpaceForm V (i+1)) (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i)
    (c : ℝ) (v : V) (m : ℕ) (U : RestSpaceForm V (m+2)) (hU : tensorPSTFIn b U = U) :
    let l := (m : ℝ) + 2
    skyModeTest U (boostResponse 0 v (finiteTemperatureSky s T c)) =
      (if m ∈ s then -(l-1) * tensorPairing b (accelerationRaised b v (T m)) U else 0) +
      (if m+2 ∈ s then (l+1)*(l+2)/(2*l+3) * tensorPairing b ((T (m+2)).curryLeft v) U
       else 0) := by
  unfold boostResponse
  simpa only [Nat.cast_zero, neg_zero, zero_mul, zero_add] using
    finite_relabelling_test b s T hT c v m U hU

/-- The modulation changes both neighbours. -/
theorem boost_weights (m : ℕ) :
    let l := (m : ℝ) + 2
    (-4:ℝ) - (l-1) = -(l+3) ∧
    (-4+(l+2)) * velocityUpperWeight (m+2) = (l+1)*(l-2)/(2*l+3) := by
  intro l
  constructor
  · ring
  · simp only [velocityUpperWeight, l, Nat.cast_add, Nat.cast_ofNat, div_eq_mul_inv]
    ring

theorem boost_bolometric (b : OrthonormalBasis (Fin 3) ℝ V) (s : Finset ℕ)
    (T : ∀ i : ℕ, RestSpaceForm V (i+1)) (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i)
    (c : ℝ) (v : V) (m : ℕ) (U : RestSpaceForm V (m+2)) (hU : tensorPSTFIn b U = U) :
    let l := (m : ℝ) + 2
    skyModeTest U (boostResponse 4 v (finiteTemperatureSky s T c)) =
      (if m ∈ s then -(l+3) * tensorPairing b (accelerationRaised b v (T m)) U else 0) +
      (if m+2 ∈ s then (l+1)*(l-2)/(2*l+3) * tensorPairing b ((T (m+2)).curryLeft v) U
       else 0) := by
  have a := finite_velocity_projection b s T hT c v m U hU (-4) 1
  obtain ⟨lo,hi⟩ := boost_weights m
  unfold boostResponse
  simpa only [Nat.cast_ofNat, one_mul, lo, hi] using a

/-- A separate rank-one law. A constant input contributes to the
bolometric dipole even though its angular derivative is zero. -/
theorem boost_dipoles (b : OrthonormalBasis (Fin 3) ℝ V) (s : Finset ℕ)
    (T : ∀ i : ℕ, RestSpaceForm V (i+1)) (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i)
    (c : ℝ) (v : V) (U : RestSpaceForm V 1) :
    let Q := tensorPairing b ((T 1).curryLeft v) U
    skyModeTest U (fun e => boostResponse 0 v (finiteTemperatureSky s T c) e -
      inner (𝕜 := ℝ) v e) = (if 1 ∈ s then 6/5 * Q else 0) - U (fun _ => v) ∧
    skyModeTest U (boostResponse 4 v (finiteTemperatureSky s T c)) =
      -4*c * U (fun _ => v) + (if 1 ∈ s then (-2/5) * Q else 0) := by
  intro Q
  unfold boostResponse
  constructor
  · simpa [Q] using finite_relabelling_dipole b s T hT c v U
  · have a := finite_velocity_dipole b s T hT c v U (-4) 1
    norm_num [Q] at a ⊢
    exact a

/-- The changed input dipole adds the quadrupole of the velocity square. -/
theorem boost_input_dipole (b : OrthonormalBasis (Fin 3) ℝ V) (v : V)
    (D : RestSpaceForm V 1) (U : RestSpaceForm V 2) (hU : tensorPSTFIn b U = U) :
    skyModeTest U (fun e => accelerationSkyTerm v (D - velocityDipole v) 0 1 e -
        accelerationSkyTerm v D 0 1 e) =
      skyModeTest U (fun e => (inner (𝕜 := ℝ) v e)^2) := by
  rw [velocity_dipole_shift b v D U hU, velocity_square_test b v U hU]

/-- Only the Newtonian dipole feeds the bolometric quadrupole. -/
theorem boost_quadrupole (b : OrthonormalBasis (Fin 3) ℝ V) (s : Finset ℕ)
    (T : ∀ i : ℕ, RestSpaceForm V (i+1)) (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i)
    (c : ℝ) (v : V) (U : RestSpaceForm V 2) (hU : tensorPSTFIn b U = U) :
    skyModeTest U (boostResponse 4 v (finiteTemperatureSky s T c)) =
      if 0 ∈ s then -5 * tensorPairing b (accelerationRaised b v (T 0)) U else 0 := by
  have h := boost_bolometric b s T hT c v 0 U hU
  norm_num at h
  simpa using h

/-- Fixed test of a summably bounded series of response modes.
No interchange of the tilt and large-rank limits is used. -/
theorem boost_series (b : OrthonormalBasis (Fin 3) ℝ V)
    (T : ∀ i : ℕ, RestSpaceForm V (i+1)) (hT : ∀ i, tensorPSTFIn b (T i) = T i)
    (v : V) (m : ℕ) (U : RestSpaceForm V (m+2)) (hU : tensorPSTFIn b U = U)
    (a : ℝ) (f : ℕ → V → ℝ) (hf : ∀ i, f i = accelerationSkyTerm v (T i) a 1)
    (hc : ∀ i, Continuous (fun e : sphere (0 : V) 1 => f i e.val))
    {w : ℕ → ℝ} (hw : Summable w) (hb : ∀ i (e : sphere (0 : V) 1), ‖f i e.val‖ ≤ w i) :
    skyModeTest U (fun e => ∑' i, f i e) =
      skyModeTest U (f m) + skyModeTest U (f (m+2)) := by
  have h := sky_tail_projection U f hc hw hb
  have k : Tendsto (fun s : Finset ℕ => ∑ i ∈ s, skyModeTest U (f i)) atTop
      (𝓝 (skyModeTest U (f m) + skyModeTest U (f (m+2)))) := by
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop ({m,m+2} : Finset ℕ)] with s hs
    have a' : ({m,m+2} : Finset ℕ) ⊆ s := hs
    have q := Finset.sum_subset (f := fun i => skyModeTest U (f i)) a'
      (by
        intro i _ hn
        simp only [Finset.mem_insert, Finset.mem_singleton] at hn
        change skyModeTest U (f i) = 0
        rw [hf i]
        exact acceleration_other_mode_test b i v (T i) U (hT i) hU (by omega) (by omega) a 1)
    simpa [show m ≠ m+2 by omega] using q
  exact tendsto_nhds_unique (show Tendsto (fun s : Finset ℕ =>
    ∑ i ∈ s, skyModeTest U (f i)) atTop (𝓝 (skyModeTest U (fun e => ∑' i, f i e))) from h) k

/-- Comparison of two computations at the same physical receiver, with
common incoming data on the selected rays. The finite expansion is supplied
for the Newtonian reading alone. -/
theorem boost_receiver {M S C N : Type*}
    [NormedAddCommGroup M] [NormedSpace ℝ M] [NormedAddCommGroup S] [NormedSpace ℝ S]
    [NormedAddCommGroup C] [NormedSpace ℝ C] [NormedAddCommGroup N] [NormedSpace ℝ N]
    {u : M} {e : V → M} {F G : M → ℝ} (r : IncomingReceiver S C N u e F G)
    (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm V (i+1)) (c : ℝ)
    (h : ∀ x, inner (𝕜 := ℝ) x x = 1 →
      directionalBrightness G u (e x) = finiteTemperatureSky s T c x)
    {j : ℕ} (U : RestSpaceForm V j) :
    skyModeTest U (fun x => directionalBrightness F u (e x)) =
      skyModeTest U (finiteTemperatureSky s T c) := by
  apply fixed_receiver_multipoles
  intro x hx
  exact (incoming_brightness r x hx).2.trans (h x hx)

/-- At rank three a cut after the octupole deletes the contraction
with rank four. The lower neighbour cancels from the difference. -/
theorem boost_cut_difference (b : OrthonormalBasis (Fin 3) ℝ V)
    (T : ∀ i : ℕ, RestSpaceForm V (i+1)) (hT : ∀ i, tensorPSTFIn b (T i) = T i)
    (c : ℝ) (v : V) (U : RestSpaceForm V 3) (hU : tensorPSTFIn b U = U) :
    let f := fun n : ℕ => finiteTemperatureSky (Finset.range n) T c
    skyModeTest U (boostResponse 4 v (f 4)) - skyModeTest U (boostResponse 4 v (f 3)) =
      4/9 * tensorPairing b ((T 3).curryLeft v) U := by
  intro f
  dsimp only [f]
  rw [boost_bolometric b _ T (fun i _ => hT i) c v 1 U hU,
    boost_bolometric b _ T (fun i _ => hT i) c v 1 U hU]
  norm_num [Finset.mem_range]

/-- Axial Legendre modes, unit at the pole. -/
def boostP3 (x : ℝ) : ℝ := (5*x^3 - 3*x)/2
def boostP4 (x : ℝ) : ℝ := (35*x^4 - 30*x^2 + 3)/8
def boostP5 (x : ℝ) : ℝ := (63*x^5 - 70*x^3 + 15*x)/8

def boostAxis (k : ℝ) (f : ℝ → ℝ) (x : ℝ) :=
  (1-x^2) * deriv f x - k*x*f x

/-- Differentiate the actual degree-four polynomial. -/
theorem boost_axis_derivative (x : ℝ) :
    HasDerivAt boostP4 ((35*x^3-15*x)/2) x := by
  have d := hasDerivAt_id' x
  have h := ((((d.pow 4).const_mul 35).sub ((d.pow 2).const_mul 30)).add_const 3).div_const 8
  convert h using 1
  norm_num
  ring

theorem boost_axis_modes (x : ℝ) :
    boostAxis 0 boostP4 x = (20/9)*boostP3 x - (20/9)*boostP5 x ∧
    boostAxis 4 boostP4 x = (4/9)*boostP3 x - (40/9)*boostP5 x := by
  unfold boostAxis
  rw [(boost_axis_derivative x).deriv]
  unfold boostP3 boostP4 boostP5
  constructor <;> ring

/-- Extract rank three on the span of P3 and P5 only. -/
def boostReadThree (f : ℝ → ℝ) := (23*f 1 - 256*f (1/2))/135

theorem boost_axis_read (a b : ℝ) :
    boostReadThree (fun x => a * boostP3 x + b * boostP5 x) = a := by
  unfold boostReadThree boostP3 boostP5
  ring

/-- The input P4 is discarded by the cutoff three. Projecting the boosted
sky first instead retains a nonzero P3 coefficient. -/
theorem boost_cutoff_test :
    boostReadThree (boostAxis 4 boostP4) = 4/9 ∧
    boostReadThree (boostAxis 4 (fun _ => 0)) = 0 ∧
    boostReadThree (boostAxis 4 boostP4) ≠ boostReadThree (boostAxis 4 (fun _ => 0)) := by
  have h : boostAxis 4 boostP4 = fun x => 4/9 * boostP3 x + (-(40/9)) * boostP5 x := by
    funext x
    rw [(boost_axis_modes x).2, neg_mul, sub_eq_add_neg]
  rw [h, boost_axis_read]
  norm_num [boostReadThree, boostAxis]

end CMBLean
