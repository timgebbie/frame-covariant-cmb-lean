import CMBLean.AccelerationHierarchy
import CMBLean.ShearHierarchy
import CMBLean.RotationHierarchy

noncomputable section
namespace CMBLean
open Filter Topology

/-- Table I, in manuscript order. The two rank-preserving channels share the input mode. -/
inductive HierarchyChannel where
  | accelerationRaised | accelerationContracted | shearRaised
  | shearContracted | shearMixed | rotation

namespace HierarchyChannel

def redshift (l : ℝ) : HierarchyChannel → ℝ
  | .accelerationRaised | .shearRaised => 4
  | .accelerationContracted => 4*(l+1)/(2*l+3)
  | .shearContracted => 4*((l+1)*(l+2)/((2*l+3)*(2*l+5)))
  | .shearMixed => 8*l/(2*l+3)
  | .rotation => 0

def aberration (l : ℝ) : HierarchyChannel → ℝ
  | .accelerationRaised => l-1
  | .accelerationContracted => -((l+1)*(l+2))/(2*l+3)
  | .shearRaised => l-2
  | .shearContracted => -(l+3)*((l+1)*(l+2)/((2*l+3)*(2*l+5)))
  | .shearMixed => -3*l/(2*l+3)
  | .rotation => -l

def lhs (l : ℝ) : HierarchyChannel → ℝ
  | .accelerationRaised => l+3
  | .accelerationContracted => -((l+1)*(l-2))/(2*l+3)
  | .shearRaised => l+2
  | .shearContracted => -(l-1)*((l+1)*(l+2)/((2*l+3)*(2*l+5)))
  | .shearMixed => 5*l/(2*l+3)
  | .rotation => -l

def slope : HierarchyChannel → ℝ
  | .accelerationRaised | .shearRaised => 1
  | .accelerationContracted => -(1/2)
  | .shearContracted => -(1/4)
  | .shearMixed => 0
  | .rotation => -1

end HierarchyChannel

