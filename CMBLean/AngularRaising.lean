import CMBLean.AngularNormalization

noncomputable section
namespace CMBLean

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Equation (24) at scalar input rank: the product with the direction
is exactly the dipole, evaluated at an arbitrary distinguished vector. -/
theorem angular_raising_zero {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) (e v : V) :
    inner (𝕜 := ℝ) e v • angularPSTF b 0 e = (angularPSTF b 1 e).curryLeft v := by
  ext x
  simp only [angularPSTF, tensor_pstf_in_low_rank b (by decide : 1 ≤ 1),
    tensor_pstf_in_low_rank b (by decide : 0 ≤ 1), ContinuousMultilinearMap.curryLeft_apply]
  simp [productTensor, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    ContinuousMultilinearMap.mkPiAlgebra_apply, Fin.prod_univ_succ]

/-- Insert the spatial metric and apply STF only to the trailing slots.
The first slot is the distinguished free index in (24). -/
def angularMetricTerm {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (Q : RestSpaceForm V n) : RestSpaceForm V (n+2) := by
  letI : FiniteDimensional ℝ (RestSpaceForm V (n+1)) :=
    FiniteDimensional.of_injective (tensorCoordinateEquiv b).toLinearMap
      (tensorCoordinateEquiv b).injective
  exact ((LinearMap.toContinuousLinearMap (tensorPSTFIn (n := n+1) b)).comp
    (tensorMetricInsert b Q).curryLeft).uncurryLeft

/-- Testing the distinguished slot leaves exactly the projected metric
insertion on the other slots. -/
theorem angular_metric_term_slot {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (Q : RestSpaceForm V n) (v : V) :
    (angularMetricTerm b Q).curryLeft v = tensorPSTFIn b ((tensorMetricInsert b Q).curryLeft v) := by
  ext x
  rfl

private theorem projected_test_evaluation {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (x : Fin n → V) (S : RestSpaceForm V n) (hS : tensorPSTFIn b S = S) :
    tensorPairing b (tensorPSTFIn b (productTensor (fun i => innerSL ℝ (x i)))) S = S x := by
  rw [tensor_pstf_contraction b b _ S hS, tensor_pairing_test_covectors]

/-- Equation (24) after testing only its distinguished slot with an
arbitrary spatial vector. All the other slots remain free. -/
theorem angular_raising_slot (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (e v : V)
    (he : inner (𝕜 := ℝ) e e = 1) :
    inner (𝕜 := ℝ) e v • angularPSTF b (n+1) e =
      (angularPSTF b (n+2) e).curryLeft v + (((n : ℝ)+1)/(2*(n : ℝ)+3)) •
        (angularMetricTerm b (angularPSTF b n e)).curryLeft v := by
  ext x
  let T := tensorPSTFIn b (productTensor (fun i => innerSL ℝ (x i)))
  have ht : tensorPSTFIn b T = T := tensor_pstf_in_idempotent b _
  have h := acceleration_pstf_reduction b n T ht v e he
  have swap : tensorPairing b (angularPSTF b (n+1) e) T = tensorPairing b T (angularPSTF b (n+1) e) := by
    simp only [tensor_pairing_eq_inner]
    exact real_inner_comm _ _
  rw [real_inner_comm e v, swap, acceleration_raised_pairing b v T (angularPSTF b (n+2) e) (tensor_pstf_in_idempotent b _),
    ← projected_metric_slot_pairing b (angularPSTF b n e) T ht v] at h
  dsimp only [T] at h
  rw [projected_test_evaluation b x (angularPSTF b (n+1) e) (tensor_pstf_in_idempotent b _),
    projected_test_evaluation b x ((angularPSTF b (n+2) e).curryLeft v) (pstf_curry_left_fixed b (angularPSTF b (n+2) e) (tensor_pstf_in_idempotent b _) v),
    projected_test_evaluation b x (tensorPSTFIn b ((tensorMetricInsert b (angularPSTF b n e)).curryLeft v)) (tensor_pstf_in_idempotent b _)] at h
  rw [angular_metric_term_slot]
  exact h

/-- Full free-index equation (24): the direction product splits into the
next angular tensor and the metric correction with STF only on the tail. -/
theorem angular_raising (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (e : V)
    (he : inner (𝕜 := ℝ) e e = 1) :
    ((innerSL ℝ e).smulRight (angularPSTF b (n+1) e)).uncurryLeft =
      angularPSTF b (n+2) e + (((n : ℝ)+1)/(2*(n : ℝ)+3)) •
        angularMetricTerm b (angularPSTF b n e) := by
  ext x
  have h := congrArg (fun T : RestSpaceForm V (n+1) => T (Fin.tail x))
    (angular_raising_slot b n e (x 0) he)
  simpa only [ContinuousLinearMap.uncurryLeft_apply, ContinuousLinearMap.smulRight_apply,
    ContinuousMultilinearMap.add_apply, ContinuousMultilinearMap.smul_apply, smul_eq_mul,
    ContinuousMultilinearMap.curryLeft_apply, Fin.cons_self_tail] using h

/-- Full free-index equality at the scalar boundary, with no lower-rank term. -/
theorem angular_raising_scalar {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) (e : V) :
    ((innerSL ℝ e).smulRight (angularPSTF b 0 e)).uncurryLeft = angularPSTF b 1 e := by
  ext x
  have h := congrArg (fun T : RestSpaceForm V 0 => T (Fin.tail x)) (angular_raising_zero b e (x 0))
  simpa only [ContinuousLinearMap.uncurryLeft_apply, ContinuousLinearMap.smulRight_apply,
    ContinuousMultilinearMap.smul_apply, smul_eq_mul, ContinuousMultilinearMap.curryLeft_apply,
    Fin.cons_self_tail] using h

end CMBLean
