import CMBLean.SphereArea
import CMBLean.ShearLongitudinal

noncomputable section
namespace CMBLean
open MeasureTheory Metric
open scoped RealInnerProductSpace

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

/-- The raw moment of a linear coordinate depends only on the length of the
test vector. The reference axis fixes the scalar for each degree. -/
theorem sphere_coordinate_moment_radial (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (x : V) :
    (∫ e : sphere (0 : V) 1, (inner (𝕜 := ℝ) x e.val)^n ∂sphereArea V) =
      ‖x‖^n * ∫ e : sphere (0 : V) 1, (inner (𝕜 := ℝ) (b 0) e.val)^n ∂sphereArea V := by
  let u := ‖x‖ • b 0
  have hu : ‖u‖ = ‖x‖ := by simp [u, norm_smul, b.orthonormal.norm_eq_one]
  let L : V ≃ₗᵢ[ℝ] V := (ℝ ∙ (u-x))ᗮ.reflection
  have hx : L u = x := Submodule.reflection_sub hu
  let f := fun e : sphere (0 : V) 1 => (inner (𝕜 := ℝ) x e.val)^n
  have h (e : sphere (0 : V) 1) : f (sphereOrthogonal L e) =
      ‖x‖^n * (inner (𝕜 := ℝ) (b 0) e.val)^n := by
    change (inner (𝕜 := ℝ) x (L e.val))^n = _
    conv_lhs => rw [← hx, L.inner_map_map]
    simp [u, real_inner_smul_left, mul_pow]
  have hi := sphere_area_integral_orthogonal L f
  simpa only [h, integral_const_mul] using hi.symm

private theorem sphere_integrable_continuous {f : sphere (0 : V) 1 → ℝ} (hf : Continuous f) :
    Integrable f (sphereArea V) := by
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  exact hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

/-- Symmetric moment tensor of the unit-sky measure, reconstructed from its components. -/
def skyMomentTensor (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) : RestSpaceForm V n :=
  tensorFromCoordinates b ((WithLp.equiv 2 _).symm (fun a : Fin n → Fin 3 =>
    ∫ e : sphere (0 : V) 1, ∏ i, inner (𝕜 := ℝ) (b (a i)) e.val ∂sphereArea V))

/-- Pairing the moment tensor against a coefficient integrates its diagonal. -/
theorem sky_moment_pairing (b : OrthonormalBasis (Fin 3) ℝ V) {n : ℕ} (T : RestSpaceForm V n) :
    tensorPairing b (skyMomentTensor b n) T =
      ∫ e : sphere (0 : V) 1, diagonal T e.val ∂sphereArea V := by
  classical
  let f (a : Fin n → Fin 3) (e : sphere (0 : V) 1) :=
    tensorCoordinates b T a * ∏ i, inner (𝕜 := ℝ) (b (a i)) e.val
  have hf (a) : Integrable (f a) (sphereArea V) := by
    apply sphere_integrable_continuous
    dsimp [f]
    fun_prop
  have h (e : sphere (0 : V) 1) : diagonal T e.val = ∑ a, f a e :=
    tensor_coordinate_expansion b T (fun _ => e.val)
  simp_rw [h]
  rw [integral_finset_sum _ (fun a _ => hf a)]
  unfold tensorPairing skyMomentTensor
  rw [tensor_coordinates_from_coordinates]
  apply Finset.sum_congr rfl
  intro a _
  simp only [f, integral_const_mul, WithLp.equiv_symm_pi_apply]
  rw [mul_comm]

private theorem sky_moment_diagonal (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (x : V) :
    diagonal (skyMomentTensor b n) x =
      ∫ e : sphere (0 : V) 1, (inner (𝕜 := ℝ) x e.val)^n ∂sphereArea V := by
  let P := productTensor (n := n) (fun _ => innerSL ℝ x)
  have h := sky_moment_pairing b P
  have hd (e : sphere (0 : V) 1) : diagonal P e.val = (inner (𝕜 := ℝ) x e.val)^n := by
    simp [P, product_tensor_diagonal]
  simp_rw [hd] at h
  rw [← h]
  unfold diagonal
  rw [tensor_coordinate_expansion b (skyMomentTensor b n)]
  unfold tensorPairing
  apply Finset.sum_congr rfl
  intro a _
  congr 1
  simp [P, tensorCoordinates, productTensor, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    ContinuousMultilinearMap.mkPiAlgebra_apply, real_inner_comm x]

omit [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V] in
private theorem diagonal_metric_insert {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (Q : RestSpaceForm V n) (x : V) :
    diagonal (tensorMetricInsert b Q) x = ‖x‖^2 * diagonal Q x := by
  have hv : (fun _ : Fin (n+2) => x) = Fin.cons x (Fin.cons x (fun _ : Fin n => x)) := by
    funext i
    exact Fin.cases rfl (fun j => Fin.cases rfl (fun _ => rfl) j) i
  unfold diagonal
  rw [hv, tensor_metric_insert_apply, real_inner_self_eq_norm_sq]

omit [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V] in
private theorem metric_power_exists (b : OrthonormalBasis (Fin 3) ℝ V) (k : ℕ) :
    ∃ Q : RestSpaceForm V (2*k), ∀ x, diagonal Q x = ‖x‖^(2*k) := by
  induction k with
  | zero =>
    refine ⟨productTensor (fun _ => innerSL ℝ (0 : V)), ?_⟩
    intro x
    simp [product_tensor_diagonal]
  | succ k ih =>
    obtain ⟨Q,hQ⟩ := ih
    refine ⟨tensorMetricInsert b Q, ?_⟩
    intro x
    rw [diagonal_metric_insert, hQ, Nat.mul_succ, pow_add, mul_comm]

/-- Every positive-rank STF multipole has zero mean on the unit sky. In even
degree the symmetric moment is a metric insertion, which annihilates an STF
test tensor. In odd degree antipodal invariance gives zero directly. -/
theorem sphere_stf_mean_zero (b : OrthonormalBasis (Fin 3) ℝ V) {n : ℕ} (hn : 0 < n)
    (T : RestSpaceForm V n) (hT : tensorPSTFIn b T = T) :
    (∫ e : sphere (0 : V) 1, diagonal T e.val ∂sphereArea V) = 0 := by
  rcases Nat.even_or_odd n with he | ho
  · obtain ⟨k,hk⟩ := he
    cases k with
    | zero => omega
    | succ k =>
      have hr : n = 2*k+2 := by omega
      clear hk
      subst n
      obtain ⟨Q,hQ⟩ := metric_power_exists b k
      let c := ∫ e : sphere (0 : V) 1, (inner (𝕜 := ℝ) (b 0) e.val)^(2*k+2) ∂sphereArea V
      have hM : tensorSymmetrize (skyMomentTensor b (2*k+2)) =
          tensorSymmetrize (tensorMetricInsert b (c • Q)) := by
        apply (tensor_symmetrize_eq_iff_diagonal _ _).2
        intro x
        rw [sky_moment_diagonal, sphere_coordinate_moment_radial b _ x,
          diagonal_metric_insert, diagonal_tensor_smul, hQ, pow_add]
        dsimp only [c]
        ring
      have hs := (tensor_pstf_in_fixed_iff (n := 2*k) b T).1 hT
      rw [← sky_moment_pairing b T, ← tensor_symmetrize_pairing b _ T hs.1, hM,
        tensor_symmetrize_pairing b _ T hs.1, tensor_metric_insert_tracefree_pairing b _ T hs.2]
  · let f := fun e : sphere (0 : V) 1 => diagonal T e.val
    let L : V ≃ₗᵢ[ℝ] V := LinearIsometryEquiv.neg ℝ
    have hf (e : sphere (0 : V) 1) : f (sphereOrthogonal L e) = -f e := by
      change diagonal T (-e.val) = -diagonal T e.val
      rw [← neg_one_smul ℝ e.val, diagonal_smul, ho.neg_one_pow, neg_one_mul]
    have h := sphere_area_integral_orthogonal L f
    simp only [hf, integral_neg] at h
    change (∫ e, f e ∂sphereArea V) = 0
    linarith


omit [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V] in
private theorem diagonal_continuous {n : ℕ} (T : RestSpaceForm V n) :
    Continuous (diagonal T) :=
  continuous_iff_continuousAt.mpr fun x => (diagonal_hasFDerivAt T x).continuousAt

omit [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V] in
private theorem diagonal_first_expansion (b : OrthonormalBasis (Fin 3) ℝ V)
    {n : ℕ} (T : RestSpaceForm V (n+1)) (e : V) :
    diagonal T e = ∑ i, inner (𝕜 := ℝ) (b i) e * diagonal (T.curryLeft (b i)) e := by
  have h := congrArg (fun v => (T.curryLeft v) (fun _ => e)) (b.sum_repr' e)
  simp only [map_sum, map_smul, ContinuousMultilinearMap.sum_apply,
    ContinuousMultilinearMap.smul_apply, smul_eq_mul] at h
  unfold diagonal
  rw [h]
  change T (fun _ => e) = T (Fin.cons e (fun _ => e))
  congr 1
  funext i
  exact Fin.cases rfl (fun _ => rfl) i

/-- Transfer one direction factor from the first STF diagonal using (27).
The two integrals on the right have higher and lower second rank. -/
theorem sphere_diagonal_product_transfer (b : OrthonormalBasis (Fin 3) ℝ V) (n k : ℕ)
    (T : RestSpaceForm V (n+1)) (U : RestSpaceForm V (k+1)) (hU : tensorPSTFIn b U = U) :
    (∫ e : sphere (0 : V) 1, diagonal T e.val * diagonal U e.val ∂sphereArea V) =
      ∑ i, ((∫ e : sphere (0 : V) 1,
        diagonal (T.curryLeft (b i)) e.val * diagonal (accelerationRaised b (b i) U) e.val ∂sphereArea V) +
        (((k : ℝ)+1)/(2*(k : ℝ)+3)) * ∫ e : sphere (0 : V) 1,
          diagonal (T.curryLeft (b i)) e.val * diagonal (U.curryLeft (b i)) e.val ∂sphereArea V) := by
  let L (i : Fin 3) := T.curryLeft (b i)
  let A (i : Fin 3) := accelerationRaised b (b i) U
  let D (i : Fin 3) := U.curryLeft (b i)
  let c : ℝ := ((k : ℝ)+1)/(2*(k : ℝ)+3)
  have hA (i) : tensorPSTFIn b (A i) = A i := tensor_pstf_in_idempotent b _
  have hD (i) : tensorPSTFIn b (D i) = D i := pstf_curry_left_fixed b U hU _
  let g (i : Fin 3) (e : sphere (0 : V) 1) := diagonal (L i) e.val * diagonal (A i) e.val
  let f (i : Fin 3) (e : sphere (0 : V) 1) := diagonal (L i) e.val * diagonal (D i) e.val
  have hg (i) : Integrable (g i) (sphereArea V) := sphere_integrable_continuous
    (((diagonal_continuous _).comp continuous_subtype_val).mul
      ((diagonal_continuous _).comp continuous_subtype_val))
  have hf (i) : Integrable (f i) (sphereArea V) := sphere_integrable_continuous
    (((diagonal_continuous _).comp continuous_subtype_val).mul
      ((diagonal_continuous _).comp continuous_subtype_val))
  have split (e : sphere (0 : V) 1) :
      diagonal T e.val * diagonal U e.val = ∑ i, (g i e + c * f i e) := by
    rw [diagonal_first_expansion b T, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    have he : inner (𝕜 := ℝ) e.val e.val = 1 := by
      rw [real_inner_self_eq_norm_sq, show ‖e.val‖ = 1 from
        (by simpa only [mem_sphere, dist_zero_right] using e.property), one_pow]
    have hr := acceleration_pstf_reduction b k U hU (b i) e.val he
    rw [angular_pstf_pairing b U hU, angular_pstf_pairing b _ (hA i),
      angular_pstf_pairing b _ (hD i)] at hr
    change inner (𝕜 := ℝ) (b i) e.val * diagonal U e.val =
      diagonal (A i) e.val + c * diagonal (D i) e.val at hr
    change (_ * diagonal (L i) e.val) * diagonal U e.val = _
    dsimp only [g, f]
    linear_combination diagonal (L i) e.val * hr
  simp_rw [split]
  rw [integral_finset_sum (f := fun i e => g i e + c * f i e) Finset.univ
    (fun i _ => (hg i).add ((hf i).const_mul c))]
  apply Finset.sum_congr rfl
  intro i _
  rw [integral_add (hg i) ((hf i).const_mul c), integral_const_mul]

/-- Unequal-rank STF modes are orthogonal. A first-slot expansion transfers
one direction factor to the higher mode via (27), leaving two lower-rank
induction problems. The scalar case uses the positive-rank mean theorem. -/
theorem sphere_stf_orthogonality_lt (b : OrthonormalBasis (Fin 3) ℝ V) (n m : ℕ)
    (hnm : n < m) (T : RestSpaceForm V n) (U : RestSpaceForm V m)
    (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U) :
    (∫ e : sphere (0 : V) 1, diagonal T e.val * diagonal U e.val ∂sphereArea V) = 0 := by
  induction n generalizing m with
  | zero =>
    have h (e : sphere (0 : V) 1) : diagonal T e.val = diagonal T (0 : V) :=
      rank_zero_diagonal T 0 _
    simp_rw [h]
    rw [integral_const_mul, sphere_stf_mean_zero b hnm U hU, mul_zero]
  | succ n ih =>
    obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show m ≠ 0 by omega)
    rw [sphere_diagonal_product_transfer b n k T U hU]
    apply Finset.sum_eq_zero
    intro i _
    have hL := pstf_curry_left_fixed b T hT (b i)
    have hD := pstf_curry_left_fixed b U hU (b i)
    rw [ih (k+2) (by omega) _ (accelerationRaised b (b i) U) hL (tensor_pstf_in_idempotent b _),
      ih k (by omega) _ _ hL hD, mul_zero, add_zero]

omit [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V] in
/-- A component with arbitrary free arguments is a sky mode of the
independently projected product of their metric covectors. -/
theorem angular_component_as_mode (b : OrthonormalBasis (Fin 3) ℝ V) {n : ℕ}
    (x : Fin n → V) (e : V) :
    angularPSTF b n e x =
      diagonal (tensorPSTFIn b (productTensor (fun i => innerSL ℝ (x i)))) e := by
  let X := productTensor (fun i => innerSL ℝ (x i))
  let O := angularPSTF b n e
  have hO : tensorPSTFIn b O = O := tensor_pstf_in_idempotent b _
  calc
    _ = tensorPairing b X O := by
      change O x = _
      rw [tensor_coordinate_expansion b O x]
      unfold tensorPairing
      apply Finset.sum_congr rfl
      intro a _
      rw [mul_comm]
      congr 1
      simp [X, tensorCoordinates, productTensor, ContinuousMultilinearMap.compContinuousLinearMap_apply,
        ContinuousMultilinearMap.mkPiAlgebra_apply, real_inner_comm (x _)]
    _ = tensorPairing b (tensorPSTFIn b X) O := (tensor_pstf_contraction b b X O hO).symm
    _ = tensorPairing b O (tensorPSTFIn b X) := by
      simp only [tensor_pairing_eq_inner]
      exact real_inner_comm _ _
    _ = _ := angular_pstf_pairing b _ (tensor_pstf_in_idempotent b X) e

/-- The unequal-rank branch of C5.5, with both sets of free spatial slots. -/
theorem sphere_angular_orthogonality_ne (b : OrthonormalBasis (Fin 3) ℝ V) {n m : ℕ}
    (hne : n ≠ m) (x : Fin n → V) (y : Fin m → V) :
    (∫ e : sphere (0 : V) 1, angularPSTF b n e.val x * angularPSTF b m e.val y
      ∂sphereArea V) = 0 := by
  let X := tensorPSTFIn b (productTensor (fun i => innerSL ℝ (x i)))
  let Y := tensorPSTFIn b (productTensor (fun i => innerSL ℝ (y i)))
  simp_rw [angular_component_as_mode]
  change (∫ e : sphere (0 : V) 1, diagonal X e.val * diagonal Y e.val ∂sphereArea V) = 0
  rcases lt_or_gt_of_ne hne with h | h
  · exact sphere_stf_orthogonality_lt b n m h X Y (tensor_pstf_in_idempotent b _) (tensor_pstf_in_idempotent b _)
  · simp_rw [mul_comm (diagonal X _) (diagonal Y _)]
    exact sphere_stf_orthogonality_lt b m n h Y X (tensor_pstf_in_idempotent b _) (tensor_pstf_in_idempotent b _)

end CMBLean
