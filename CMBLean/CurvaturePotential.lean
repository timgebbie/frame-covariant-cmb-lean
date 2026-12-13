import CMBLean.PSTF2
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

noncomputable section
namespace CMBLean

/-- Components in an orthonormal rest triad. The acceleration gradient,
shear rate and intrinsic Ricci tensor denote their PSTF parts. The two
input equations are for an irrotational congruence. -/
def irrotationalGauss (R σ σdot DA πstress : RestMatrix) (Θ : ℝ) (A : Fin 3 → ℝ) : Prop :=
  R = -σdot - Θ • σ + DA + pstf2 (rawTensor2 A) + πstress

def irrotationalShear (σ σdot DA E πstress : RestMatrix) (Θ : ℝ) (A : Fin 3 → ℝ) : Prop :=
  σdot - DA = -((2/3 : ℝ)*Θ) • σ + pstf2 (rawTensor2 A) - pstf2 (σ * σ.transpose) -
    (E - (1/2 : ℝ) • πstress)

/-- Eq. (66). Both acceleration terms cancel before any restriction on shear. -/
theorem gauss_pstf_reduction (R σ σdot DA E πstress : RestMatrix) (Θ : ℝ) (A : Fin 3 → ℝ)
    (hGauss : irrotationalGauss R σ σdot DA πstress Θ A)
    (hShear : irrotationalShear σ σdot DA E πstress Θ A) :
    R = E + (1/2 : ℝ) • πstress - (Θ/3) • σ + pstf2 (σ * σ.transpose) := by
  unfold irrotationalGauss at hGauss
  unfold irrotationalShear at hShear
  rw [hGauss, sub_eq_iff_eq_add.mp hShear]
  module

theorem gauss_shear_free (R σ σdot DA E πstress : RestMatrix) (Θ : ℝ) (A : Fin 3 → ℝ)
    (hGauss : irrotationalGauss R σ σdot DA πstress Θ A)
    (hShear : irrotationalShear σ σdot DA E πstress Θ A) (hσ : σ = 0) :
    R = E + (1/2 : ℝ) • πstress := by
  rw [gauss_pstf_reduction R σ σdot DA E πstress Θ A hGauss hShear, hσ]
  simp [pstf2]

private theorem project_scale (c : ℝ) (T : RestMatrix) :
    pstf2 (c • T) = c • pstf2 T := by
  simp only [pstf2, Matrix.trace_smul, Matrix.transpose_smul, smul_eq_mul]
  module

/-- Appendix E. Project (66) with the tensor sector map. The coefficient of
ε is (E1) with H = Θ/3. Keep the exact quadratic remainder visible. -/
theorem gauss_tensor_expansion (P : RestMatrix →ₗ[ℝ] RestMatrix)
    (R σ E πstress : RestMatrix) (Θ ε : ℝ)
    (h66 : R = ε • E + (1/2 : ℝ) • (ε • πstress) - (Θ/3) • (ε • σ) +
      pstf2 ((ε • σ) * (ε • σ).transpose)) :
    P R = ε • (P E + (1/2 : ℝ) • P πstress - (Θ/3) • P σ) +
      ε^2 • P (pstf2 (σ * σ.transpose)) := by
  rw [h66, Matrix.transpose_smul, Matrix.smul_mul, Matrix.mul_smul]
  simp only [project_scale, map_add, map_sub, map_smul]
  module

/-- At retained scalar order the two curvature relations give a kernel
statement, independently of any choice of boundary conditions. -/
theorem curvature_hessian_kernel {F : Type*} [AddCommGroup F] [Module ℝ F]
    (H : F →ₗ[ℝ] RestMatrix) (ΦC ΦH : F) (R E πstress : RestMatrix)
    (h63 : R = -H ΦC) (h64 : E + (1/2 : ℝ) • πstress = -H ΦH)
    (h66 : R = E + (1/2 : ℝ) • πstress) :
    H (ΦC - ΦH) = 0 := by
  rw [map_sub]
  exact sub_eq_zero.mpr (neg_injective (h63.symm.trans (h66.trans h64)))

