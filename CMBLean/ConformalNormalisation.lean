import CMBLean.ConformalConnection
import CMBLean.AngularOrthogonality
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

noncomputable section
namespace CMBLean

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- All components are compared in a common reference triad. In particular,
upper tensors are represented on test covectors using the reference metric. -/
def sectionMetric (φ : ℝ) (x y : V) := Real.exp (2*φ) * inner (𝕜 := ℝ) x y

private theorem cancel_metric_scale (φ : ℝ) :
    Real.exp (2*φ) * (Real.exp (-φ) * Real.exp (-φ)) = 1 := by
  rw [← Real.exp_add, ← Real.exp_add, show 2*φ + (-φ + -φ) = 0 by ring, Real.exp_zero]

theorem conformal_unit_direction (φ : ℝ) (e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    sectionMetric φ (Real.exp (-φ) • e) (Real.exp (-φ) • e) = 1 := by
  rw [sectionMetric, real_inner_smul_left, real_inner_smul_right, he, mul_one]
  exact cancel_metric_scale φ

/-- The upper trace uses h, hence a factor exp(2φ) multiplying the reference
trace. Ranks zero and one have no trace slots (tensor_pstf_in_low_rank). -/
theorem conformal_upper_pstf {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (φ : ℝ) (T : RestSpaceForm V (n+2)) :
    (SlotSymmetric T ∧ Real.exp (2*φ) • tensorMetricTrace b T = 0) ↔
      tensorPSTFIn b T = T := by
  rw [tensor_pstf_in_fixed_iff]
  simp [smul_eq_zero, Real.exp_ne_zero]

/-- Upper angular basis in (70), expressed in the reference components. -/
theorem conformal_angular_basis (b : OrthonormalBasis (Fin 3) ℝ V)
    (n : ℕ) (φ : ℝ) (e : V) :
    angularPSTF b n (Real.exp (-φ) • e) =
      Real.exp (-((n:ℝ)*φ)) • angularPSTF b n e := by
  rw [angular_pstf_direction_smul, ← Real.exp_nat_mul, mul_neg]

/-- Evaluate a scaled lower coefficient on the corresponding direction. -/
theorem conformal_mode_value {n : ℕ} (P : RestSpaceForm V n) (φ : ℝ) (e : V) :
    diagonal (Real.exp ((n:ℝ)*φ) • P) (Real.exp (-φ) • e) = diagonal P e := by
  rw [diagonal_tensor_smul, diagonal_smul, ← Real.exp_nat_mul, mul_neg,
    ← mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, one_mul]

/-- Equality of this mode on corresponding unit skies determines the whole
lower tensor. Homogeneity extends the test to all vectors, including zero. -/
theorem conformal_lower_coefficient {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (L P : RestSpaceForm V n) (φ : ℝ) (hL : SlotSymmetric L) (hP : SlotSymmetric P)
    (hsky : ∀ e : V, ‖e‖ = 1 → diagonal L (Real.exp (-φ) • e) = diagonal P e) :
    L = Real.exp ((n:ℝ)*φ) • P := by
  apply symmetric_tensor_diagonal_injective L _ hL (slot_symmetric_smul P hP _)
  intro x
  obtain ⟨r,e,he,hx⟩ : ∃ (r : ℝ) (e : V), ‖e‖ = 1 ∧ x = r • e := by
    by_cases h : x = 0
    · exact ⟨0, b 0, b.orthonormal.norm_eq_one _, by simp [h]⟩
    · have hn := norm_ne_zero_iff.mpr h
      refine ⟨‖x‖, ‖x‖⁻¹ • x, ?_, ?_⟩
      · rw [norm_smul, Real.norm_eq_abs, abs_inv, abs_norm, inv_mul_cancel₀ hn]
      · rw [smul_smul, mul_inv_cancel₀ hn, one_smul]
  have h := (hsky e he).trans (conformal_mode_value P φ e).symm
  rw [diagonal_smul, diagonal_smul] at h
  rw [hx, diagonal_smul, diagonal_smul]
  exact congrArg (fun a : ℝ => r^n * a)
    (mul_left_cancel₀ (pow_ne_zero n (Real.exp_ne_zero _)) h)

/-- Applying the inverse metric in every slot raises the lower coefficient.
The two inverse powers per slot reverse the sign of its exponent. -/
theorem conformal_raise_coefficient {n : ℕ} (P : RestSpaceForm V n) (φ : ℝ) :
    Real.exp (-(2*φ)) ^ n • (Real.exp ((n:ℝ)*φ) • P) =
      Real.exp (-((n:ℝ)*φ)) • P := by
  rw [smul_smul, ← Real.exp_nat_mul, ← Real.exp_add,
    show (n:ℝ) * -(2*φ) + (n:ℝ)*φ = -((n:ℝ)*φ) by ring]

private theorem weighted_derivative {n : ℕ} (w : ℝ) {φ : ℝ → ℝ}
    {P : ℝ → RestSpaceForm V n} {t q : ℝ} {D : RestSpaceForm V n}
    (hφ : HasDerivAt φ q t) (hP : HasDerivAt P D t) :
    HasDerivAt (fun s => Real.exp (w * φ s) • P s)
      (Real.exp (w * φ t) • (D + (w*q) • P t)) t := by
  simpa only [smul_add, smul_smul, mul_assoc, add_comm] using
    ((hφ.const_mul w).exp.smul hP)

/-- Differentiate (70) along the ray, before raising any indices. -/
theorem conformal_lower_derivative {n : ℕ} {φ : ℝ → ℝ} {P : ℝ → RestSpaceForm V n}
    {t q : ℝ} {D : RestSpaceForm V n} (hφ : HasDerivAt φ q t) (hP : HasDerivAt P D t) :
    HasDerivAt (fun s => Real.exp ((n:ℝ) * φ s) • P s)
      (Real.exp ((n:ℝ) * φ t) • (D + ((n:ℝ)*q) • P t)) t :=
  weighted_derivative _ hφ hP

/-- The component derivative of the raised tensor, paired with the lower
angular basis whose scale is exp(nφ). Both temporal and spatial rates enter q. -/
theorem conformal_raised_rate {n : ℕ} {φ : ℝ → ℝ} {P : ℝ → RestSpaceForm V n}
    {t q : ℝ} {D : RestSpaceForm V n} (hφ : HasDerivAt φ q t) (hP : HasDerivAt P D t) :
    Real.exp ((n:ℝ) * φ t) • deriv (fun s =>
      Real.exp (-(2*φ s)) ^ n • (Real.exp ((n:ℝ)*φ s) • P s)) t =
      D - ((n:ℝ)*q) • P t := by
  simp only [conformal_raise_coefficient]
  have hd := (weighted_derivative (-(n:ℝ)) hφ hP).deriv
  simp only [neg_mul, neg_smul, ← sub_eq_add_neg] at hd
  rw [hd, smul_smul, ← Real.exp_add, add_neg_cancel, Real.exp_zero, one_smul]

/-- For the temporal conformal part use a nonrotating comparison. Symmetry
of the infinitesimal frame change and metric compatibility fix its rate. -/
theorem conformal_time_action (A : V →L[ℝ] V) (τ : ℝ)
    (hs : ∀ x y, inner (𝕜 := ℝ) x (A y) = inner (𝕜 := ℝ) y (A x))
    (hm : ∀ x y, inner (𝕜 := ℝ) x (A y) + inner (𝕜 := ℝ) y (A x) =
      2 * τ * inner (𝕜 := ℝ) x y) (y : V) : A y = τ • y := by
  apply ext_inner_left ℝ
  intro x
  rw [real_inner_smul_right]
  linarith only [hs x y, hm x y]

theorem conformal_time_slots {n : ℕ} (T : RestSpaceForm V n) (A : V →L[ℝ] V) (τ : ℝ)
    (hA : ∀ y, A y = τ • y) : upperSlotSum T A = ((n:ℝ)*τ) • T := by
  ext x
  rw [upper_slot_sum_apply, ContinuousMultilinearMap.smul_apply, smul_eq_mul]
  have hslot (i : Fin n) : T (Function.update x i (A (x i))) = τ * T x := by
    rw [hA]
    have h := map_smul (T.toContinuousLinearMap x i) τ (x i)
    change T (Function.update x i (τ • x i)) = τ • T (Function.update x i (x i)) at h
    simpa only [Function.update_eq_self, smul_eq_mul] using h
  simp only [hslot, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_assoc]

/-- The complete conformal correction to the ray derivative in a common
triad. D is the reference component rate along u+e. The common connection
parts may be added to both sides. The last summand is the T11 difference. -/
theorem conformal_transport_cancellation {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (φ : ℝ → ℝ) (P : ℝ → RestSpaceForm V n) (D dT : RestSpaceForm V n)
    (t τ : ℝ) (A B B₀ : V →L[ℝ] V) (C : V → V → V) (g e : V)
    (hφ : HasDerivAt φ (τ + inner (𝕜 := ℝ) e g) t) (hP : HasDerivAt P D t)
    (ha : ∀ x y, inner (𝕜 := ℝ) x (A y) = inner (𝕜 := ℝ) y (A x))
    (ht : ∀ x y, inner (𝕜 := ℝ) x (A y) + inner (𝕜 := ℝ) y (A x) =
      2 * τ * inner (𝕜 := ℝ) x y)
    (hs : ∀ x y, C x y = C y x)
    (hm : ∀ x y z, inner (𝕜 := ℝ) z (C x y) + inner (𝕜 := ℝ) y (C x z) =
      2 * inner (𝕜 := ℝ) g x * inner (𝕜 := ℝ) y z)
    (hC : ∀ y z, inner (𝕜 := ℝ) z ((B-B₀) y) = inner (𝕜 := ℝ) y (C e z))
    (hT : tensorPSTFIn b (P t) = P t) (he : inner (𝕜 := ℝ) e e = 1) :
    diagonal (Real.exp ((n:ℝ)*φ t) • deriv (fun s =>
      Real.exp (-(2*φ s)) ^ n • (Real.exp ((n:ℝ)*φ s) • P s)) t) e +
    diagonal (upperSlotSum (P t) A) e +
    tensorPairing b (upperDerivative (P t) dT B - upperDerivative (P t) dT B₀)
      (angularPSTF b n e) =
    diagonal D e + fderiv ℝ (diagonal (P t)) e (screen e g) := by
  rw [conformal_raised_rate hφ hP,
    conformal_time_slots _ A τ (conformal_time_action A τ ha ht),
    (conformal_streaming_split b (P t) dT B B₀ C g e hs hm hC hT he).2]
  simp only [diagonal, ContinuousMultilinearMap.sub_apply, ContinuousMultilinearMap.smul_apply,
    smul_eq_mul, nsmul_eq_mul]
  ring

/-- The physical gradient of the same covector has inverse metric weight. -/
theorem conformal_gradient_pairing (φ : ℝ) (g y : V) :
    sectionMetric φ (Real.exp (-(2*φ)) • g) y = inner (𝕜 := ℝ) g y := by
  rw [sectionMetric, real_inner_smul_left, ← mul_assoc, ← Real.exp_add,
    add_neg_cancel, Real.exp_zero, one_mul]

/-- Project the raised gradient using the physical metric and unit direction. -/
def sectionScreen (φ : ℝ) (e g : V) : V :=
  let u := Real.exp (-φ) • e
  let v := Real.exp (-(2*φ)) • g
  v - sectionMetric φ u v • u

theorem conformal_screen_projection (φ : ℝ) (e g : V) :
    sectionScreen φ e g = Real.exp (-(2*φ)) • screen e g := by
  have hg : sectionMetric φ (Real.exp (-φ) • e) (Real.exp (-(2*φ)) • g) =
      Real.exp (-φ) * inner (𝕜 := ℝ) e g := by
    rw [sectionMetric, real_inner_smul_right, ← mul_assoc, ← Real.exp_add, add_neg_cancel,
      Real.exp_zero, one_mul, real_inner_smul_left]
  dsimp only [sectionScreen]
  rw [hg, screen, smul_sub, smul_smul, smul_smul,
    show Real.exp (-φ) * inner (𝕜 := ℝ) e g * Real.exp (-φ) =
      Real.exp (-(2*φ)) * inner (𝕜 := ℝ) e g by
        rw [mul_right_comm, ← Real.exp_add, show -φ + -φ = -(2*φ) by ring]]

/-- Differentiate the equality of modes at corresponding directions,
then apply the exact metric weight of the screen gradient. -/
theorem conformal_screen_weight {n : ℕ} (P : RestSpaceForm V n) (φ : ℝ) (e g : V) :
    fderiv ℝ (diagonal (Real.exp ((n:ℝ)*φ) • P)) (Real.exp (-φ) • e)
      (sectionScreen φ e g) =
      Real.exp (-φ) * fderiv ℝ (diagonal P) e (screen e g) := by
  let L : V →L[ℝ] V := Real.exp (-φ) • ContinuousLinearMap.id ℝ V
  let Q := Real.exp ((n:ℝ)*φ) • P
  have heq : diagonal Q ∘ L = diagonal P := funext (conformal_mode_value P φ)
  have hd := ((diagonal_hasFDerivAt Q (L e)).comp e L.hasFDerivAt).fderiv
  rw [heq] at hd
  have hv : fderiv ℝ (diagonal P) e (screen e g) =
      diagonalDeriv Q (L e) (L (screen e g)) :=
    DFunLike.congr_fun hd (screen e g)
  rw [hv, diagonal_fderiv, conformal_screen_projection,
    show Real.exp (-(2*φ)) = Real.exp (-φ) * Real.exp (-φ) by
      rw [← Real.exp_add, show -φ + -φ = -(2*φ) by ring],
    mul_smul]
  exact map_smul (diagonalDeriv Q (L e)) (Real.exp (-φ)) (L (screen e g))

/-- With both potential and gradient first order, the scale factor makes
no contribution to the first variation of the transverse operator. -/
theorem conformal_screen_first_order {n : ℕ} (P : RestSpaceForm V n) (φ : ℝ) (e g : V) :
    HasDerivAt (fun ε : ℝ =>
      fderiv ℝ (diagonal (Real.exp ((n:ℝ)*(ε*φ)) • P)) (Real.exp (-(ε*φ)) • e)
        (sectionScreen (ε*φ) e (ε • g)))
      (fderiv ℝ (diagonal P) e (screen e g)) 0 := by
  have hscale (ε : ℝ) : screen e (ε • g) = ε • screen e g := by
    rw [screen, screen, real_inner_smul_right, smul_sub, smul_smul]
  simp only [conformal_screen_weight, hscale, map_smul, smul_eq_mul]
  simpa using (((hasDerivAt_id (0:ℝ)).mul_const φ).neg.exp.mul
    ((hasDerivAt_id (0:ℝ)).mul_const (fderiv ℝ (diagonal P) e (screen e g))))

end CMBLean
