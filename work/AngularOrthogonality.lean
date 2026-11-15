import CMBLean.SphereArea

noncomputable section
namespace CMBLean
open MeasureTheory Metric

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Scaling the direction scales every component of its rank-n PSTF power by aⁿ. -/
theorem angular_pstf_direction_smul {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (n : ℕ) (a : ℝ) (e : V) :
    angularPSTF b n (a • e) = a ^ n • angularPSTF b n e := by
  unfold angularPSTF
  rw [← tensor_pstf_in_smul]
  apply congrArg (tensorPSTFIn b)
  ext x
  simp [productTensor, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    ContinuousMultilinearMap.mkPiAlgebra_apply, real_inner_smul_left, Finset.prod_mul_distrib]

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

/-- Table III C5.5 for opposite-parity ranks, evaluated on arbitrary free slots. -/
theorem sphere_angular_orthogonality_opposite_parity (b : OrthonormalBasis (Fin 3) ℝ V)
    {n m : ℕ} (h : Odd (n+m)) (x : Fin n → V) (y : Fin m → V) :
    (∫ e : sphere (0 : V) 1, angularPSTF b n e.val x * angularPSTF b m e.val y
      ∂sphereArea V) = 0 := by
  let f := fun e : sphere (0 : V) 1 => angularPSTF b n e.val x * angularPSTF b m e.val y
  let L : V ≃ₗᵢ[ℝ] V := LinearIsometryEquiv.neg ℝ
  have hf (e : sphere (0 : V) 1) : f (sphereOrthogonal L e) = -f e := by
    change angularPSTF b n (-e.val) x * angularPSTF b m (-e.val) y = -(_ * _)
    rw [← neg_one_smul ℝ e.val, angular_pstf_direction_smul, angular_pstf_direction_smul]
    simp only [ContinuousMultilinearMap.smul_apply, smul_eq_mul]
    calc
      _ = ((-1 : ℝ) ^ n * (-1) ^ m) * (angularPSTF b n e.val x * angularPSTF b m e.val y) := by ring
      _ = _ := by rw [← pow_add, h.neg_one_pow, neg_one_mul]
  have hi := sphere_area_integral_orthogonal L f
  simp only [hf, integral_neg] at hi
  change (∫ e, f e ∂sphereArea V) = 0
  linarith

end CMBLean

#print axioms CMBLean.angular_pstf_direction_smul
#print axioms CMBLean.sphere_angular_orthogonality_opposite_parity
