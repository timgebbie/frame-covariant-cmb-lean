import CMBLean.BrightnessLiouville
import CMBLean.ProjectorTrace
import Mathlib.Analysis.SpecificLimits.RCLike

noncomputable section
namespace CMBLean
open MeasureTheory Metric Filter
open scoped Topology

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The shear summands of (20) with its right-hand signs, separated from the other
kinematic and collision terms. L is the angular differential at the event. -/
theorem brightness_shear_source_split {M : Type*} [NormedAddCommGroup M] [NormedSpace ℝ M]
    [Fact (Module.finrank ℝ V = 3)] {g : M →L[ℝ] M →L[ℝ] ℝ} {u : M}
    {k : ThreadingGradient g u} (r : PhotonRestData k V) (e : M) (L : V →L[ℝ] ℝ)
    (value collision : ℝ) :
    let v := r.project e
    let R := shearEndomorphism r.basis (rotationTwoForm r.orientation r.vorticity);
    -4 * (k.expansion / 3 + g e k.acceleration + k.shear e e) * value +
        L (screen v (photonDeflection r v)) + collision =
      (-4 * (k.expansion / 3 + g e k.acceleration) * value +
        L (screen v (r.project k.acceleration + R v)) + collision) +
      (-4 * diagonal r.shear v * value + L (screen v (shearEndomorphism r.basis r.shear v))) := by
  have hs : k.shear e e = diagonal r.shear (r.project e) := by
    rw [r.shear_components, ← shear_endomorphism_inner r.basis, shear_endomorphism_diagonal]
  dsimp only
  rw [hs]
  simp only [photonDeflection, screen, inner_add_right, add_smul, map_add, map_sub,
    map_smul, smul_eq_mul]
  ring

/-- Angular contribution from one incoming brightness mode. The two weights
permit separate redshift and aberration tests as well as their signed sum. -/
def shearSkyTerm {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V n) (a d : ℝ) (e : V) : ℝ :=
  a * (diagonal σ e * diagonal T e) +
    d * (fderiv ℝ (diagonal T) e) (screen e (shearEndomorphism b σ e))

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

/-- Test a sky against a rank-l tensor with the manuscript's sphere normalisation. -/
def skyModeTest {l : ℕ} (U : RestSpaceForm V l) (f : V → ℝ) : ℝ :=
  (∫ e : sphere (0 : V) 1, f e.val * diagonal U e.val ∂sphereArea V) / skyDelta l

private theorem mode_product_integrable {i j : ℕ} (A : RestSpaceForm V i) (U : RestSpaceForm V j) :
    Integrable (fun e : sphere (0 : V) 1 => diagonal A e.val * diagonal U e.val) (sphereArea V) := by
  have continuousMode {n : ℕ} (S : RestSpaceForm V n) : Continuous (diagonal S) :=
    continuous_iff_continuousAt.mpr fun x => (diagonal_hasFDerivAt S x).continuousAt
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  exact (((continuousMode A).comp continuous_subtype_val).mul
    ((continuousMode U).comp continuous_subtype_val)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)