theorem curvature_potential_on_domain {F : Type*} [AddCommGroup F] [Module ℝ F]
    (H : F →ₗ[ℝ] RestMatrix) (S : Set F) (hinj : Set.InjOn H S)
    (ΦC ΦH : F) (hC : ΦC ∈ S) (hH : ΦH ∈ S) (R E πstress : RestMatrix)
    (h63 : R = -H ΦC) (h64 : E + (1/2 : ℝ) • πstress = -H ΦH)
    (h66 : R = E + (1/2 : ℝ) • πstress) : ΦC = ΦH := by
  have h := curvature_hessian_kernel H ΦC ΦH R E πstress h63 h64 h66
  rw [map_sub] at h
  exact hinj hC hH (sub_eq_zero.mp h)

/-- Cartesian partial derivatives on a flat patch, evaluated by varying one coordinate. -/
def flatPartial (i : Fin 3) (f : (Fin 3 → ℝ) → ℝ) (x : Fin 3 → ℝ) :=
  deriv (fun t : ℝ => f (Function.update x i (x i + t))) 0

def flatHessian (f : (Fin 3 → ℝ) → ℝ) (x : Fin 3 → ℝ) : RestMatrix :=
  fun i j => flatPartial i (flatPartial j f) x

def flatProfile (a : ℝ) (v : Fin 3 → ℝ) (k : ℝ) (x : Fin 3 → ℝ) :=
  a + ∑ i, (v i * x i + k * (x i)^2)

private theorem profile_line (a : ℝ) (v : Fin 3 → ℝ) (k : ℝ) (x : Fin 3 → ℝ) (i : Fin 3) :
    HasDerivAt (fun t : ℝ => flatProfile a v k (Function.update x i (x i + t)))
      (v i + 2*k*x i) 0 := by
  let c := ∑ j ∈ Finset.univ.erase i, (v j * x j + k * (x j)^2)
  have hf : (fun t : ℝ => flatProfile a v k (Function.update x i (x i + t))) =
      fun t : ℝ => a + ((v i * (x i+t) + k * (x i+t)^2) + c) := by
    funext t
    unfold flatProfile
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i), Function.update_self]
    congr 1
    congr 1
    apply Finset.sum_congr rfl
    intro j hj
    rw [Function.update_of_ne (Finset.mem_erase.mp hj).1]
  rw [hf]
  have h := (hasDerivAt_id (0:ℝ)).const_add (x i)
  have hd := (((h.const_mul (v i)).add ((h.pow 2).const_mul k)).add_const c).const_add a
  convert hd using 1
  simp
  ring

/-- Constant, affine and isotropic quadratic freedom. The ordinary Hessian
of the quadratic survives even though its PSTF projection vanishes. -/
theorem flat_profile_hessian (a : ℝ) (v : Fin 3 → ℝ) (k : ℝ) (x : Fin 3 → ℝ) :
    flatHessian (flatProfile a v k) x = (2*k) • (1 : RestMatrix) := by
  ext i j
  have hj : flatPartial j (flatProfile a v k) = fun y => v j + 2*k*y j :=
    funext fun y => (profile_line a v k y j).deriv
  change flatPartial i (flatPartial j (flatProfile a v k)) x = _
  rw [hj, flatPartial, Matrix.smul_apply, smul_eq_mul, Matrix.one_apply]
  by_cases h : i = j
  · subst j
    have hd := (((hasDerivAt_id (0:ℝ)).const_add (x i)).const_mul (2*k)).const_add (v i)
    simpa using hd.deriv
  · simp [Function.update_of_ne (Ne.symm h), h]

theorem flat_profile_kernel (a : ℝ) (v : Fin 3 → ℝ) (k : ℝ) (x : Fin 3 → ℝ) :
    pstf2 (flatHessian (flatProfile a v k) x) = 0 ∧
      Matrix.trace (flatHessian (flatProfile a v k) x) = 6*k := by
  rw [flat_profile_hessian, project_scale]
  have h : pstf2 (1 : RestMatrix) = 0 := by
    rw [pstf2, Matrix.transpose_one, Matrix.trace_one, Fintype.card_fin]
    ext i j
    simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.add_apply, Matrix.zero_apply,
      smul_eq_mul, Nat.cast_ofNat]
    ring
  rw [h, smul_zero]
  simp [Matrix.trace_smul, Matrix.trace_one] <;> ring

