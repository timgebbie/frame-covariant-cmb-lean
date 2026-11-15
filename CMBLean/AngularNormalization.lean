import CMBLean.AngularOrthogonality

noncomputable section
namespace CMBLean
open MeasureTheory Metric
open scoped RealInnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Metric pairing split over a single orthonormal basis index. -/
theorem tensor_pairing_curry_sum {d n : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T U : RestSpaceForm V (n+1)) :
    tensorPairing b T U = ∑ i, tensorPairing b (T.curryLeft (b i)) (U.curryLeft (b i)) := by
  classical
  let E : (Fin d × (Fin n → Fin d)) ≃ (Fin (n+1) → Fin d) :=
    { toFun := fun p => Fin.cons p.1 p.2
      invFun := fun a => (a 0, fun j => a j.succ)
      left_inv := by intro p; cases p; rfl
      right_inv := by intro a; funext i; exact Fin.cases rfl (fun _ => rfl) i }
  let F (a : Fin (n+1) → Fin d) := T (fun j => b (a j)) * U (fun j => b (a j))
  change (∑ a, F a) = _
  rw [← Equiv.sum_comp E F, Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro a _
  have h : (fun j => b ((Fin.cons i a : Fin (n+1) → Fin d) j)) = Fin.cons (b i) (fun j => b (a j)) := by
    funext j
    exact Fin.cases rfl (fun _ => rfl) j
  change T (fun j => b ((Fin.cons i a : Fin (n+1) → Fin d) j)) * U (fun j => b ((Fin.cons i a : Fin (n+1) → Fin d) j)) = _
  rw [h]
  rfl

/-- Table III C5.5 coefficient, using the odd-product expression for βₙ. -/
def skyDelta (n : ℕ) : ℝ :=
  4 * Real.pi * ((n.factorial : ℝ) / ∏ j ∈ Finset.range n, (2 * (j : ℝ) + 1)) /
    (2 * (n : ℝ) + 1)

theorem sky_delta_zero : skyDelta 0 = 4 * Real.pi := by simp [skyDelta]

theorem sky_delta_succ (n : ℕ) :
    skyDelta (n+1) = (((n : ℝ)+1)/(2*(n : ℝ)+3)) * skyDelta n := by
  simp only [skyDelta, Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ, Finset.prod_range_succ]
  have hp : (∏ j ∈ Finset.range n, (2 * (j : ℝ) + 1)) ≠ 0 := by positivity
  have h1 : 2*(n : ℝ)+1 ≠ 0 := by positivity
  have h3 : 2*(n : ℝ)+3 ≠ 0 := by positivity
  rw [show 2*((n : ℝ)+1)+1 = 2*(n : ℝ)+3 by ring]
  field_simp
  ring

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

/-- Equal-rank STF modes integrate to the metric pairing with the C5.5 coefficient. -/
theorem sphere_stf_pairing_eq (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ)
    (T U : RestSpaceForm V n) (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U) :
    (∫ e : sphere (0 : V) 1, diagonal T e.val * diagonal U e.val ∂sphereArea V) =
      skyDelta n * tensorPairing b T U := by
  induction n with
  | zero =>
    have h (S : RestSpaceForm V 0) (e : sphere (0 : V) 1) :
        diagonal S e.val = diagonal S (0 : V) := rank_zero_diagonal S 0 _
    simp_rw [h]
    rw [sphere_area_integral_const b, sky_delta_zero]
    congr 1
    unfold tensorPairing
    simp only [Fintype.sum_unique]
    exact congrArg₂ (· * ·) (rank_zero_diagonal T 0 _).symm (rank_zero_diagonal U 0 _).symm
  | succ n ih =>
    rw [sphere_diagonal_product_transfer b n n T U hU, sky_delta_succ, tensor_pairing_curry_sum]
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    have hL := pstf_curry_left_fixed b T hT (b i)
    have hD := pstf_curry_left_fixed b U hU (b i)
    rw [sphere_stf_orthogonality_lt b n (n+2) (by omega) _
      (accelerationRaised b (b i) U) hL (tensor_pstf_in_idempotent b _),
      ih _ _ hL hD, zero_add, mul_assoc]

omit [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V] in
/-- Contracting against a product of metric covectors evaluates all tensor slots. -/
theorem tensor_pairing_test_covectors {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (x : Fin n → V) (S : RestSpaceForm V n) :
    tensorPairing b (productTensor (fun i => innerSL ℝ (x i))) S = S x := by
  rw [tensor_coordinate_expansion b S x]
  unfold tensorPairing
  apply Finset.sum_congr rfl
  intro a _
  rw [mul_comm]
  congr 1
  simp [tensorCoordinates, productTensor, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    ContinuousMultilinearMap.mkPiAlgebra_apply, real_inner_comm (x _)]

/-- Table III C5.5 at equal ranks. The right side is the independently
constructed STF projector on the metric covectors of y, evaluated at x. -/
theorem sphere_angular_orthogonality_eq (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ)
    (x y : Fin n → V) :
    (∫ e : sphere (0 : V) 1, angularPSTF b n e.val x * angularPSTF b n e.val y ∂sphereArea V) =
      skyDelta n * tensorPSTFIn b (productTensor (fun i => innerSL ℝ (y i))) x := by
  let X := productTensor (fun i => innerSL ℝ (x i))
  let Y := productTensor (fun i => innerSL ℝ (y i))
  simp_rw [angular_component_as_mode]
  rw [sphere_stf_pairing_eq b n (tensorPSTFIn b X) (tensorPSTFIn b Y)
    (tensor_pstf_in_idempotent b _) (tensor_pstf_in_idempotent b _),
    tensor_pstf_contraction b b X _ (tensor_pstf_in_idempotent b Y)]
  exact congrArg (skyDelta n * ·) (tensor_pairing_test_covectors b x _)

/-- Full free-index angular orthogonality, Table III C5.5. The equality of
ranks transports the test arguments to the domain of the STF projector. -/
theorem sphere_angular_orthogonality (b : OrthonormalBasis (Fin 3) ℝ V) (n m : ℕ)
    (x : Fin n → V) (y : Fin m → V) :
    (∫ e : sphere (0 : V) 1, angularPSTF b n e.val x * angularPSTF b m e.val y ∂sphereArea V) =
      if h : n = m then
        skyDelta m * tensorPSTFIn b (productTensor (fun i => innerSL ℝ (y i))) (h ▸ x)
      else 0 := by
  by_cases h : n = m
  · subst m
    simpa only [dif_pos rfl] using sphere_angular_orthogonality_eq b n x y
  · simpa only [dif_neg h] using sphere_angular_orthogonality_ne b h x y

end CMBLean
