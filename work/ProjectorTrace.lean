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

end CMBLean
