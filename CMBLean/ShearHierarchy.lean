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

private theorem mixed_fixed {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V) (S : V →L[ℝ] V)
    (T : RestSpaceForm V (n+1)) : tensorPSTFIn b (shearMixed b S T) = shearMixed b S T := by
  rw [shear_mixed_eq_pstf]
  exact tensor_pstf_in_idempotent b _

private theorem double_fixed {m : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V) (S : V →L[ℝ] V)
    (T : RestSpaceForm V (m+2)) (hT : tensorPSTFIn b T = T) :
    tensorPSTFIn b (shearDouble b S T) = shearDouble b S T := by
  simp only [shearDouble, map_sum, pstf_curry_left_fixed b _ (pstf_curry_left_fixed b T hT _) _]

private theorem test_same {j : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V) (A U : RestSpaceForm V j)
    (hA : tensorPSTFIn b A = A) (hU : tensorPSTFIn b U = U) :
    skyModeTest U (diagonal A) = tensorPairing b A U := by
  unfold skyModeTest
  rw [sphere_stf_pairing_eq b j A U hA hU]
  field_simp [(sky_delta_pos j).ne']

private theorem test_other {i j : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (A : RestSpaceForm V i) (U : RestSpaceForm V j) (h : i ≠ j)
    (hA : tensorPSTFIn b A = A) (hU : tensorPSTFIn b U = U) :
    skyModeTest U (diagonal A) = 0 := by
  unfold skyModeTest
  have hz : (∫ e : sphere (0 : V) 1, diagonal A e.val * diagonal U e.val ∂sphereArea V) = 0 := by
    rcases lt_or_gt_of_ne h with hlt | hgt
    · exact sphere_stf_orthogonality_lt b i j hlt A U hA hU
    · simpa only [mul_comm] using sphere_stf_orthogonality_lt b j i hgt U A hU hA
  rw [hz, zero_div]

/-- All three ranks in the shear sky, integrated against a common test tensor. -/
private theorem shear_test_expansion {j : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2))
    (U : RestSpaceForm V j) (hσ : tensorPSTFIn b σ = σ) (hT : tensorPSTFIn b T = T)
    (a d : ℝ) :
    let n := (m : ℝ) + 2
    let ct := a - d*n
    let S := shearEndomorphism b σ
    skyModeTest U (shearSkyTerm b σ T a d) =
      ct * skyModeTest U (diagonal (tensorPSTFIn b (shearSymProduct b σ T))) +
      (ct * (2*n/(2*(m:ℝ)+7)) + d*n) * skyModeTest U (diagonal (shearMixed b S T)) +
      (ct * (n*((m:ℝ)+1)/((2*(m:ℝ)+5)*(2*(m:ℝ)+3))) +
        d*n*(((m:ℝ)+1)/(2*(m:ℝ)+3))) * skyModeTest U (diagonal (shearDouble b S T)) := by
  let S := shearEndomorphism b σ
  let top := tensorPSTFIn b (shearSymProduct b σ T)
  let mid := shearMixed b S T
  let low := shearDouble b S T
  let n : ℝ := (m : ℝ) + 2
  let ct := a - d*n
  let cm := ct * (2*n/(2*(m:ℝ)+7)) + d*n
  let cl := ct * (n*((m:ℝ)+1)/((2*(m:ℝ)+5)*(2*(m:ℝ)+3))) +
    d*n*(((m:ℝ)+1)/(2*(m:ℝ)+3))
  change skyModeTest U (shearSkyTerm b σ T a d) =
    ct * skyModeTest U (diagonal top) + cm * skyModeTest U (diagonal mid) +
      cl * skyModeTest U (diagonal low)
  have ht : tensorPSTFIn b top = top := tensor_pstf_in_idempotent b _
  have hm : tensorPSTFIn b mid = mid := mixed_fixed b S T
  have hl : tensorPSTFIn b low = low := double_fixed b S T hT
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
  ring

/-- The rank-(m+4) test of shear acting on rank m+2. The common tensor is
the independently constructed STF projection of the symmetric product. -/
theorem shear_top_mode_test (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2)) (U : RestSpaceForm V (m+4))
    (hσ : tensorPSTFIn b σ = σ) (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U)
    (a d : ℝ) :
    skyModeTest U (shearSkyTerm b σ T a d) =
      (a - d * ((m : ℝ)+2)) * tensorPairing b (tensorPSTFIn b (shearSymProduct b σ T)) U := by
  simp only [shear_test_expansion b m σ T U hσ hT a d,
    test_same b (tensorPSTFIn b (shearSymProduct b σ T)) U (tensor_pstf_in_idempotent b _) hU,
    test_other b (shearMixed b (shearEndomorphism b σ) T) U (by omega) (mixed_fixed b _ T) hU,
    test_other b (shearDouble b (shearEndomorphism b σ) T) U (by omega) (double_fixed b _ T hT) hU,
    mul_zero, add_zero, zero_add]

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