/-- Test the redshift, screened angular derivative and combined left-hand source separately. -/
def tableIProjection (row : HierarchyChannel) (l pairing : ℝ) (test : ℝ → ℝ → ℝ) : Prop :=
  test 4 0 = row.redshift l * pairing ∧
  test 0 (-1) = row.aberration l * pairing ∧
  test 4 (-1) = row.lhs l * pairing

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
variable [Fact (Module.finrank ℝ V = 3)] [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

/-- Every target rank at least four has the form m+4. All six projections use the
same normalized sphere test U, basis, shear, vorticity and acceleration. -/
theorem hierarchy_coefficient_table (o : Orientation ℝ V (Fin 3)) (b : OrthonormalBasis (Fin 3) ℝ V)
    (m : ℕ) (A ω : V) (σ : RestSpaceForm V 2) (hσ : tensorPSTFIn b σ = σ)
    (Tm2 : RestSpaceForm V (m+2)) (Tm1 : RestSpaceForm V (m+3))
    (T0 U : RestSpaceForm V (m+4)) (Tp1 : RestSpaceForm V (m+5)) (Tp2 : RestSpaceForm V (m+6))
    (hm2 : tensorPSTFIn b Tm2 = Tm2) (hm1 : tensorPSTFIn b Tm1 = Tm1)
    (h0 : tensorPSTFIn b T0 = T0) (hU : tensorPSTFIn b U = U)
    (hp1 : tensorPSTFIn b Tp1 = Tp1) (hp2 : tensorPSTFIn b Tp2 = Tp2) :
    let l := (m : ℝ)+4
    let S := shearEndomorphism b σ
    tableIProjection .accelerationRaised l (tensorPairing b (accelerationRaised b A Tm1) U)
      (fun a d => skyModeTest U (accelerationSkyTerm A Tm1 a d)) ∧
    tableIProjection .accelerationContracted l (tensorPairing b (Tp1.curryLeft A) U)
      (fun a d => skyModeTest U (accelerationSkyTerm A Tp1 a d)) ∧
    tableIProjection .shearRaised l (tensorPairing b (tensorPSTFIn b (shearSymProduct b σ Tm2)) U)
      (fun a d => skyModeTest U (shearSkyTerm b σ Tm2 a d)) ∧
    tableIProjection .shearContracted l (tensorPairing b (shearDouble b S Tp2) U)
      (fun a d => skyModeTest U (shearSkyTerm b σ Tp2 a d)) ∧
    tableIProjection .shearMixed l (tensorPairing b (shearMixed b S T0) U)
      (fun a d => skyModeTest U (shearSkyTerm b σ T0 a d)) ∧
    tableIProjection .rotation l (tensorPairing b (rotationCoefficient o b ω T0) U)
      (fun a d => skyModeTest U (rotationSkyTerm o b ω T0 a d)) := by
  dsimp only [tableIProjection, HierarchyChannel.redshift, HierarchyChannel.aberration, HierarchyChannel.lhs]
  have shift : ((m+2 : ℕ) : ℝ)+2 = (m:ℝ)+4 := by push_cast; ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simpa only [shift] using acceleration_raised_hierarchy_row b (m+2) A Tm1 U hm1 hU
  · simpa only [Nat.cast_add, Nat.cast_ofNat] using acceleration_contracted_hierarchy_row b (m+4) A Tp1 U hp1 hU
  · simp only [shear_top_mode_test b m σ Tm2 U hσ hm2 hU]
    exact ⟨by ring, by ring, by ring⟩
  · simpa only [Nat.cast_add, Nat.cast_ofNat] using shear_double_hierarchy_row b (m+4) σ Tp2 U hσ hp2 hU
  · simpa only [shift] using shear_mixed_hierarchy_row b (m+2) σ T0 U hσ h0 hU
  · simpa only [shift, zero_mul] using rotation_hierarchy_row o b (m+2) ω T0 U h0 hU

/-- The individual and combined contraction denominators are positive at all natural ranks. -/
theorem hierarchy_denominators_pos (n : ℕ) :
    0 < 2*(n:ℝ)+3 ∧ 0 < 2*(n:ℝ)+5 ∧ 0 < (2*(n:ℝ)+3)*(2*(n:ℝ)+5) := by
  exact ⟨by positivity, by positivity, by positivity⟩

/-- The common rank-independent bound 4 is attained by both raised channels. -/
theorem hierarchy_redshift_bounds (n : ℕ) (row : HierarchyChannel) :
    0 ≤ row.redshift (n:ℝ) ∧ row.redshift (n:ℝ) ≤ 4 := by
  have hd := hierarchy_denominators_pos n
  cases row <;> simp only [HierarchyChannel.redshift]
  · norm_num
  · exact ⟨by positivity, (div_le_iff₀ hd.1).2 (by linarith [Nat.cast_nonneg (α := ℝ) n])⟩
  · norm_num
  · constructor
    · positivity
    · have h : ((n:ℝ)+1)*((n:ℝ)+2) / ((2*(n:ℝ)+3)*(2*(n:ℝ)+5)) ≤ 1 := by
        apply (div_le_iff₀ hd.2.2).2
        nlinarith [sq_nonneg (n:ℝ), Nat.cast_nonneg (α := ℝ) n]
      linarith
  · exact ⟨by positivity, (div_le_iff₀ hd.1).2 (by linarith)⟩
  · norm_num

/-- All six signed LHS slopes, in the natural-rank limit of Table I. -/
theorem hierarchy_signed_limits (row : HierarchyChannel) :
    Tendsto (fun n : ℕ => row.lhs (n:ℝ)/(n:ℝ)) atTop (𝓝 row.slope) := by
  have ratio (a b c d : ℝ) (hd : d ≠ 0) :
      Tendsto (fun n : ℕ => (a+c*(n:ℝ))/(b+d*(n:ℝ))) atTop (𝓝 (c/d)) :=
    RCLike.tendsto_add_mul_div_add_mul_atTop_nhds a b c hd
  cases row <;> simp only [HierarchyChannel.lhs, HierarchyChannel.slope]
  · convert ratio 3 0 1 1 (by norm_num) using 1 <;> first | funext n; ring | norm_num
  · convert ((ratio 1 3 1 2 (by norm_num)).mul (ratio (-2) 0 1 1 (by norm_num))).neg using 1
    · funext n
      simp only [div_eq_mul_inv, mul_inv_rev]
      ring
    · norm_num
  · convert ratio 2 0 1 1 (by norm_num) using 1 <;> first | funext n; ring | norm_num
  · convert (((ratio (-1) 0 1 1 (by norm_num)).mul (ratio 1 3 1 2 (by norm_num))).mul
        (ratio 2 5 1 2 (by norm_num))).neg using 1
    · funext n
      simp only [div_eq_mul_inv, mul_inv_rev]
      ring
    · norm_num
  · convert (ratio 5 3 0 2 (by norm_num)).mul (ratio 0 0 1 1 (by norm_num)) using 1
    · funext n
      simp only [div_eq_mul_inv, mul_inv_rev]
      ring
    · norm_num
  · convert ratio 0 0 (-1) 1 (by norm_num) using 1 <;> first | funext n; ring | norm_num

end CMBLean
