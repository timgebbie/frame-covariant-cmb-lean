import CMBLean.SkySpectrum

/-! The term of order four in the two-point function of (88).
The two sightlines are indexed by 0 and 1. The differentiated covariance
representations are hypotheses, with the same separation r throughout. -/
noncomputable section
open MeasureTheory ProbabilityTheory
namespace CMBLean

abbrev SkyDeflections := Fin 2 → SkyPlane
abbrev SkySources := Fin 2 → RemapSource 2

def skyGradientTerm (a : SkyPlane) (s : RemapSource 2) : ℝ :=
  ∑ i, a i * s.2.1 i

def skyHessianTerm (a : SkyPlane) (s : RemapSource 2) : ℝ :=
  (1/2 : ℝ) * ∑ i, ∑ j, a i * a j * s.2.2 i j

def skyPairPower (a : SkyDeflections) (s : SkySources) : ℝ :=
  skyGradientTerm (a 0) (s 0) * skyGradientTerm (a 1) (s 1) +
    skyHessianTerm (a 0) (s 0) * (s 1).1 + (s 0).1 * skyHessianTerm (a 1) (s 1)

def skyAA (b c i j : Fin 2) (a : SkyDeflections) : ℝ := a b i * a c j

def skyGG (i j : Fin 2) (s : SkySources) : ℝ := (s 0).2.1 i * (s 1).2.1 j

def skyHT (b i j : Fin 2) (s : SkySources) : ℝ :=
  (s b).2.2 i j * (s (1-b)).1

def skyPairEntry (i j : Fin 2) (a : SkyDeflections) (s : SkySources) : ℝ :=
  skyAA 0 1 i j a * skyGG i j s +
    (1/2 : ℝ) * (skyAA 0 0 i j a * skyHT 0 i j s) +
    (1/2 : ℝ) * (skyAA 1 1 i j a * skyHT 1 i j s)

theorem sky_pair_expansion (a : SkyDeflections) (s : SkySources) :
    skyPairPower a s = ∑ i, ∑ j, skyPairEntry i j a s := by
  simp only [skyPairPower, skyGradientTerm, skyHessianTerm, skyPairEntry,
    skyAA, skyGG, skyHT, sub_zero, sub_self, Fin.sum_univ_two]
  ring

/-- Coincident sightlines recover the real quartic coefficient from T17. -/
theorem sky_pair_coincident (a : SkyPlane) (s : RemapSource 2) :
    skyPairPower (fun _ => a) (fun _ => s) =
      (remapPower s.1 (skyGradientTerm a s) (skyHessianTerm a s)).coeff 4 := by
  unfold skyGradientTerm skyHessianTerm
  rw [sky_pair_expansion, (remap_local_coefficients s.1 a s.2.1 s.2.2).2]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  unfold skyPairEntry skyAA skyGG skyHT
  ring

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
  {A : Ω → SkyDeflections} {S : Ω → SkySources}

/-- Isotropic same-point covariance fixes the half-trace in (89). -/
theorem sky_variance_trace (b : Fin 2) (R : ℝ)
    (ha : ∀ i, Integrable (fun ω => skyAA b b i i (A ω)) μ)
    (hd : ∀ i, (∫ ω, skyAA b b i i (A ω) ∂μ) = R) :
    (1/2 : ℝ) * (∫ ω, skyDot (A ω b) (A ω b) ∂μ) = R := by
  change (1/2 : ℝ) * (∫ ω, ∑ i, skyAA b b i i (A ω) ∂μ) = R
  rw [integral_finset_sum Finset.univ (f := fun i ω => skyAA b b i i (A ω))
    (fun i _ => ha i), Fin.sum_univ_two, hd, hd]
  ring

variable (hi : IndepFun A S μ)
  (ha : ∀ b c i j, Integrable (fun ω => skyAA b c i j (A ω)) μ)
  (hg : ∀ i j, Integrable (fun ω => skyGG i j (S ω)) μ)
  (hh : ∀ b i j, Integrable (fun ω => skyHT b i j (S ω)) μ)

include hi ha hg hh