/-- Normalized projection onto the double contraction, for arbitrary redshift
and screened-angular weights and target rank m. -/
theorem shear_double_mode_test (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2)) (U : RestSpaceForm V m)
    (hσ : tensorPSTFIn b σ = σ) (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U)
    (a d : ℝ) :
    let l := (m : ℝ)
    let c₂ := (l+1)*(l+2)/((2*l+3)*(2*l+5))
    skyModeTest U (shearSkyTerm b σ T a d) =
      ((a + (l+3)*d)*c₂) * tensorPairing b (shearDouble b (shearEndomorphism b σ) T) U := by
  simp only [shear_test_expansion b m σ T U hσ hT a d,
    test_other b (tensorPSTFIn b (shearSymProduct b σ T)) U (by omega) (tensor_pstf_in_idempotent b _) hU,
    test_other b (shearMixed b (shearEndomorphism b σ) T) U (by omega) (mixed_fixed b _ T) hU,
    test_same b (shearDouble b (shearEndomorphism b σ) T) U (double_fixed b _ T hT) hU,
    mul_zero, add_zero, zero_add]
  have h₁ : 2*(m:ℝ)+3 ≠ 0 := by positivity
  have h₂ : 2*(m:ℝ)+5 ≠ 0 := by positivity
  field_simp [h₁, h₂] <;> ring

/-- Normalized projection onto the mixed PSTF contraction, at rank l=m+2. -/
theorem shear_mixed_mode_test (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2)) (U : RestSpaceForm V (m+2))
    (hσ : tensorPSTFIn b σ = σ) (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U)
    (a d : ℝ) :
    let l := (m : ℝ) + 2
    skyModeTest U (shearSkyTerm b σ T a d) =
      ((2*a+3*d)*l/(2*l+3)) * tensorPairing b (shearMixed b (shearEndomorphism b σ) T) U := by
  simp only [shear_test_expansion b m σ T U hσ hT a d,
    test_other b (tensorPSTFIn b (shearSymProduct b σ T)) U (by omega) (tensor_pstf_in_idempotent b _) hU,
    test_same b (shearMixed b (shearEndomorphism b σ) T) U (mixed_fixed b _ T) hU,
    test_other b (shearDouble b (shearEndomorphism b σ) T) U (by omega) (double_fixed b _ T hT) hU,
    mul_zero, add_zero, zero_add]
  have h₁ : 2*(m:ℝ)+7 ≠ 0 := by positivity
  have h₂ : 2*((m:ℝ)+2)+3 ≠ 0 := by positivity
  field_simp [h₁, h₂] <;> ring

/-- Table I row 4, with separate redshift and aberration contributions on the LHS. -/
theorem shear_double_hierarchy_row (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2)) (U : RestSpaceForm V m)
    (hσ : tensorPSTFIn b σ = σ) (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U) :
    let l := (m : ℝ)
    let c₂ := (l+1)*(l+2)/((2*l+3)*(2*l+5))
    let p := tensorPairing b (shearDouble b (shearEndomorphism b σ) T) U
    skyModeTest U (shearSkyTerm b σ T 4 0) = (4*c₂)*p ∧
    skyModeTest U (shearSkyTerm b σ T 0 (-1)) = (-(l+3)*c₂)*p ∧
    skyModeTest U (shearSkyTerm b σ T 4 (-1)) = (-(l-1)*c₂)*p := by
  simp only [shear_double_mode_test b m σ T U hσ hT hU]
  exact ⟨by ring, by ring, by ring⟩

/-- Table I row 5, with separate redshift and aberration contributions on the LHS. -/
theorem shear_mixed_hierarchy_row (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2)) (U : RestSpaceForm V (m+2))
    (hσ : tensorPSTFIn b σ = σ) (hT : tensorPSTFIn b T = T) (hU : tensorPSTFIn b U = U) :
    let l := (m : ℝ) + 2
    let p := tensorPairing b (shearMixed b (shearEndomorphism b σ) T) U
    skyModeTest U (shearSkyTerm b σ T 4 0) = (8*l/(2*l+3))*p ∧
    skyModeTest U (shearSkyTerm b σ T 0 (-1)) = (-3*l/(2*l+3))*p ∧
    skyModeTest U (shearSkyTerm b σ T 4 (-1)) = (5*l/(2*l+3))*p := by
  simp only [shear_mixed_mode_test b m σ T U hσ hT hU]
  exact ⟨by ring, by ring, by ring⟩

end CMBLean
