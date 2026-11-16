import CMBLean.FiniteAngularSky

noncomputable section
namespace CMBLean
open MvPolynomial
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Squared contraction of the independently projected plain angular tensor. -/
def angularNormSq {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) (n : ℕ) (e : V) : ℝ :=
  tensorPairing b (angularPSTF b n e) (angularPSTF b n e)

theorem angular_norm_sq_diagonal {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (n : ℕ) (e : V) : angularNormSq b n e = diagonal (angularPSTF b n e) e :=
  angular_pstf_pairing b _ (tensor_pstf_in_idempotent b _) e

theorem angular_norm_sq_zero {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) (e : V) :
    angularNormSq b 0 e = 1 := by
  rw [angular_norm_sq_diagonal, angularPSTF, tensor_pstf_in_low_rank b (by decide),
    product_tensor_diagonal]
  simp

theorem angular_norm_sq_one {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) (e : V) :
    angularNormSq b 1 e = inner (𝕜 := ℝ) e e := by
  rw [angular_norm_sq_diagonal, angularPSTF, tensor_pstf_in_low_rank b (by decide),
    product_tensor_diagonal]
  simp

private def insertVector {n : ℕ} (e : V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ :=
  ((innerSL ℝ e).smulRight T).uncurryLeft

private theorem insert_pairing {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) (e : V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (S : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ) :
    tensorPairing b (insertVector e T) S = tensorPairing b T (S.curryLeft e) := by
  classical
  let E : (Fin d × (Fin n → Fin d)) ≃ (Fin (n+1) → Fin d) :=
    { toFun := fun p => Fin.cons p.1 p.2
      invFun := fun a => (a 0, fun j => a j.succ)
      left_inv := by intro p; cases p; rfl
      right_inv := by intro a; funext i; exact Fin.cases rfl (fun j => rfl) i }
  let F := fun a : Fin (n+1) → Fin d =>
    insertVector e T (fun i => b (a i)) * S (fun i => b (a i))
  change (∑ a, F a) = _
  rw [← Equiv.sum_comp E F, Fintype.sum_prod_type, Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a _
  have hex : S.curryLeft e = ∑ i, inner (𝕜 := ℝ) (b i) e • S.curryLeft (b i) := by
    conv_lhs => rw [← b.sum_repr' e]
    simp only [map_sum, map_smul]
  change _ = T (fun i => b (a i)) * S.curryLeft e (fun i => b (a i))
  rw [hex, ContinuousMultilinearMap.sum_apply, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  change (inner (𝕜 := ℝ) e (b i) * T (fun j => b (a j))) *
    S (fun j => b ((Fin.cons i a : Fin (n+1) → Fin d) j)) =
    T (fun j => b (a j)) * (inner (𝕜 := ℝ) (b i) e *
      S (Fin.cons (b i) (fun j => b (a j))))
  have ht : (fun j => b ((Fin.cons i a : Fin (n+1) → Fin d) j)) = Fin.cons (b i) (fun j => b (a j)) := by
    funext j
    exact Fin.cases rfl (fun k => rfl) j
  rw [ht, real_inner_comm e (b i)]
  ring

private theorem angular_harmonic (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (e : V) :
    coordinateLaplacian (tensorPolynomial (angularPSTF b (n+1) e) b) = 0 := by
  cases n with
  | zero => exact coordinate_laplacian_degree_one _ (tensor_polynomial_homogeneous _ b)
  | succ m =>
    exact (tensor_formal_harmonic_iff_trace b _ (tensor_pstf_in_symmetric b _)).2
      (tensor_pstf_in_trace_zero b _)

private theorem pairing_comm {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorPairing b T S = tensorPairing b S T := by
  simp only [tensor_pairing_eq_inner]
  exact real_inner_comm _ _

private theorem sym_linear_representative {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (v : V)
    (A : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ) (hA : SlotSymmetric A)
    (hAp : tensorPolynomial A b =
      linearPolynomial (fun i => inner (𝕜 := ℝ) (b i) v) * tensorPolynomial T b) :
    A = tensorSymmetrize (insertVector v T) := by
  apply tensor_symmetrize_unique _ A hA
  intro x
  have hax := tensor_polynomial_inner_eval b A x
  rw [hAp] at hax
  have hl : (∑ i : Fin 3, inner (𝕜 := ℝ) (b i) v * inner (𝕜 := ℝ) (b i) x) =
      inner (𝕜 := ℝ) v x := by
    simpa only [real_inner_comm v] using b.sum_inner_mul_inner v x
  have htx := tensor_polynomial_inner_eval b T x
  simp only [basisPolynomial, eval_mul, linearPolynomial, eval_sum, eval_C, eval_X] at hax
  unfold basisPolynomial at htx
  rw [hl, htx] at hax
  exact hax.symm

/-- The ratio follows from tensor raising in three spatial dimensions. -/
theorem angular_norm_sq_succ (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (e : V)
    (he : inner (𝕜 := ℝ) e e = 1) :
    angularNormSq b (n+1) e = ((n : ℝ) + 1) / (2 * (n : ℝ) + 1) * angularNormSq b n e := by
  cases n with
  | zero => simp [angular_norm_sq_zero, angular_norm_sq_one, he]
  | succ m =>
    let T := angularPSTF b (m+1) e
    let S := angularPSTF b (m+2) e
    have hh := angular_harmonic b m e
    obtain ⟨A, hA, hAp, _⟩ := harmonic_raise_projector_exists b m
      (fun i => inner (𝕜 := ℝ) (b i) e) (tensorPolynomial T b)
      (tensor_polynomial_homogeneous T b) hh
    have hsym := sym_linear_representative b T e A hA hAp
    have hS : tensorPSTFIn b S = S := tensor_pstf_in_idempotent b _
    have hd : diagonal (tensorPSTFIn b A) e = diagonal S e := by
      calc
        _ = tensorPairing b S (tensorPSTFIn b A) :=
          (angular_pstf_pairing b _ (tensor_pstf_in_idempotent b A) e).symm
        _ = tensorPairing b (tensorPSTFIn b A) S := pairing_comm b _ _
        _ = tensorPairing b A S := tensor_pstf_contraction b b A S hS
        _ = tensorPairing b T (S.curryLeft e) := by
          rw [hsym, tensor_symmetrize_pairing b _ S (tensor_pstf_in_symmetric b _), insert_pairing]
        _ = diagonal (S.curryLeft e) e :=
          angular_pstf_pairing b _ (pstf_curry_left_fixed b S hS e) e
        _ = diagonal S e := by
          change S (Fin.cons e (fun _ => e)) = S (fun _ => e)
          congr 1
          funext j
          exact Fin.cases rfl (fun k => rfl) j
    have hr := tensor_raise_projector_rank_factor b T (tensor_pstf_in_symmetric b _) hh e e A hA hAp
    have hu : Function.update (fun _ : Fin (m+1) => e) 0 e = fun _ => e := by
      funext j
      by_cases hj : j = 0 <;> simp [Function.update, hj]
    rw [hd, he, hu] at hr
    change diagonal S e = _ * diagonal T e - _ * _ * diagonal T e at hr
    rw [angular_norm_sq_diagonal, angular_norm_sq_diagonal]
    change diagonal S e = _ * diagonal T e
    rw [hr]
    push_cast
    have hden : (2 : ℝ) * (m : ℝ) + 3 ≠ 0 := by positivity
    field_simp
    ring

/-- The denominator is the product of the first n positive odd integers.
The empty product implements the scalar boundary. -/
theorem angular_norm_sq_factorial (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (e : V)
    (he : inner (𝕜 := ℝ) e e = 1) :
    angularNormSq b n e = (n.factorial : ℝ) / ∏ j ∈ Finset.range n, (2 * (j : ℝ) + 1) := by
  induction n with
  | zero => simp [angular_norm_sq_zero]
  | succ n ih =>
    rw [angular_norm_sq_succ b n e he, ih, Nat.factorial_succ, Nat.cast_mul,
      Nat.cast_succ, Finset.prod_range_succ, div_mul_div_comm]
    rw [mul_comm (∏ j ∈ Finset.range n, (2 * (j : ℝ) + 1))]

/-- On the unit sky the squared norm β is strictly positive at every rank. -/
theorem angular_norm_sq_pos (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (e : V)
    (he : inner (𝕜 := ℝ) e e = 1) : 0 < angularNormSq b n e := by
  rw [angular_norm_sq_factorial b n e he]
  exact div_pos (Nat.cast_pos.mpr (Nat.factorial_pos n)) (Finset.prod_pos (fun j _ => by positivity))

/-- First quotient of (6). Writing the positive input rank as n+1
makes the lower-rank denominator meaningful even at the dipole. -/
theorem angular_norm_sq_ratio_prev (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (e : V)
    (he : inner (𝕜 := ℝ) e e = 1) :
    angularNormSq b (n+1) e / angularNormSq b n e = ((n : ℝ)+1)/(2*(n : ℝ)+1) := by
  apply (div_eq_iff (angular_norm_sq_pos b n e he).ne').2
  exact angular_norm_sq_succ b n e he

/-- Second quotient of (6), including the scalar-to-dipole ratio at n=0. -/
theorem angular_norm_sq_ratio_next (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (e : V)
    (he : inner (𝕜 := ℝ) e e = 1) :
    angularNormSq b n e / angularNormSq b (n+1) e = (2*(n : ℝ)+1)/((n : ℝ)+1) := by
  calc
    _ = (angularNormSq b (n+1) e / angularNormSq b n e)⁻¹ := (inv_div _ _).symm
    _ = _ := by rw [angular_norm_sq_ratio_prev b n e he, inv_div]

/-- The PSTF coefficient obtained by inserting the acceleration covector. -/
def accelerationRaised {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) (v : V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :=
  tensorPSTFIn b (tensorSymmetrize (insertVector v T))

/-- Positive-rank acceleration contraction on the unit sky, equation (27).
The first term pairs the projected raised coefficient with the angular tensor;
the second contracts the coefficient itself. -/
theorem acceleration_pstf_reduction (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (m+1) => V) ℝ)
    (hT : tensorPSTFIn b T = T) (v e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    inner (𝕜 := ℝ) v e * tensorPairing b (angularPSTF b (m+1) e) T =
      tensorPairing b (angularPSTF b (m+2) e) (accelerationRaised b v T) +
        (((m : ℝ) + 1) / (2 * (m : ℝ) + 3)) *
          tensorPairing b (angularPSTF b m e) (T.curryLeft v) := by
  have hs : SlotSymmetric T := by simpa only [hT] using tensor_pstf_in_symmetric b T
  have hh : coordinateLaplacian (tensorPolynomial T b) = 0 := by
    cases m with
    | zero => exact coordinate_laplacian_degree_one _ (tensor_polynomial_homogeneous T b)
    | succ k =>
      exact (tensor_formal_harmonic_iff_trace b T hs).2 (((tensor_pstf_in_fixed_iff b T).1 hT).2)
  obtain ⟨A, hA, hAp, _⟩ := harmonic_raise_projector_exists b m
    (fun i => inner (𝕜 := ℝ) (b i) v) (tensorPolynomial T b)
    (tensor_polynomial_homogeneous T b) hh
  have hupper : tensorPairing b (angularPSTF b (m+2) e) (accelerationRaised b v T) =
      diagonal (tensorPSTFIn b A) e := by
    rw [accelerationRaised, ← sym_linear_representative b T v A hA hAp,
      angular_pstf_pairing b _ (tensor_pstf_in_idempotent b A)]
  have hslot : Function.update (fun _ : Fin (m+1) => e) 0 v =
      Fin.cons v (fun _ : Fin m => e) := by
    funext i
    refine Fin.cases ?_ (fun j => ?_) i <;> simp
  have hr := tensor_raise_projector_rank_factor b T hs hh v e A hA hAp
  rw [he, hslot, mul_one] at hr
  rw [hupper, angular_pstf_pairing b _ hT, angular_pstf_pairing b _ (pstf_curry_left_fixed b T hT v)]
  change inner (𝕜 := ℝ) v e * diagonal T e = diagonal (tensorPSTFIn b A) e +
    _ * T (Fin.cons v (fun _ : Fin m => e))
  linarith

/-- Scalar boundary of (27). Only the rank-one raised term remains. -/
theorem acceleration_pstf_scalar (b : OrthonormalBasis (Fin 3) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin 0 => V) ℝ) (v e : V) :
    inner (𝕜 := ℝ) v e * tensorPairing b (angularPSTF b 0 e) T =
      tensorPairing b (angularPSTF b 1 e) (accelerationRaised b v T) := by
  rw [angular_pstf_pairing b _ (tensor_pstf_in_low_rank b (by decide) T),
    accelerationRaised, angular_pstf_pairing b _ (tensor_pstf_in_idempotent b _),
    tensor_pstf_in_low_rank b (by decide), tensor_symmetrize_diagonal] <;> rfl

/-- Projected vector insertion is adjoint to first-slot contraction when the
higher-rank coefficient is STF. The lower-rank test tensor is arbitrary. -/
theorem acceleration_raised_pairing {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (v : V) (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (S : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ)
    (hS : tensorPSTFIn b S = S) :
    tensorPairing b S (accelerationRaised b v T) = tensorPairing b T (S.curryLeft v) := by
  have hs : SlotSymmetric S := by simpa only [hS] using tensor_pstf_in_symmetric b S
  rw [pairing_comm b S, accelerationRaised, tensor_pstf_contraction b b _ S hS,
    tensor_symmetrize_pairing b _ S hs, insert_pairing]

/-- Contract the distinguished slot of an inserted metric with v, and
project only the remaining slots. Against an STF coefficient this is
adjoint to contracting that coefficient with v. -/
theorem projected_metric_slot_pairing {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (Q : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (S : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ)
    (hS : tensorPSTFIn b S = S) (v : V) :
    tensorPairing b S (tensorPSTFIn b ((tensorMetricInsert b Q).curryLeft v)) =
      tensorPairing b Q (S.curryLeft v) := by
  have hv : (tensorMetricInsert b Q).curryLeft v = insertVector v Q := by
    ext x
    have h := tensor_metric_insert_apply b Q v (x 0) (Fin.tail x)
    rw [Fin.cons_self_tail] at h
    exact h
  rw [hv, pairing_comm b S, tensor_pstf_contraction b b _ S hS, insert_pairing]

end CMBLean