/-- The rank-(m+4) test of shear acting on rank m+2. The common tensor is
the independently constructed STF projection of the symmetric product. -/
theorem shear_top_mode_test (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2)) (U : RestSpaceForm V (m+4))
    (hσ : tensorPSTFIn b σ = σ) (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U)
    (a d : ℝ) :
    skyModeTest U (shearSkyTerm b σ T a d) =
      (a - d * ((m : ℝ)+2)) * tensorPairing b (tensorPSTFIn b (shearSymProduct b σ T)) U := by
  let S := shearEndomorphism b σ
  let top := tensorPSTFIn b (shearSymProduct b σ T)
  let mid := shearMixed b S T
  let low := shearDouble b S T
  let n : ℝ := (m : ℝ) + 2
  let ct := a - d*n
  let cm := ct * (2*n/(2*(m:ℝ)+7)) + d*n
  let cl := ct * (n*((m:ℝ)+1)/((2*(m:ℝ)+5)*(2*(m:ℝ)+3))) +
    d*n*(((m:ℝ)+1)/(2*(m:ℝ)+3))
  have ht : tensorPSTFIn b top = top := tensor_pstf_in_idempotent b _
  have hm : tensorPSTFIn b mid = mid := by
    dsimp only [mid]
    rw [shear_mixed_eq_pstf]
    exact tensor_pstf_in_idempotent b _
  have hl : tensorPSTFIn b low = low := by
    simp only [low, shearDouble, map_sum, pstf_curry_left_fixed b _ (pstf_curry_left_fixed b T hT _) _]
  let productMode := fun {j : ℕ} (A : RestSpaceForm V j) (e : sphere (0 : V) 1) =>
    diagonal A e.val * diagonal U e.val
  have point (e : sphere (0 : V) 1) :
      shearSkyTerm b σ T a d e.val * diagonal U e.val =
      ct * productMode top e + cm * productMode mid e + cl * productMode low e := by
    have he : inner (𝕜 := ℝ) e.val e.val = 1 := by
      rw [real_inner_self_eq_norm_sq, show ‖e.val‖ = 1 from
        (by simpa only [mem_sphere, dist_zero_right] using e.property), one_pow]
    have hlong := shear_longitudinal_reduction b m σ T hσ hT e.val he
    have hins := shear_tensor_transverse b m σ T hT e.val he
    have hder := pstf_sky_screen_derivative (n := m+1) b T hT e.val (S e.val)
    rw [shear_endomorphism_diagonal, hins] at hder
    simp only [nsmul_eq_mul, Nat.cast_add, Nat.cast_one] at hder
    rw [angular_pstf_pairing b T hT] at hder hlong
    rw [angular_pstf_pairing b top ht, angular_pstf_pairing b mid hm,
      angular_pstf_pairing b low hl] at hlong
    rw [angular_pstf_pairing b mid hm, angular_pstf_pairing b low hl] at hder
    unfold shearSkyTerm
    rw [hder]
    dsimp only [productMode, cm, cl, ct, n]
    linear_combination (a - d * ((m : ℝ)+2)) * diagonal U e.val * hlong
  have it := (mode_product_integrable top U).const_mul ct
  have im := (mode_product_integrable mid U).const_mul cm
  have il := (mode_product_integrable low U).const_mul cl
  have itm : Integrable (fun e => ct * productMode top e + cm * productMode mid e) (sphereArea V) := it.add im
  unfold skyModeTest
  rw [integral_congr_ae (Filter.Eventually.of_forall point), integral_add itm il,
    integral_add it im]
  simp only [integral_const_mul, productMode]
  rw [sphere_stf_pairing_eq b (m+4) top U ht hU,
    sphere_stf_orthogonality_lt b (m+2) (m+4) (by omega) mid U hm hU,
    sphere_stf_orthogonality_lt b m (m+4) (by omega) low U hl hU]
  change (ct * (skyDelta (m+4) * tensorPairing b top U) + cm * 0 + cl * 0) /
      skyDelta (m+4) = ct * tensorPairing b top U
  field_simp [(sky_delta_pos (m+4)).ne'] <;> ring

/-- Table I row 3 and its transposition, for every target l=m+4. -/
theorem shear_top_hierarchy_sign (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2)) (U : RestSpaceForm V (m+4))
    (hσ : tensorPSTFIn b σ = σ) (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U) :
    let l : ℝ := (m : ℝ) + 4
    let pairing := tensorPairing b (tensorPSTFIn b (shearSymProduct b σ T)) U
    skyModeTest U (shearSkyTerm b σ T 4 (-1)) = (l+2) * pairing ∧
    skyModeTest U (shearSkyTerm b σ T (-4) 1) = -(l+2) * pairing := by
  dsimp only
  rw [shear_top_mode_test b m σ T U hσ hT hU, shear_top_mode_test b m σ T U hσ hT hU]
  constructor <;> ring

/-- The signed RHS coefficient of (22), divided by the target rank. -/
theorem shear_top_rhs_limit :
    Tendsto (fun l : ℕ => -((l : ℝ)+2)/(l : ℝ)) atTop (𝓝 (-1 : ℝ)) := by
  have h := RCLike.tendsto_add_mul_div_add_mul_atTop_nhds (2 : ℝ) 0 1 (d := 1) (by norm_num)
  convert h.neg using 1
  · funext l
    simp only [one_mul, zero_add, neg_div]
    ring
  · norm_num

end CMBLean
