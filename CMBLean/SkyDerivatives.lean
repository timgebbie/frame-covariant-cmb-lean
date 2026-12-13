import CMBLean.SkyPairPower
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Complex.RealDeriv

/-! Differentiation of homogeneous scalar second moments on the flat sky.
The two coordinates refer to an orthonormal screen. The sign of each
derivative is fixed by the separation x - y. -/
noncomputable section
open MeasureTheory Filter
open scoped Topology
namespace CMBLean

def skyShift (x : SkyPlane) (i : Fin 2) (t : ℝ) : SkyPlane := x + Pi.single i t

def skyFirst (C : SkyPlane → ℝ) (i : Fin 2) (k : SkyPlane) : ℝ := k i * C k

private theorem shifted_dot (r k : SkyPlane) (i : Fin 2) (t : ℝ) :
    skyDot k (skyShift r i t) = skyDot k r + k i * t := by
  fin_cases i <;> simp [skyDot, skyShift, Fin.sum_univ_two, Pi.single_apply] <;> ring

private theorem shifted_wave (r k : SkyPlane) (i : Fin 2) (s t : ℝ) :
    HasDerivAt (fun u => skyWave (skyShift r i (s*u)) k)
      (skyWave (skyShift r i (s*t)) k * ((k i : ℂ) * s * Complex.I)) t := by
  have hd : HasDerivAt (fun u => skyDot k r + k i * (s*u)) (k i * s) t := by
    simpa using (((hasDerivAt_id' t).const_mul s).const_mul (k i)).const_add (skyDot k r)
  simp only [skyWave, shifted_dot]
  simpa only [Complex.ofReal_mul] using (hd.ofReal_comp.mul_const Complex.I).cexp

/-- Differentiate the synthesis along a coordinate at speed s.
The first absolute spectral moment dominates the phase derivative. -/
theorem sky_synthesis_derivative (r : SkyPlane) (i : Fin 2) (s : ℝ)
    {C : SkyPlane → ℝ} (hc : Integrable C) (hi : Integrable (skyFirst C i)) :
    HasDerivAt (fun t => skyInv (skyShift r i (s*t)) C)
      ((s : ℂ) * Complex.I * skyInv r (skyFirst C i)) 0 := by
  let F (t : ℝ) (k : SkyPlane) := skyWave (skyShift r i (s*t)) k * (C k : ℂ)
  let D (t : ℝ) (k : SkyPlane) :=
    ((s : ℂ) * Complex.I) * (skyWave (skyShift r i (s*t)) k * (skyFirst C i k : ℂ))
  have hw (t : ℝ) : Continuous (skyWave (skyShift r i (s*t))) := by
    unfold skyWave skyDot
    fun_prop
  have hm (t : ℝ) : AEStronglyMeasurable (F t) volume :=
    (hw t).aestronglyMeasurable.mul hc.ofReal.aestronglyMeasurable
  have h0 : Integrable (F 0) := by
    refine hc.norm.mono' (hm 0) ?_
    filter_upwards with k
    simp [F, skyWave, Complex.norm_exp]
  have hd : AEStronglyMeasurable (D 0) volume :=
    ((hw 0).aestronglyMeasurable.mul hi.ofReal.aestronglyMeasurable).const_mul
      ((s : ℂ) * Complex.I)
  have hu (k : SkyPlane) (t : ℝ) : HasDerivAt (fun u => F u k) (D t k) t := by
    have h := (shifted_wave r k i s t).mul_const (C k : ℂ)
    unfold F D skyFirst
    rw [Complex.ofReal_mul]
    convert h using 1
    ring
  have h := (hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F := F) (F' := D) (x₀ := 0) (μ := volume)
    (show (0 : ℝ) < 1 by norm_num) (Eventually.of_forall hm) h0 hd
    (bound := fun k => ‖s‖ * ‖skyFirst C i k‖)
    (by
      filter_upwards with k
      intro t _
      simp [D, skyWave, Complex.norm_exp])
    (hi.norm.const_mul ‖s‖)
    (Eventually.of_forall fun k t _ => hu k t)).2
  have he : (∫ k, D 0 k) =
      ((s : ℂ) * Complex.I) * ∫ k, skyWave r k * (skyFirst C i k : ℂ) := by
    simp [D, skyShift, integral_const_mul]
  rw [he] at h
  unfold skyInv
  rw [mul_left_comm ((s : ℂ) * Complex.I) (skyWeight : ℂ)]
  exact h.const_mul (skyWeight : ℂ)

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}

/-- Move the first factor along one coordinate with the second factor fixed.
Require a common integrable bound only locally and for this product. -/
structure SkyProductDiff (μ : Measure Ω) (X D : ℝ → Ω → ℝ) (Y : Ω → ℝ) : Prop where
  meas : ∀ᶠ t in 𝓝 (0 : ℝ), AEStronglyMeasurable (fun ω => X t ω * Y ω) μ
  base : Integrable (fun ω => X 0 ω * Y ω) μ
  dmeas : AEStronglyMeasurable (fun ω => D 0 ω * Y ω) μ
  local_bound : ∃ ε : ℝ, 0 < ε ∧ ∃ B : Ω → ℝ, Integrable B μ ∧
    ∀ᵐ ω ∂μ, ∀ t ∈ Metric.ball (0 : ℝ) ε,
      HasDerivAt (fun u => X u ω) (D t ω) t ∧ ‖D t ω * Y ω‖ ≤ B ω

theorem sky_product_derivative {X D : ℝ → Ω → ℝ} {Y : Ω → ℝ}
    (h : SkyProductDiff μ X D Y) :
    Integrable (fun ω => D 0 ω * Y ω) μ ∧
    HasDerivAt (fun t => ∫ ω, X t ω * Y ω ∂μ) (∫ ω, D 0 ω * Y ω ∂μ) 0 := by
  obtain ⟨ε, hε, B, hb, he⟩ := h.local_bound
  exact hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F := fun t ω => X t ω * Y ω) (F' := fun t ω => D t ω * Y ω)
    hε h.meas h.base h.dmeas (he.mono fun ω hw t ht => (hw t ht).2)
    hb (he.mono fun ω hw t ht => (hw t ht).1.mul_const (Y ω))

abbrev SkyScalar (Ω : Type*) := SkyPlane → Ω → ℝ
abbrev SkyGrad (Ω : Type*) := Fin 2 → SkyScalar Ω
abbrev SkyHess (Ω : Type*) := Fin 2 → SkyGrad Ω

/-- A homogeneous scalar second moment and the local conditions required
for a derivative at each of two positions. No Hessian of the potential is used. -/
structure SkyScalarCov (μ : Measure Ω) (X : SkyScalar Ω) (G : SkyGrad Ω)
    (C : SkyPlane → ℝ) : Prop where
  finite : Integrable C
  first : ∀ i, Integrable (skyFirst C i)
  second : ∀ i j, Integrable (skyMoment C i j)
  scalar : ∀ x y, Complex.ofReal (∫ ω, X x ω * X y ω ∂μ) = skyInv (x-y) C
  left : ∀ x y i, SkyProductDiff μ (fun t => X (skyShift x i t))
    (fun t => G i (skyShift x i t)) (X y)
  right : ∀ x y i j, SkyProductDiff μ (fun t => X (skyShift y j t))
    (fun t => G j (skyShift y j t)) (G i x)

def SkyHessianDiff (μ : Measure Ω) (X : SkyScalar Ω) (G : SkyGrad Ω)
    (H : SkyHess Ω) : Prop :=
  ∀ x y i j, SkyProductDiff μ (fun t => G i (skyShift x j t))
    (fun t => H i j (skyShift x j t)) (X y)

variable {X : SkyScalar Ω} {G : SkyGrad Ω} {H : SkyHess Ω} {C : SkyPlane → ℝ}

private theorem shift_left (x y : SkyPlane) (i : Fin 2) (t : ℝ) :
    skyShift x i t - y = skyShift (x-y) i (1*t) := by
  unfold skyShift
  rw [one_mul]
  abel

private theorem shift_right (x y : SkyPlane) (i : Fin 2) (t : ℝ) :
    x - skyShift y i t = skyShift (x-y) i (-1*t) := by
  ext j
  simp [skyShift, Pi.single_apply]
  split <;> ring

theorem sky_gradient_scalar (h : SkyScalarCov μ X G C) (x y : SkyPlane) (i : Fin 2) :
    Complex.ofReal (∫ ω, G i x ω * X y ω ∂μ) = Complex.I * skyInv (x-y) (skyFirst C i) := by
  have a := (sky_product_derivative (h.left x y i)).2.ofReal_comp
  simp only [h.scalar, shift_left, show skyShift x i 0 = x by simp [skyShift]] at a
  simpa using a.unique (sky_synthesis_derivative (x-y) i 1 h.finite (h.first i))

private theorem first_first (C : SkyPlane → ℝ) (i j : Fin 2) :
    skyFirst (skyFirst C i) j = skyMoment C i j := by
  funext k
  unfold skyFirst skyMoment
  ring

theorem sky_gradient_pair (h : SkyScalarCov μ X G C) (x y : SkyPlane) (i j : Fin 2) :
    Complex.ofReal (∫ ω, G i x ω * G j y ω ∂μ) = skyInv (x-y) (skyMoment C i j) := by
  have a := (sky_product_derivative (h.right x y i j)).2.ofReal_comp
  have he (z : SkyPlane) (ω : Ω) : X z ω * G i x ω = G i x ω * X z ω := mul_comm _ _
  have hd (z : SkyPlane) (ω : Ω) : G j z ω * G i x ω = G i x ω * G j z ω := mul_comm _ _
  simp only [show skyShift y j 0 = y by simp [skyShift], he, hd,
    sky_gradient_scalar h, shift_right] at a
  have b := (sky_synthesis_derivative (x-y) j (-1) (h.first i)
    (by rw [first_first]; exact h.second i j)).const_mul Complex.I
  have e := a.unique b
  rw [first_first, Complex.ofReal_neg, Complex.ofReal_one] at e
  rw [e]
  linear_combination -(skyInv (x-y) (skyMoment C i j)) * Complex.I_sq

theorem sky_hessian_scalar (h : SkyScalarCov μ X G C) (hh : SkyHessianDiff μ X G H)
    (x y : SkyPlane) (i j : Fin 2) :
    Complex.ofReal (∫ ω, H i j x ω * X y ω ∂μ) = -skyInv (x-y) (skyMoment C i j) := by
  have a := (sky_product_derivative (hh x y i j)).2.ofReal_comp
  simp only [show skyShift x j 0 = x by simp [skyShift], sky_gradient_scalar h, shift_left] at a
  have b := (sky_synthesis_derivative (x-y) j 1 (h.first i)
    (by rw [first_first]; exact h.second i j)).const_mul Complex.I
  have e := a.unique b
  rw [first_first, Complex.ofReal_one] at e
  rw [e]
  linear_combination (skyInv (x-y) (skyMoment C i j)) * Complex.I_sq

end CMBLean