/-- The real symbol applies separately to either quadrature of a flat mode. -/
def flatModeHessian (q : Fin 3 → ℝ) : ℝ →ₗ[ℝ] RestMatrix where
  toFun a := (-a) • pstf2 (rawTensor2 q)
  map_add' a b := by rw [neg_add, add_smul]
  map_smul' c a := by simp [smul_eq_mul, smul_smul]

/-- Differentiate a real plane wave of arbitrary phase twice, including the
minus sign of the Cartesian Hessian. -/
theorem flat_wave_hessian (q : Fin 3 → ℝ) (phase a : ℝ) (x : Fin 3 → ℝ) :
    let f := fun y => a * Real.cos (flatProfile phase q 0 y)
    pstf2 (flatHessian f x) = flatModeHessian q (f x) := by
  intro f
  have hline (y : Fin 3 → ℝ) (i : Fin 3) :
      HasDerivAt (fun t : ℝ => flatProfile phase q 0 (Function.update y i (y i+t)))
        (q i) 0 := by simpa using profile_line phase q 0 y i
  have hj (j : Fin 3) : flatPartial j f =
      fun y => a * (-Real.sin (flatProfile phase q 0 y) * q j) := by
    funext y
    simpa [flatPartial, f] using ((hline y j).cos.const_mul a).deriv
  have h : flatHessian f x = (-(f x)) • rawTensor2 q := by
    ext i j
    change flatPartial i (flatPartial j f) x = _
    rw [hj, flatPartial, Matrix.smul_apply, smul_eq_mul]
    have hd := (((hline x i).sin.neg.mul_const (q j)).const_mul a).deriv
    simp only [add_zero, Function.update_eq_self] at hd
    rw [hd]
    simp only [rawTensor2, f]
    ring
  rw [h, project_scale]
  rfl

theorem flat_mode_symbol_ne_zero (q : Fin 3 → ℝ) (hq : q ≠ 0) :
    pstf2 (rawTensor2 q) ≠ 0 := by
  have hn : (∑ i, q i ^ 2) ≠ 0 := by
    intro h
    apply hq
    funext i
    exact sq_eq_zero_iff.mp ((Finset.sum_eq_zero_iff_of_nonneg
      (fun j _ => sq_nonneg (q j))).mp h i (Finset.mem_univ i))
  intro hz
  have h := pstf2_raw_norm q
  rw [hz] at h
  have h0 : tensorPair2 0 0 = 0 := by simp [tensorPair2]
  exact (mul_ne_zero (by norm_num : (2/3 : ℝ) ≠ 0) (pow_ne_zero 2 hn)) (h.symm.trans h0)

theorem flat_mode_hessian_injective (q : Fin 3 → ℝ) (hq : q ≠ 0) :
    Function.Injective (flatModeHessian q) := by
  intro a b h
  have hz : flatModeHessian q (a-b) = 0 := by rw [map_sub, h, sub_self]
  change (-(a-b)) • pstf2 (rawTensor2 q) = 0 at hz
  exact sub_eq_zero.mp (neg_eq_zero.mp ((smul_eq_zero.mp hz).resolve_right
    (flat_mode_symbol_ne_zero q hq)))

/-- Eq. (67) for a nonzero wavevector, from both irrotational input equations
and the two retained-order potential relations. -/
theorem curvature_potential_flat_mode (q : Fin 3 → ℝ) (hq : q ≠ 0) (ΦC ΦH : ℝ)
    (R σ σdot DA E πstress : RestMatrix) (Θ : ℝ) (A : Fin 3 → ℝ)
    (hGauss : irrotationalGauss R σ σdot DA πstress Θ A)
    (hShear : irrotationalShear σ σdot DA E πstress Θ A) (hσ : σ = 0)
    (h63 : R = -flatModeHessian q ΦC)
    (h64 : E + (1/2 : ℝ) • πstress = -flatModeHessian q ΦH) :
    ΦC = ΦH := by
  have h66 := gauss_shear_free R σ σdot DA E πstress Θ A hGauss hShear hσ
  exact curvature_potential_on_domain (flatModeHessian q) Set.univ
    (flat_mode_hessian_injective q hq).injOn ΦC ΦH (Set.mem_univ _) (Set.mem_univ _)
    R E πstress h63 h64 h66

end CMBLean
