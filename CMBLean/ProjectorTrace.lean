import CMBLean.AngularNormalization
import Mathlib.LinearAlgebra.Trace

noncomputable section
namespace CMBLean
open MeasureTheory Metric

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The area coefficient in C5.5 is positive at every rank, including zero. -/
theorem sky_delta_pos (n : ℕ) : 0 < skyDelta n := by
  induction n with
  | zero => rw [sky_delta_zero]; positivity
  | succ n ih => rw [sky_delta_succ]; positivity

/-- The trace of the independent STF endomorphism is the full metric
contraction of its kernel, with the same orthonormal basis in both groups of slots. -/
theorem tensor_pstf_trace_components {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) (n : ℕ) :
    LinearMap.trace ℝ (RestSpaceForm V n) (tensorPSTFIn b) =
      ∑ a : Fin n → Fin d,
        tensorPSTFIn b (productTensor (fun i => innerSL ℝ (b (a i)))) (fun i => b (a i)) := by
  classical
  let E : RestSpaceForm V n ≃ₗ[ℝ] ((Fin n → Fin d) → ℝ) :=
    (tensorCoordinateEquiv b).trans (WithLp.linearEquiv 2 ℝ _)
  let B := Basis.ofEquivFun E
  have hB (a : Fin n → Fin d) : B a = productTensor (fun i => innerSL ℝ (b (a i))) := by
    change (Basis.ofEquivFun E) a = _
    rw [Basis.coe_ofEquivFun]
    change (∑ j : Fin n → Fin d, ((Pi.single a (1 : ℝ) : (Fin n → Fin d) → ℝ) j) •
      productTensor (fun i => innerSL ℝ (b (j i)))) = _
    simp [Pi.single_apply, ite_smul]
  rw [LinearMap.trace_eq_matrix_trace ℝ B]
  unfold Matrix.trace
  apply Finset.sum_congr rfl
  intro a _
  change (LinearMap.toMatrix B B (tensorPSTFIn b)) a a = _
  rw [LinearMap.toMatrix_apply, hB]
  exact Basis.ofEquivFun_repr_apply E _ a

/-- Summing the equal-rank angular orthogonality integral over its diagonal
components identifies the integrated angular norm with the normalized projector trace. -/
theorem sphere_integral_angular_norm_trace [MeasurableSpace V] [BorelSpace V]
    [FiniteDimensional ℝ V] (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) :
    (∫ e : sphere (0 : V) 1, angularNormSq b n e.val ∂sphereArea V) =
      skyDelta n * LinearMap.trace ℝ (RestSpaceForm V n) (tensorPSTFIn b) := by
  classical
  let X (a : Fin n → Fin 3) (i : Fin n) := b (a i)
  let F (a : Fin n → Fin 3) (e : sphere (0 : V) 1) := angularPSTF b n e.val (X a)
  have hF (a) : Continuous (F a) := by
    let T := tensorPSTFIn b (productTensor (fun i => innerSL ℝ (X a i)))
    have h : Continuous (diagonal T) :=
      continuous_iff_continuousAt.mpr fun x => (diagonal_hasFDerivAt T x).continuousAt
    have he : F a = fun e => diagonal T e.val := funext fun e => angular_component_as_mode b (X a) e.val
    rw [he]
    exact h.comp continuous_subtype_val
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  have hI (a) : Integrable (fun e => F a e * F a e) (sphereArea V) :=
    ((hF a).mul (hF a)).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  change (∫ e, ∑ a, F a e * F a e ∂sphereArea V) = _
  rw [integral_finset_sum _ (fun a _ => hI a), tensor_pstf_trace_components, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro a _
  exact sphere_angular_orthogonality_eq b n (X a) (X a)

/-- Table III C5.7 in the three-dimensional rest space. The rank-zero
case is included; the statement of the trace equality is purely algebraic. -/
theorem tensor_pstf_trace (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) :
    LinearMap.trace ℝ (RestSpaceForm V n) (tensorPSTFIn b) = 2*(n : ℝ)+1 := by
  letI : FiniteDimensional ℝ V := FiniteDimensional.of_fintype_basis b.toBasis
  letI : MeasurableSpace V := borel V
  letI : BorelSpace V := ⟨rfl⟩
  apply mul_left_cancel₀ (ne_of_gt (sky_delta_pos n))
  rw [← sphere_integral_angular_norm_trace, sphere_integral_angular_norm]
  unfold skyDelta
  exact (div_mul_cancel₀ _ (by positivity)).symm

/-- Table III C5.7 written with both groups of component indices contracted. -/
theorem tensor_pstf_full_contraction (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) :
    (∑ a : Fin n → Fin 3,
      tensorPSTFIn b (productTensor (fun i => innerSL ℝ (b (a i)))) (fun i => b (a i))) =
      2*(n : ℝ)+1 := by
  rw [← tensor_pstf_trace_components, tensor_pstf_trace]

/-- The real space of rank-n projected STF coefficients has dimension 2n+1. -/
theorem tensor_pstf_range_finrank (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) :
    Module.finrank ℝ (LinearMap.range (tensorPSTFIn (n := n) b)) = 2*n+1 := by
  let P := tensorPSTFIn (n := n) b
  letI : FiniteDimensional ℝ (RestSpaceForm V n) :=
    FiniteDimensional.of_injective (tensorCoordinateEquiv b).toLinearMap
      (tensorCoordinateEquiv b).injective
  have hP : LinearMap.IsProj (LinearMap.range P) P := by
    constructor
    · intro T
      exact ⟨T,rfl⟩
    · rintro _ ⟨T,rfl⟩
      exact tensor_pstf_in_idempotent b T
  have h := hP.trace.symm.trans (tensor_pstf_trace b n)
  exact_mod_cast h

end CMBLean