theorem sky_pair_factor (i j : Fin 2) :
    Integrable (fun ω => skyPairEntry i j (A ω) (S ω)) μ ∧
    (∫ ω, skyPairEntry i j (A ω) (S ω) ∂μ) =
      (∫ ω, skyAA 0 1 i j (A ω) ∂μ) * (∫ ω, skyGG i j (S ω) ∂μ) +
      (1/2 : ℝ) * ((∫ ω, skyAA 0 0 i j (A ω) ∂μ) * (∫ ω, skyHT 0 i j (S ω) ∂μ)) +
      (1/2 : ℝ) * ((∫ ω, skyAA 1 1 i j (A ω) ∂μ) * (∫ ω, skyHT 1 i j (S ω) ∂μ)) := by
  have ma (b c : Fin 2) : Measurable (skyAA b c i j) := by unfold skyAA; fun_prop
  have mg : Measurable (skyGG i j) := by unfold skyGG; fun_prop
  have mh (b : Fin 2) : Measurable (skyHT b i j) := by unfold skyHT; fun_prop
  have ig := hi.comp (ma 0 1) mg
  have ih (b : Fin 2) := hi.comp (ma b b) (mh b)
  have x := ig.integrable_mul (ha 0 1 i j) (hg i j)
  have y (b : Fin 2) := ((ih b).integrable_mul (ha b b i j) (hh b i j)).const_mul (1/2 : ℝ)
  refine ⟨(x.add (y 0)).add (y 1), ?_⟩
  unfold skyPairEntry
  erw [integral_add (x.add'' (y 0)) (y 1), integral_add x (y 0),
    integral_const_mul, integral_const_mul,
    ig.integral_mul_of_integrable (ha 0 1 i j) (hg i j),
    (ih 0).integral_mul_of_integrable (ha 0 0 i j) (hh 0 i j),
    (ih 1).integral_mul_of_integrable (ha 1 1 i j) (hh 1 i j)]
  rfl

/-- Synthesis form of (90). The potential and temperature spectra enter
only through the covariance representations of the differentiated fields. -/
theorem sky_pair_spectrum (r : SkyPlane) (C P : SkyPlane → ℝ) (R : ℝ)
    (hC : ∀ i j, Integrable (skyMoment C i j))
    (hP : ∀ i j, Integrable (skyMoment P i j))
    (hd : ∀ b i j, (∫ ω, skyAA b b i j (A ω) ∂μ) = skyDiag R i j)
    (hα : ∀ i j, Complex.ofReal (∫ ω, skyAA 0 1 i j (A ω) ∂μ) = skyInv r (skyMoment P i j))
    (hG : ∀ i j, Complex.ofReal (∫ ω, skyGG i j (S ω) ∂μ) = skyInv r (skyMoment C i j))
    (hH : ∀ b i j, Complex.ofReal (∫ ω, skyHT b i j (S ω) ∂μ) = -skyInv r (skyMoment C i j)) :
    Integrable (fun ω => skyPairPower (A ω) (S ω)) μ ∧
    Complex.ofReal (∫ ω, skyPairPower (A ω) (S ω) ∂μ) = skyInv r (skyCorrection C P R) := by
  let f (i j : Fin 2) (ω : Ω) := skyPairEntry i j (A ω) (S ω)
  have h (i j : Fin 2) : Integrable (f i j) μ := (sky_pair_factor hi ha hg hh i j).1
  have hs (i : Fin 2) : Integrable (fun ω => ∑ j, f i j ω) μ :=
    integrable_finset_sum Finset.univ (f := f i) (fun j _ => h i j)
  simp only [sky_pair_expansion]
  refine ⟨integrable_finset_sum Finset.univ (f := fun i ω => ∑ j, f i j ω)
    (fun i _ => hs i), ?_⟩
  erw [integral_finset_sum Finset.univ (f := fun i ω => ∑ j, f i j ω) (fun i _ => hs i),
    Complex.ofReal_sum, sky_correction_inverse hC hP R r]
  apply Finset.sum_congr rfl
  intro i _
  rw [integral_finset_sum Finset.univ (f := f i) (fun j _ => h i j), Complex.ofReal_sum]
  apply Finset.sum_congr rfl
  intro j _
  unfold f
  rw [(sky_pair_factor hi ha hg hh i j).2, hd, hd]
  simp only [Complex.ofReal_add, Complex.ofReal_mul, Complex.ofReal_div,
    Complex.ofReal_one, Complex.ofReal_ofNat, hα, hG, hH]
  ring

end CMBLean
