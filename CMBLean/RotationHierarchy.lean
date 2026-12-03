import CMBLean.BrightnessLiouville
import CMBLean.SkyModeTest

noncomputable section
namespace CMBLean
open MeasureTheory Metric

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
variable [Fact (Module.finrank ℝ V = 3)]

/-- Isolate the rotation contribution on the right of (20), with the same
oriented rest-space action used in the photon direction rate (18). -/
theorem brightness_rotation_source_split {M : Type*} [NormedAddCommGroup M] [NormedSpace ℝ M]
    {g : M →L[ℝ] M →L[ℝ] ℝ} {u : M} {k : ThreadingGradient g u}
    (r : PhotonRestData k V) (e : M) (L : V →L[ℝ] ℝ) (value collision : ℝ) :
    let v := r.project e
    let S := shearEndomorphism r.basis r.shear
    let R := shearEndomorphism r.basis (rotationTwoForm r.orientation r.vorticity)
    let red := -4 * (k.expansion / 3 + g e k.acceleration + k.shear e e) * value
    red + L (screen v (photonDeflection r v)) + collision =
      (red + L (screen v (r.project k.acceleration + S v)) + collision) +
      (-4 * inner (𝕜 := ℝ) v (R v) * value + L (screen v (R v))) := by
  dsimp only
  simp only [photonDeflection, screen, inner_add_right, rotation_action_tangent, zero_smul,
    sub_zero, mul_zero, zero_mul, zero_add, add_zero, add_smul, map_add, map_sub, map_smul, smul_eq_mul]
  ring

/-- Independent weights on radial redshift and screened rotation of one mode. -/
def rotationSkyTerm {n : ℕ} (o : Orientation ℝ V (Fin 3)) (b : OrthonormalBasis (Fin 3) ℝ V)
    (ω : V) (T : RestSpaceForm V n) (a d : ℝ) (e : V) : ℝ :=
  let v := shearEndomorphism b (rotationTwoForm o ω) e
  a * (inner (𝕜 := ℝ) e v * diagonal T e) + d * (fderiv ℝ (diagonal T) e) (screen e v)

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

private theorem rotation_test_expansion {j : ℕ} (o : Orientation ℝ V (Fin 3)) (b : OrthonormalBasis (Fin 3) ℝ V)
    (m : ℕ) (ω : V) (T : RestSpaceForm V (m+2))
    (U : RestSpaceForm V j) (hT : tensorPSTFIn b T = T) (a d : ℝ) :
    skyModeTest U (rotationSkyTerm o b ω T a d) =
      (d*((m:ℝ)+2)) * skyModeTest U (diagonal (rotationCoefficient o b ω T)) := by
  let C := rotationCoefficient o b ω T
  have hC : tensorPSTFIn b C = C := tensor_pstf_in_idempotent b _
  have point (e : sphere (0 : V) 1) :
      rotationSkyTerm o b ω T a d e.val * diagonal U e.val =
        (d*((m:ℝ)+2)) * (diagonal C e.val * diagonal U e.val) := by
    have he : inner (𝕜 := ℝ) e.val e.val = 1 := by
      rw [real_inner_self_eq_norm_sq, show ‖e.val‖ = 1 from
        (by simpa only [mem_sphere, dist_zero_right] using e.property), one_pow]
    have hder := pstf_sky_screen_derivative (n := m+1) b T hT e.val
      (shearEndomorphism b (rotationTwoForm o ω) e.val)
    rw [rotation_action_tangent, rotation_reduction o b m ω T hT e.val he,
      angular_pstf_pairing b C hC] at hder
    simp only [rotationSkyTerm, rotation_action_tangent, hder, zero_mul, mul_zero, zero_add,
      sub_zero, nsmul_eq_mul, Nat.cast_add, Nat.cast_one]
    ring
  unfold skyModeTest
  rw [integral_congr_ae (Filter.Eventually.of_forall point), integral_const_mul]
  ring

/-- The normalized equal-rank projection retains only the screened weight d. -/
theorem rotation_mode_test (o : Orientation ℝ V (Fin 3)) (b : OrthonormalBasis (Fin 3) ℝ V)
    (m : ℕ) (ω : V) (T : RestSpaceForm V (m+2))
    (U : RestSpaceForm V (m+2)) (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U)
    (a d : ℝ) :
    skyModeTest U (rotationSkyTerm o b ω T a d) =
      (d*((m:ℝ)+2)) * tensorPairing b (rotationCoefficient o b ω T) U := by
  rw [rotation_test_expansion o b m ω T U hT a d,
    sky_mode_test_same_rank b (rotationCoefficient o b ω T) U (tensor_pstf_in_idempotent b _) hU]

/-- A single rotation mode has zero projection at every other target rank. -/
theorem rotation_mode_test_off_rank {j : ℕ} (o : Orientation ℝ V (Fin 3)) (b : OrthonormalBasis (Fin 3) ℝ V)
    (m : ℕ) (ω : V) (T : RestSpaceForm V (m+2))
    (U : RestSpaceForm V j) (hj : m+2 ≠ j) (hT : tensorPSTFIn b T = T)
    (hU : tensorPSTFIn b U = U) (a d : ℝ) :
    skyModeTest U (rotationSkyTerm o b ω T a d) = 0 := by
  rw [rotation_test_expansion o b m ω T U hT a d,
    sky_mode_test_distinct_ranks b (rotationCoefficient o b ω T) U hj (tensor_pstf_in_idempotent b _) hU, mul_zero]

/-- Table I row 6: redshift, aberration and the signed LHS sum at rank ℓ=m+2. -/
theorem rotation_hierarchy_row (o : Orientation ℝ V (Fin 3)) (b : OrthonormalBasis (Fin 3) ℝ V)
    (m : ℕ) (ω : V) (T : RestSpaceForm V (m+2))
    (U : RestSpaceForm V (m+2)) (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U) :
    let l := (m:ℝ)+2
    let p := tensorPairing b (rotationCoefficient o b ω T) U
    skyModeTest U (rotationSkyTerm o b ω T 4 0) = 0 ∧
    skyModeTest U (rotationSkyTerm o b ω T 0 (-1)) = -l*p ∧
    skyModeTest U (rotationSkyTerm o b ω T 4 (-1)) = -l*p := by
  simp [rotation_mode_test o b m ω T U hT hU]

end CMBLean
