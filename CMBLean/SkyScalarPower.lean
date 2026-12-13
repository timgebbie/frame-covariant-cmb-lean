import CMBLean.SkyDerivatives
import CMBLean.SkyRadial

/-! Application of the differentiated scalar covariances to (89) and (90). -/
noncomputable section
open MeasureTheory ProbabilityTheory
namespace CMBLean
variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
  {X U : SkyScalar Ω} {G A : SkyGrad Ω} {H : SkyHess Ω}
  {P : ℝ → ℝ} {C : SkyPlane → ℝ}

def skyDeflectionAt (A : SkyGrad Ω) (x : Fin 2 → SkyPlane) (ω : Ω) : SkyDeflections :=
  fun b i => A i (x b) ω

def skySourceAt (X : SkyScalar Ω) (G : SkyGrad Ω) (H : SkyHess Ω)
    (x : Fin 2 → SkyPlane) (ω : Ω) : SkySources :=
  fun b => (X (x b) ω, fun i => G i (x b) ω, fun i j => H i j (x b) ω)

private theorem grad_integrable (h : SkyScalarCov μ X G C) (x y : SkyPlane) (i j : Fin 2) :
    Integrable (fun ω => G i x ω * G j y ω) μ := by
  simpa only [show skyShift x i 0 = x by simp [skyShift]] using
    (sky_product_derivative (h.right y x j i)).1

theorem sky_radial_deflection (h : SkyScalarCov μ U A (skyRadial P))
    (x : SkyPlane) (i j : Fin 2) :
    (∫ ω, A i x ω * A j x ω ∂μ) = skyDiag (skyR P) i j := by
  apply Complex.ofReal_injective
  rw [sky_gradient_pair h, sub_self, sky_radial_zero_lag P h.second]

private theorem second_even (h : SkyScalarCov μ X G C) (x y : SkyPlane) (i j : Fin 2) :
    skyInv (y-x) (skyMoment C i j) = skyInv (x-y) (skyMoment C i j) := by
  have he : skyMoment C i j = skyMoment C j i := by
    funext k
    unfold skyMoment
    rw [mul_comm (k i) (k j)]
  conv_rhs => rw [he]
  rw [← sky_gradient_pair h, ← sky_gradient_pair h]
  congr 1
  apply integral_congr_ae
  filter_upwards with ω
  exact mul_comm _ _

variable [IsProbabilityMeasure μ]

theorem sky_radial_variance (h : SkyScalarCov μ U A (skyRadial P)) (x : SkyPlane) :
    (1/2 : ℝ) * (∫ ω, skyDot (fun i => A i x ω) (fun i => A i x ω) ∂μ) =
      (1 / (4 * Real.pi)) * ∫ L in Set.Ioi (0 : ℝ), L^3 * P L := by
  exact sky_variance_trace (μ := μ) (A := skyDeflectionAt A (fun _ => x)) 0 (skyR P)
    (fun i => grad_integrable h x x i i)
    (fun i => by simpa [skyAA, skyDeflectionAt, skyDiag] using sky_radial_deflection h x i i)

/-- The spectral synthesis follows directly from the two scalar covariances.
Only the source requires Hessians. -/
theorem sky_scalar_remapping (x : Fin 2 → SkyPlane) (ht : SkyScalarCov μ X G C)
    (hp : SkyScalarCov μ U A (skyRadial P)) (hh : SkyHessianDiff μ X G H)
    (hi : IndepFun (skyDeflectionAt A x) (skySourceAt X G H x) μ) :
    Integrable (fun ω => skyPairPower (skyDeflectionAt A x ω) (skySourceAt X G H x ω)) μ ∧
    Complex.ofReal (∫ ω, skyPairPower (skyDeflectionAt A x ω) (skySourceAt X G H x ω) ∂μ) =
      skyInv (x 0 - x 1) (skyCorrection C (skyRadial P) (skyR P)) := by
  refine sky_pair_spectrum hi
    (fun b c i j => grad_integrable hp (x b) (x c) i j)
    (fun i j => grad_integrable ht (x 0) (x 1) i j) ?_
    (x 0 - x 1) C (skyRadial P) (skyR P) ht.second hp.second
    (fun b i j => sky_radial_deflection hp (x b) i j)
    (fun i j => sky_gradient_pair hp (x 0) (x 1) i j)
    (fun i j => sky_gradient_pair ht (x 0) (x 1) i j) ?_
  · intro b i j
    simpa only [skyHT, skySourceAt, show skyShift (x b) j 0 = x b by simp [skyShift]] using
      (sky_product_derivative (hh (x b) (x (1-b)) i j)).1
  · intro b i j
    change Complex.ofReal (∫ ω, H i j (x b) ω * X (x (1-b)) ω ∂μ) =
      -skyInv (x 0 - x 1) (skyMoment C i j)
    rw [sky_hessian_scalar ht hh]
    fin_cases b
    · rfl
    · exact congrArg Neg.neg (second_even ht (x 0) (x 1) i j)

end CMBLean
