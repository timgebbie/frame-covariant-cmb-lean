import CMBLean.SphereArea
import CMBLean.ShearLongitudinal

noncomputable section
namespace CMBLean
open MeasureTheory Metric
open scoped RealInnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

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

end CMBLean
