import CMBLean.AngularNorm
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls

noncomputable section
namespace CMBLean
open MeasureTheory Metric Set
open scoped Pointwise ENNReal
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

/-- Angular area induced by the Euclidean volume of radial cones. -/
def sphereArea (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V] :
    Measure (sphere (0 : V) 1) := (volume : Measure V).toSphere

/-- Restriction of an orthogonal rest-space transformation to sky directions. -/
def sphereOrthogonal (L : V ≃ₗᵢ[ℝ] V) : sphere (0 : V) 1 ≃ₜ sphere (0 : V) 1 where
  toFun x := ⟨L x.val, by simpa [mem_sphere, dist_zero_right] using x.property⟩
  invFun x := ⟨L.symm x.val, by simpa [mem_sphere, dist_zero_right] using x.property⟩
  left_inv x := Subtype.ext (L.symm_apply_apply x.val)
  right_inv x := Subtype.ext (L.apply_symm_apply x.val)
  continuous_toFun := (L.continuous.comp continuous_subtype_val).subtype_mk _
  continuous_invFun := (L.symm.continuous.comp continuous_subtype_val).subtype_mk _

theorem sphere_area_orthogonal (L : V ≃ₗᵢ[ℝ] V) :
    MeasurePreserving (sphereOrthogonal L) (sphereArea V) (sphereArea V) := by
  let H := sphereOrthogonal L
  refine ⟨H.continuous.measurable, ?_⟩
  ext s hs
  rw [Measure.map_apply H.continuous.measurable hs]
  change (volume : Measure V).toSphere (H ⁻¹' s) = (volume : Measure V).toSphere s
  rw [Measure.toSphere_apply' _ (H.continuous.measurable hs), Measure.toSphere_apply' _ hs]
  congr 1
  let C := Ioo (0 : ℝ) 1 • ((Subtype.val : sphere (0 : V) 1 → V) '' s)
  have cone : Ioo (0 : ℝ) 1 • ((Subtype.val : sphere (0 : V) 1 → V) '' (H ⁻¹' s)) =
      L ⁻¹' C := by
    ext x
    constructor
    · rintro ⟨r, hr, _, ⟨y, hy, rfl⟩, rfl⟩
      exact ⟨r, hr, L y.val, ⟨H y, hy, rfl⟩, (L.map_smul r y.val).symm⟩
    · rintro ⟨r, hr, _, ⟨y, hy, rfl⟩, he⟩
      refine ⟨r, hr, L.symm y.val, ⟨H.symm y, ?_, rfl⟩, ?_⟩
      · change H (H.symm y) ∈ s
        simpa using hy
      · apply L.injective
        simpa using he
  rw [cone, ← L.toHomeomorph.measurableEmbedding.map_apply volume C, L.measurePreserving.map_eq]

theorem sphere_area_total (b : OrthonormalBasis (Fin 3) ℝ V) :
    (sphereArea V).real univ = 4 * Real.pi := by
  have hd : Module.finrank ℝ V = 3 := by
    simpa using Module.finrank_eq_card_basis b.toBasis
  have hv : volume (ball (0 : V) 1) = ENNReal.ofReal (Real.pi * 4 / 3) := by
    norm_num [InnerProductSpace.volume_ball_of_dim_odd (k := 1) hd (0 : V), hd]
  rw [sphereArea, Measure.toSphere_real_apply_univ, hd, measureReal_def, hv,
    ENNReal.toReal_ofReal (by positivity)]
  push_cast
  ring

theorem sphere_area_integral_const (b : OrthonormalBasis (Fin 3) ℝ V) (c : ℝ) :
    (∫ _ : sphere (0 : V) 1, c ∂sphereArea V) = 4 * Real.pi * c := by
  rw [integral_const, sphere_area_total b, smul_eq_mul]

theorem sphere_area_integral_orthogonal (L : V ≃ₗᵢ[ℝ] V) (f : sphere (0 : V) 1 → ℝ) :
    (∫ e, f (sphereOrthogonal L e) ∂sphereArea V) = ∫ e, f e ∂sphereArea V :=
  (sphere_area_orthogonal L).integral_comp (sphereOrthogonal L).measurableEmbedding f

/-- Full contraction integrated over sky directions, at every tensor rank. -/
theorem sphere_integral_angular_norm (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) :
    (∫ e : sphere (0 : V) 1, angularNormSq b n e.val ∂sphereArea V) =
      4 * Real.pi * ((n.factorial : ℝ) / ∏ j ∈ Finset.range n, (2 * (j : ℝ) + 1)) := by
  calc
    _ = ∫ _ : sphere (0 : V) 1, ((n.factorial : ℝ) /
        ∏ j ∈ Finset.range n, (2 * (j : ℝ) + 1)) ∂sphereArea V := by
      apply integral_congr_ae
      apply Filter.Eventually.of_forall
      intro x
      apply angular_norm_sq_factorial
      have hx : ‖x.val‖ = 1 := by simpa [mem_sphere, dist_zero_right] using x.property
      rw [real_inner_self_eq_norm_sq, hx, one_pow]
    _ = _ := sphere_area_integral_const b _

end CMBLean
