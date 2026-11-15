import CMBLean.AngularTensor

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The angular tensor O_n is the independent STF projection of the plain
metric product of e, including the empty product at rank zero. -/
def angularPSTF {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) (n : ℕ) (e : V) :=
  tensorPSTFIn b (productTensor (n := n) (fun _ => innerSL ℝ e))

theorem angular_pstf_pairing {d n : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ)
    (hT : tensorPSTFIn b T = T) (e : V) :
    tensorPairing b (angularPSTF b n e) T = diagonal T e := by
  unfold angularPSTF
  rw [tensor_pstf_contraction b b _ T hT]
  unfold diagonal
  rw [tensor_coordinate_expansion b T (fun _ => e)]
  unfold tensorPairing
  apply Finset.sum_congr rfl
  intro a _
  rw [mul_comm]
  congr 1
  simp [tensorCoordinates, productTensor, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    ContinuousMultilinearMap.mkPiAlgebra_apply, real_inner_comm e]

/-- Swap the first two slots of a symmetric tensor. -/
theorem symmetric_tensor_swap_front {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+2) => V) ℝ)
    (hT : SlotSymmetric T) (x y : V) (z : Fin n → V) :
    T (Fin.cons x (Fin.cons y z)) = T (Fin.cons y (Fin.cons x z)) := by
  let s := Equiv.swap (0 : Fin (n+2)) (0 : Fin (n+1)).succ
  let a : Fin (n+2) → V := Fin.cons x (Fin.cons y z)
  let a' : Fin (n+2) → V := Fin.cons y (Fin.cons x z)
  have h := hT s a
  have he : (fun i => a (s i)) = a' := by
    funext i
    refine Fin.cases ?_ (fun j => Fin.cases ?_ (fun k => ?_) j) i
    · simp [a, a', s]
    · simp [a, a', s]
    · have h0 : k.succ.succ ≠ (0 : Fin (n+2)) := Fin.succ_ne_zero _
      have h1 : k.succ.succ ≠ (0 : Fin (n+1)).succ := by
        intro hj
        exact Fin.succ_ne_zero k (Fin.succ_inj.mp hj)
      have hk : s k.succ.succ = k.succ.succ := by
        simp only [s, Equiv.swap_apply_def, if_neg h0, if_neg h1]
      exact congrArg a hk
  rw [he] at h
  exact h.symm

/-- Contracting one slot of an STF tensor with an arbitrary vector leaves
an STF tensor. The two low output ranks require no trace. -/
theorem pstf_curry_left_fixed {d n : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ)
    (hT : tensorPSTFIn b T = T) (K : V) :
    tensorPSTFIn b (T.curryLeft K) = T.curryLeft K := by
  have hs : SlotSymmetric T := by simpa only [hT] using tensor_pstf_in_symmetric b T
  cases n with
  | zero => exact tensor_pstf_in_low_rank b (by decide) _
  | succ n =>
    cases n with
    | zero => exact tensor_pstf_in_low_rank b (by decide) _
    | succ m =>
      apply (tensor_pstf_in_fixed_iff b _).2
      refine ⟨symmetric_curry_left _ hs _, ?_⟩
      have hz := ((tensor_pstf_in_fixed_iff b T).1 hT).2
      ext z
      rw [tensor_metric_trace_apply]
      change (∑ i, T (Fin.cons K (Fin.cons (b i) (Fin.cons (b i) z)))) = 0
      calc
        _ = ∑ i, T (Fin.cons (b i) (Fin.cons (b i) (Fin.cons K z))) := by
          apply Finset.sum_congr rfl
          intro i _
          rw [symmetric_tensor_swap_front T hs K (b i) (Fin.cons (b i) z)]
          exact symmetric_tensor_swap_front (T.curryLeft (b i)) (symmetric_curry_left T hs _) K (b i) z
        _ = tensorMetricTrace b T (Fin.cons K z) := (tensor_metric_trace_apply b T _).symm
        _ = 0 := by rw [hz]; rfl

/-- Equation (26) for one positive-rank STF sky coefficient. -/
theorem pstf_sky_screen_derivative {d n : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ)
    (hT : tensorPSTFIn b T = T) (e K : V) :
    (fderiv ℝ (diagonal T) e) (screen e K) =
      (n + 1) • tensorPairing b (angularPSTF b n e) (T.curryLeft K) -
      inner (𝕜 := ℝ) e K * ((n + 1) • tensorPairing b (angularPSTF b (n+1) e) T) := by
  have hs : SlotSymmetric T := by simpa only [hT] using tensor_pstf_in_symmetric b T
  rw [angular_pstf_pairing b _ (pstf_curry_left_fixed b T hT K),
    angular_pstf_pairing b _ hT, diagonal_fderiv_screen, symmetric_diagonal_curry T hs]

/-- A scalar sky has zero screened derivative for every differentiable
extension of its restriction to the unit sphere. -/
theorem scalar_sky_screen_derivative (c : ℝ) (f : V → ℝ) (e K : V)
    (he : inner (𝕜 := ℝ) e e = 1) (hf : DifferentiableAt ℝ f e)
    (h : ∀ x, inner (𝕜 := ℝ) x x = 1 → f x = c) :
    (fderiv ℝ f e) (screen e K) = 0 := by
  rw [sphere_restriction_screen_derivative f (fun _ => c) e K he hf
    (differentiableAt_const c) h]
  simp

/-- The angular derivative of a scalar plus finitely many positive-rank
STF modes. An ambient extension need only agree on the unit sphere. -/
theorem finite_pstf_sky_screen_derivative {d : ℕ} {ι : Type*}
    (b : OrthonormalBasis (Fin d) ℝ V) (s : Finset ι) (n : ι → ℕ)
    (T : (i : ι) → ContinuousMultilinearMap ℝ (fun _ : Fin (n i+1) => V) ℝ)
    (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i) (c : ℝ) (f : V → ℝ) (e K : V)
    (he : inner (𝕜 := ℝ) e e = 1) (hf : DifferentiableAt ℝ f e)
    (h : ∀ x, inner (𝕜 := ℝ) x x = 1 →
      f x = c + ∑ i ∈ s, tensorPairing b (angularPSTF b (n i+1) x) (T i)) :
    (fderiv ℝ f e) (screen e K) =
      ∑ i ∈ s, ((n i+1) • tensorPairing b (angularPSTF b (n i) e) ((T i).curryLeft K) -
        inner (𝕜 := ℝ) e K * ((n i+1) • tensorPairing b (angularPSTF b (n i+1) e) (T i))) := by
  have hd := HasFDerivAt.sum (u := s) (fun i _ => diagonal_hasFDerivAt (T i) e)
  have hg := hd.const_add c
  have heq (x : V) (hx : inner (𝕜 := ℝ) x x = 1) :
      f x = c + ∑ i ∈ s, diagonal (T i) x := by
    rw [h x hx]
    congr 1
    exact Finset.sum_congr rfl (fun i hi => angular_pstf_pairing b _ (hT i hi) x)
  rw [sphere_restriction_screen_derivative f _ e K he hf hg.differentiableAt heq,
    hg.fderiv, ContinuousLinearMap.sum_apply]
  apply Finset.sum_congr rfl
  intro i hi
  rw [← diagonal_fderiv]
  exact pstf_sky_screen_derivative b _ (hT i hi) e K

end CMBLean
