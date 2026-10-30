import CMBLean.CoordinatePSTF

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Actual tensor components in an orthonormal basis. -/
def tensorCoordinates {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) : TensorCoordinates n d :=
  (WithLp.equiv 2 _).symm (fun a => T (fun i => b (a i)))

/-- Reconstruct a continuous multilinear tensor from all its components. -/
def tensorFromCoordinates {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (A : TensorCoordinates n d) : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ :=
  ∑ a : Fin n → Fin d, A a • productTensor (fun i => innerSL ℝ (b (a i)))

theorem tensor_from_coordinates_apply {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (A : TensorCoordinates n d) (x : Fin n → V) :
    tensorFromCoordinates b A x = ∑ a : Fin n → Fin d,
      A a * ∏ i : Fin n, inner (𝕜 := ℝ) (b (a i)) (x i) := by
  simp [tensorFromCoordinates, productTensor, ContinuousMultilinearMap.sum_apply,
    ContinuousMultilinearMap.smul_apply, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    ContinuousMultilinearMap.mkPiAlgebra_apply, smul_eq_mul]

theorem tensor_coordinate_expansion {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (x : Fin n → V) :
    T x = ∑ a : Fin n → Fin d,
      tensorCoordinates b T a * ∏ i : Fin n, inner (𝕜 := ℝ) (b (a i)) (x i) := by
  have h := T.map_sum (fun i : Fin n => fun j : Fin d =>
    inner (𝕜 := ℝ) (b j) (x i) • b j)
  have hx : (fun i : Fin n => ∑ j : Fin d,
      inner (𝕜 := ℝ) (b j) (x i) • b j) = x := funext (fun i => b.sum_repr' (x i))
  rw [hx] at h
  rw [h]
  apply Finset.sum_congr rfl
  intro a ha
  rw [T.map_smul_univ]
  simp [tensorCoordinates, smul_eq_mul, mul_comm]

theorem tensor_coordinates_from_coordinates {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (A : TensorCoordinates n d) :
    tensorCoordinates b (tensorFromCoordinates b A) = A := by
  classical
  ext a
  change tensorFromCoordinates b A (fun i => b (a i)) = A a
  rw [tensor_from_coordinates_apply]
  simp only [orthonormal_iff_ite.mp b.orthonormal]
  have hp (c : Fin n → Fin d) :
      (∏ i : Fin n, if c i = a i then (1 : ℝ) else 0) = if c = a then 1 else 0 := by
    by_cases h : c = a
    · subst c
      simp
    · rw [if_neg h]
      have hi : ∃ i, c i ≠ a i := by
        by_contra hn
        apply h
        funext i
        by_contra hi
        exact hn ⟨i, hi⟩
      obtain ⟨i, hi⟩ := hi
      exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi])
  simp_rw [hp]
  simp

theorem tensor_from_coordinates_reconstruct {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorFromCoordinates b (tensorCoordinates b T) = T := by
  ext x
  rw [tensor_from_coordinates_apply, tensor_coordinate_expansion b T x]

theorem tensor_coordinates_injective {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) :
    Function.Injective (tensorCoordinates (n := n) b) := by
  intro T S h
  rw [← tensor_from_coordinates_reconstruct b T, ← tensor_from_coordinates_reconstruct b S, h]

/-- The full component correspondence is linear, with an explicit inverse. -/
def tensorCoordinateEquiv {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) :
    ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ ≃ₗ[ℝ] TensorCoordinates n d where
  toFun := tensorCoordinates b
  invFun := tensorFromCoordinates b
  left_inv := tensor_from_coordinates_reconstruct b
  right_inv := tensor_coordinates_from_coordinates b
  map_add' := by intros; ext a; rfl
  map_smul' := by intros; ext a; rfl

theorem tensor_coordinates_change_basis {n d e : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin e) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (a : Fin n → Fin e) :
    tensorCoordinates c T a = ∑ u : Fin n → Fin d,
      tensorCoordinates b T u * ∏ i : Fin n, inner (𝕜 := ℝ) (b (u i)) (c (a i)) :=
  tensor_coordinate_expansion b T (fun i => c (a i))

theorem tensor_coordinates_symmetric_iff {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    CoordinateSymmetric (tensorCoordinates b T) ↔ SlotSymmetric T := by
  constructor
  · intro h s x
    have he : T.domDomCongr s = T := by
      apply tensor_coordinates_injective b
      ext a
      exact h s a
    exact congrArg (fun U : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ => U x) he
  · intro h s a
    exact h s (fun i => b (a i))

/-- Transport the constructed coordinate projection through the actual component equivalence. -/
def tensorPSTFIn {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V) :
    ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ →ₗ[ℝ]
      ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ :=
  (tensorCoordinateEquiv b).symm.toLinearMap.comp
    ((coordinatePSTF (n := n) (d := d)).toLinearMap.comp (tensorCoordinateEquiv b).toLinearMap)

theorem tensor_pstf_in_components {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorCoordinates b (tensorPSTFIn b T) = coordinatePSTF (tensorCoordinates b T) :=
  tensor_coordinates_from_coordinates b _

theorem tensor_pstf_in_symmetric {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    SlotSymmetric (tensorPSTFIn b T) := by
  apply (tensor_coordinates_symmetric_iff b _).1
  rw [tensor_pstf_in_components]
  exact (coordinate_pstf_stf _).1

theorem tensor_pstf_in_idempotent {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorPSTFIn b (tensorPSTFIn b T) = tensorPSTFIn b T := by
  apply tensor_coordinates_injective b
  simp only [tensor_pstf_in_components, coordinate_pstf_idempotent]

theorem tensor_pstf_in_add {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorPSTFIn b (T + S) = tensorPSTFIn b T + tensorPSTFIn b S :=
  map_add (tensorPSTFIn b) T S

theorem tensor_pstf_in_smul {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (a : ℝ) :
    tensorPSTFIn b (a • T) = a • tensorPSTFIn b T :=
  map_smul (tensorPSTFIn b) a T

theorem tensor_pstf_in_low_rank {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (hn : n ≤ 1) (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorPSTFIn b T = T := by
  apply tensor_coordinates_injective b
  rw [tensor_pstf_in_components, coordinate_pstf_low_rank hn]

theorem tensor_pstf_in_trace_zero {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ) :
    tensorMetricTrace b (tensorPSTFIn b T) = 0 := by
  cases d with
  | zero => simp [tensorMetricTrace]
  | succ d =>
      apply tensor_coordinates_injective b
      ext a
      change tensorMetricTrace b (tensorPSTFIn b T) (fun i => b (a i)) = 0
      rw [tensor_metric_trace_apply]
      let seed : Fin (n + 2) → Fin (d + 1) := Fin.cons 0 (Fin.cons 0 a)
      have h := (coordinate_pstf_stf (tensorCoordinates b T)).2
        (0 : Fin (n + 2)) (Fin.succ (0 : Fin (n + 1))) (by simp) seed
      rw [← tensor_pstf_in_components b T] at h
      change (∑ k : Fin (d + 1), tensorPSTFIn b T (fun i =>
        b ((Function.update (Function.update seed 0 k) (Fin.succ (0 : Fin (n + 1))) k) i))) = 0 at h
      convert h using 1
      apply Finset.sum_congr rfl
      intro k hk
      congr 1
      funext i
      refine Fin.cases ?_ (fun j => Fin.cases ?_ (fun l => ?_) j) i <;>
        simp [seed, Function.update, Fin.ext_iff]

theorem tensor_pstf_in_trace_any_basis {n d e : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin e) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ) :
    tensorMetricTrace c (tensorPSTFIn b T) = 0 := by
  rw [← tensor_metric_trace_basis_independent b c, tensor_pstf_in_trace_zero]

end CMBLean
