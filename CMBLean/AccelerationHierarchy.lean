import CMBLean.BrightnessLiouville
import CMBLean.SkyModeTest

noncomputable section
namespace CMBLean
open MeasureTheory Metric

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The acceleration terms of the brightness source (20) at a spatial direction. -/
theorem brightness_acceleration_source_split {M : Type*} [NormedAddCommGroup M] [NormedSpace ℝ M]
    [Fact (Module.finrank ℝ V = 3)] {g : M →L[ℝ] M →L[ℝ] ℝ} {u : M}
    {k : ThreadingGradient g u} (r : PhotonRestData k V) (e : M) (he : g e u = 0)
    (L : V →L[ℝ] ℝ) (value collision : ℝ) :
    let v := r.project e
    let A := r.project k.acceleration
    let S := shearEndomorphism r.basis r.shear
    let R := shearEndomorphism r.basis (rotationTwoForm r.orientation r.vorticity);
    -4 * (k.expansion / 3 + g e k.acceleration + k.shear e e) * value +
        L (screen v (photonDeflection r v)) + collision =
      (-4 * (k.expansion / 3 + k.shear e e) * value + L (screen v (S v + R v)) + collision) +
      (-4 * inner (𝕜 := ℝ) A v * value + L (screen v A)) := by
  have hA : inner (𝕜 := ℝ) (r.project k.acceleration) (r.project e) = g e k.acceleration := by
    rw [real_inner_comm, r.pairing, he, zero_mul, add_zero]
  dsimp only
  rw [hA]
  simp only [photonDeflection, screen, inner_add_right, add_smul, map_add, map_sub,
    map_smul, smul_eq_mul]
  ring

/-- The product with the radial acceleration and the screened angular derivative
of a single incoming mode, with independent scalar weights. -/
def accelerationSkyTerm {n : ℕ} (A : V) (T : RestSpaceForm V n) (a d : ℝ) (e : V) : ℝ :=
  a * (inner (𝕜 := ℝ) A e * diagonal T e) + d * (fderiv ℝ (diagonal T) e) (screen e A)

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

