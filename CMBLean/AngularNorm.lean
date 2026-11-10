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
    have hsym : A = tensorSymmetrize (insertVector e T) := by
      apply tensor_symmetrize_unique _ A hA
      intro x
      have hax := tensor_polynomial_inner_eval b A x
      rw [hAp] at hax
      have hl : (∑ i : Fin 3, inner (𝕜 := ℝ) (b i) e * inner (𝕜 := ℝ) (b i) x) =
          inner (𝕜 := ℝ) e x := by
        simpa only [real_inner_comm e] using b.sum_inner_mul_inner e x
      have htx := tensor_polynomial_inner_eval b T x
      simp only [basisPolynomial, eval_mul, linearPolynomial, eval_sum, eval_C, eval_X] at hax
      unfold basisPolynomial at htx
      rw [hl, htx] at hax
      exact hax.symm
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

end CMBLean
