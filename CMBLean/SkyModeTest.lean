import CMBLean.ProjectorTrace

noncomputable section
namespace CMBLean
open MeasureTheory Metric

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

/-- Test a sky against a rank-l tensor with the manuscript's sphere normalisation. -/
def skyModeTest {l : ℕ} (U : RestSpaceForm V l) (f : V → ℝ) : ℝ :=
  (∫ e : sphere (0 : V) 1, f e.val * diagonal U e.val ∂sphereArea V) / skyDelta l

theorem sky_mode_product_integrable {i j : ℕ} (A : RestSpaceForm V i) (U : RestSpaceForm V j) :
    Integrable (fun e : sphere (0 : V) 1 => diagonal A e.val * diagonal U e.val) (sphereArea V) := by
  have continuousMode {n : ℕ} (S : RestSpaceForm V n) : Continuous (diagonal S) :=
    continuous_iff_continuousAt.mpr fun x => (diagonal_hasFDerivAt S x).continuousAt
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  exact (((continuousMode A).comp continuous_subtype_val).mul
    ((continuousMode U).comp continuous_subtype_val)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)

theorem sky_mode_test_same_rank {j : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V) (A U : RestSpaceForm V j)
    (hA : tensorPSTFIn b A = A) (hU : tensorPSTFIn b U = U) :
    skyModeTest U (diagonal A) = tensorPairing b A U := by
  unfold skyModeTest
  rw [sphere_stf_pairing_eq b j A U hA hU]
  field_simp [(sky_delta_pos j).ne']

theorem sky_mode_test_distinct_ranks {i j : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (A : RestSpaceForm V i) (U : RestSpaceForm V j) (h : i ≠ j)
    (hA : tensorPSTFIn b A = A) (hU : tensorPSTFIn b U = U) :
    skyModeTest U (diagonal A) = 0 := by
  unfold skyModeTest
  have hz : (∫ e : sphere (0 : V) 1, diagonal A e.val * diagonal U e.val ∂sphereArea V) = 0 := by
    rcases lt_or_gt_of_ne h with hlt | hgt
    · exact sphere_stf_orthogonality_lt b i j hlt A U hA hU
    · simpa only [mul_comm] using sphere_stf_orthogonality_lt b j i hgt U A hU hA
  rw [hz, zero_div]

end CMBLean