private theorem acceleration_test_expansion {j : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (A : V) (T : RestSpaceForm V (m+1))
    (U : RestSpaceForm V j) (hT : tensorPSTFIn b T = T) (a d : ℝ) :
    let n := (m : ℝ) + 1
    let cu := a - d*n
    skyModeTest U (accelerationSkyTerm A T a d) =
      cu * skyModeTest U (diagonal (accelerationRaised b A T)) +
      (cu * (n/(2*(m:ℝ)+3)) + d*n) * skyModeTest U (diagonal (T.curryLeft A)) := by
  let upper := accelerationRaised b A T
  let lower := T.curryLeft A
  let n := (m : ℝ) + 1
  let cu := a - d*n
  let cl := cu * (n/(2*(m:ℝ)+3)) + d*n
  have hu : tensorPSTFIn b upper = upper := tensor_pstf_in_idempotent b _
  have hl : tensorPSTFIn b lower = lower := pstf_curry_left_fixed b T hT A
  change skyModeTest U (accelerationSkyTerm A T a d) =
    cu * skyModeTest U (diagonal upper) + cl * skyModeTest U (diagonal lower)
  let productMode := fun {i : ℕ} (F : RestSpaceForm V i) (e : sphere (0 : V) 1) =>
    diagonal F e.val * diagonal U e.val
  have point (e : sphere (0 : V) 1) :
      accelerationSkyTerm A T a d e.val * diagonal U e.val =
        cu * productMode upper e + cl * productMode lower e := by
    have he : inner (𝕜 := ℝ) e.val e.val = 1 := by
      rw [real_inner_self_eq_norm_sq, show ‖e.val‖ = 1 from
        (by simpa only [mem_sphere, dist_zero_right] using e.property), one_pow]
    have hprod := acceleration_pstf_reduction b m T hT A e.val he
    have hder := pstf_sky_screen_derivative (n := m) b T hT e.val A
    rw [← real_inner_comm e.val A, angular_pstf_pairing b T hT,
      angular_pstf_pairing b lower hl] at hder
    rw [angular_pstf_pairing b T hT, angular_pstf_pairing b upper hu,
      angular_pstf_pairing b lower hl] at hprod
    simp only [nsmul_eq_mul, Nat.cast_add, Nat.cast_one] at hder
    unfold accelerationSkyTerm
    rw [hder]
    dsimp only [productMode, cl, cu, n]
    linear_combination (a - d*((m:ℝ)+1)) * diagonal U e.val * hprod
  have iu : Integrable (fun e => cu * productMode upper e) (sphereArea V) := (sky_mode_product_integrable upper U).const_mul cu
  have il : Integrable (fun e => cl * productMode lower e) (sphereArea V) := (sky_mode_product_integrable lower U).const_mul cl
  unfold skyModeTest
  rw [integral_congr_ae (Filter.Eventually.of_forall point), integral_add iu il]
  simp only [integral_const_mul, productMode]
  ring

/-- Projection from source rank m+1 to target rank m+2, with arbitrary weights. -/
theorem acceleration_raised_mode_test (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (A : V) (T : RestSpaceForm V (m+1)) (U : RestSpaceForm V (m+2))
    (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U) (a d : ℝ) :
    skyModeTest U (accelerationSkyTerm A T a d) =
      (a-d*((m:ℝ)+1)) * tensorPairing b (accelerationRaised b A T) U := by
  simp only [acceleration_test_expansion b m A T U hT a d,
    sky_mode_test_same_rank b (accelerationRaised b A T) U (tensor_pstf_in_idempotent b _) hU,
    sky_mode_test_distinct_ranks b (T.curryLeft A) U (by omega) (pstf_curry_left_fixed b T hT A) hU,
    mul_zero, add_zero]

/-- Projection from rank m+1 to rank m. The surviving coefficient multiplies
the contraction of the incoming tensor with the acceleration vector. -/
theorem acceleration_contracted_mode_test (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (A : V) (T : RestSpaceForm V (m+1)) (U : RestSpaceForm V m)
    (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U) (a d : ℝ) :
    let l := (m : ℝ)
    skyModeTest U (accelerationSkyTerm A T a d) =
      ((a+d*(l+2))*(l+1)/(2*l+3)) * tensorPairing b (T.curryLeft A) U := by
  simp only [acceleration_test_expansion b m A T U hT a d,
    sky_mode_test_distinct_ranks b (accelerationRaised b A T) U (by omega)
      (tensor_pstf_in_idempotent b _) hU,
    sky_mode_test_same_rank b (T.curryLeft A) U (pstf_curry_left_fixed b T hT A) hU,
    mul_zero, zero_add]
  have hd : 2*(m:ℝ)+3 ≠ 0 := by positivity
  apply congrArg (fun c : ℝ => c * tensorPairing b (T.curryLeft A) U)
  field_simp [hd] <;> ring

/-- No other target rank receives a contribution from this positive-rank mode. -/
theorem acceleration_other_mode_test {j : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (A : V) (T : RestSpaceForm V (m+1)) (U : RestSpaceForm V j)
    (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U)
    (hu : m+2 ≠ j) (hl : m ≠ j) (a d : ℝ) :
    skyModeTest U (accelerationSkyTerm A T a d) = 0 := by
  simp only [acceleration_test_expansion b m A T U hT a d,
    sky_mode_test_distinct_ranks b (accelerationRaised b A T) U hu
      (tensor_pstf_in_idempotent b _) hU,
    sky_mode_test_distinct_ranks b (T.curryLeft A) U hl (pstf_curry_left_fixed b T hT A) hU,
    mul_zero, zero_add]

/-- Table I row 1, with the LHS redshift, aberration and combined tests. -/
theorem acceleration_raised_hierarchy_row (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (A : V) (T : RestSpaceForm V (m+1)) (U : RestSpaceForm V (m+2))
    (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U) :
    let l := (m : ℝ) + 2
    let p := tensorPairing b (accelerationRaised b A T) U
    skyModeTest U (accelerationSkyTerm A T 4 0) = 4*p ∧
    skyModeTest U (accelerationSkyTerm A T 0 (-1)) = (l-1)*p ∧
    skyModeTest U (accelerationSkyTerm A T 4 (-1)) = (l+3)*p := by
  simp only [acceleration_raised_mode_test b m A T U hT hU]
  exact ⟨by ring, by ring, by ring⟩

/-- Table I row 2, with its negative aberration contribution. -/
theorem acceleration_contracted_hierarchy_row (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (A : V) (T : RestSpaceForm V (m+1)) (U : RestSpaceForm V m)
    (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U) :
    let l := (m : ℝ)
    let p := tensorPairing b (T.curryLeft A) U
    skyModeTest U (accelerationSkyTerm A T 4 0) = (4*(l+1)/(2*l+3))*p ∧
    skyModeTest U (accelerationSkyTerm A T 0 (-1)) = (-((l+1)*(l+2))/(2*l+3))*p ∧
    skyModeTest U (accelerationSkyTerm A T 4 (-1)) = (-((l+1)*(l-2))/(2*l+3))*p := by
  simp only [acceleration_contracted_mode_test b m A T U hT hU]
  exact ⟨by ring, by ring, by ring⟩

end CMBLean
