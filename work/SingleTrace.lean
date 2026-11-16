import CMBLean.ShearLongitudinal

noncomputable section
namespace CMBLean
open MvPolynomial
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- On polynomial representatives, symmetrized metric insertion is
multiplication by the squared radius. -/
theorem symmetrized_metric_insert_polynomial {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (Q : RestSpaceForm V n) :
    tensorPolynomial (tensorSymmetrize (tensorMetricInsert b Q)) b =
      radiusSquared * tensorPolynomial Q b := by
  apply MvPolynomial.funext
  intro y
  let x := b.toBasis.equivFunL.symm y
  have hx : (fun i => inner (𝕜 := ℝ) (b i) x) = y := by
    calc
      _ = (b.toBasis.repr x : Fin 3 → ℝ) := by
        funext i
        simp only [b.coe_toBasis_repr_apply, b.repr_apply_apply]
      _ = y := b.toBasis.equivFunL.apply_symm_apply y
  rw [← hx]
  have hr : ∑ i : Fin 3, inner (𝕜 := ℝ) (b i) x ^ 2 = inner (𝕜 := ℝ) x x := by
    simpa only [real_inner_comm x, pow_two] using b.sum_inner_mul_inner x x
  have hv : (fun _ : Fin (n+2) => x) = Fin.cons x (Fin.cons x (fun _ : Fin n => x)) := by
    funext i
    exact Fin.cases rfl (fun j => Fin.cases rfl (fun _ => rfl) j) i
  rw [eval_mul]
  change basisPolynomial b _ x = eval _ radiusSquared * basisPolynomial b _ x
  rw [tensor_polynomial_inner_eval, tensor_symmetrize_diagonal, tensor_polynomial_inner_eval]
  simp only [radiusSquared, eval_sum, eval_pow, eval_X, hr]
  unfold diagonal
  rw [hv, tensor_metric_insert_apply]

/-- The single trace of the symmetrized metric insertion on an STF rank-n
tensor. With m = n+2 the factor is 2(2m−1)/(m(m−1)), including n=0,1. -/
theorem trace_symmetrized_metric_insert_stf {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (Q : RestSpaceForm V n) (hQ : tensorPSTFIn b Q = Q) :
    tensorMetricTrace b (tensorSymmetrize (tensorMetricInsert b Q)) =
      ((2*(2*((n : ℝ)+2)-1))/(((n : ℝ)+2)*((n : ℝ)+1))) • Q := by
  let S := tensorSymmetrize (tensorMetricInsert b Q)
  have hs : SlotSymmetric S := tensor_symmetrize_symmetric _
  have hq : SlotSymmetric Q := by simpa only [hQ] using tensor_pstf_in_symmetric b Q
  have hh : coordinateLaplacian (tensorPolynomial Q b) = 0 := by
    cases n with
    | zero => exact coordinate_laplacian_degree_zero _ (tensor_polynomial_homogeneous Q b)
    | succ n =>
      cases n with
      | zero => exact coordinate_laplacian_degree_one _ (tensor_polynomial_homogeneous Q b)
      | succ r =>
        exact (tensor_formal_harmonic_iff_trace b Q hq).2
          (((tensor_pstf_in_fixed_iff b Q).1 hQ).2)
  have hl := tensor_polynomial_coordinate_laplacian b S hs
  change coordinateLaplacian (tensorPolynomial (tensorSymmetrize (tensorMetricInsert b Q)) b) = _ at hl
  rw [symmetrized_metric_insert_polynomial, laplacian_radius_product n _ (tensor_polynomial_homogeneous Q b),
    hh, mul_zero, zero_add] at hl
  apply symmetric_tensor_diagonal_injective _ _ (tensor_metric_trace_symmetric b S hs)
    (slot_symmetric_smul _ hq _)
  intro x
  have he := congrArg (fun p => basisPolynomial b p x) hl
  change eval _ (_ * _) = eval _ (_ * _) at he
  simp only [eval_mul, eval_C] at he
  change (4 * (n : ℝ) + 6) * basisPolynomial b (tensorPolynomial Q b) x =
    _ * basisPolynomial b (tensorPolynomial (tensorMetricTrace b S) b) x at he
  simp only [tensor_polynomial_inner_eval, Nat.cast_add, Nat.cast_ofNat, Nat.cast_one] at he
  rw [diagonal_tensor_smul]
  change diagonal (tensorMetricTrace b S) x = _
  field_simp
  linear_combination -he

/-- Equation (32) in the three-dimensional rest space. The single trace
of the symmetric input is required to be STF. -/
theorem single_trace_detrace {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (T : RestSpaceForm V (n+2)) (hT : SlotSymmetric T)
    (ht : tensorPSTFIn b (tensorMetricTrace b T) = tensorMetricTrace b T) :
    tensorPSTFIn b T = T -
      ((((n : ℝ)+2)*((n : ℝ)+1))/(2*(2*((n : ℝ)+2)-1))) •
        tensorSymmetrize (tensorMetricInsert b (tensorMetricTrace b T)) := by
  let t := tensorMetricTrace b T
  let M := tensorSymmetrize (tensorMetricInsert b t)
  let c := (((n : ℝ)+2)*((n : ℝ)+1))/(2*(2*((n : ℝ)+2)-1))
  have hM : SlotSymmetric M := tensor_symmetrize_symmetric _
  apply tensor_pstf_eq_of_metric_correction b T (T - c • M) t c
  · intro s x
    change T (fun i => x (s i)) - c * M (fun i => x (s i)) = T x - c * M x
    rw [hT s x,hM s x]
  · rw [sub_eq_add_neg, ← neg_smul, tensor_metric_trace_add, tensor_metric_trace_smul]
    change t + (-c) • tensorMetricTrace b (tensorSymmetrize (tensorMetricInsert b t)) = 0
    rw [trace_symmetrized_metric_insert_stf b t ht, smul_smul]
    have h : -c * ((2*(2*((n : ℝ)+2)-1))/(((n : ℝ)+2)*((n : ℝ)+1))) = -1 := by
      dsimp [c]
      have h1 : 2*(2*((n : ℝ)+2)-1) ≠ 0 := by linarith [Nat.cast_nonneg (α := ℝ) n]
      field_simp
      ring
    rw [h, neg_one_smul, add_neg_cancel]
  · abel

/-- For ranks two and three the single trace is automatically STF. -/
theorem single_trace_detrace_low_rank {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (hn : n ≤ 1) (T : RestSpaceForm V (n+2)) (hT : SlotSymmetric T) :
    tensorPSTFIn b T = T -
      ((((n : ℝ)+2)*((n : ℝ)+1))/(2*(2*((n : ℝ)+2)-1))) •
        tensorSymmetrize (tensorMetricInsert b (tensorMetricTrace b T)) :=
  single_trace_detrace b T hT (tensor_pstf_in_low_rank b hn _)

/-- At ranks four and above the hypothesis on the single trace in (32)
is precisely zero double trace for a symmetric input. -/
theorem single_trace_detrace_of_double_trace_zero {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (T : RestSpaceForm V ((n+2)+2)) (hT : SlotSymmetric T)
    (htt : tensorMetricTrace b (tensorMetricTrace b T) = 0) :
    tensorPSTFIn b T = T -
      ((((n : ℝ)+4)*((n : ℝ)+3))/(2*(2*((n : ℝ)+4)-1))) •
        tensorSymmetrize (tensorMetricInsert b (tensorMetricTrace b T)) := by
  have ht := (tensor_pstf_in_fixed_iff b (tensorMetricTrace b T)).2
    ⟨tensor_metric_trace_symmetric b T hT, htt⟩
  have h := single_trace_detrace b T hT ht
  push_cast at h
  simpa only [show (n : ℝ)+2+2 = (n : ℝ)+4 by ring,
    show (n : ℝ)+2+1 = (n : ℝ)+3 by ring] using h

end CMBLean
