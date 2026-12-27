import CMBLean.DensitySource
import CMBLean.FiniteVelocity
import CMBLean.HierarchyTable

/-! Paper 1 v5 Eqs. (16) and (40). Work at one event. The supplied
boosted, unpolarised intensity source per unit forward optical depth is
D⁻³ B' + D⁻⁵ Q'(W,W)/10 - D (B+P), with D = E'/E and W = D e'.
P is the incident anisotropy. The expansion bounds below are inputs. -/

noncomputable section
namespace CMBLean
open MeasureTheory Metric Filter
open scoped Topology

/-- d = v·e, s = |v|², q = Q'(e,e), z = Q'(v,e).
Keep all isotropic terms through second order in speed. -/
def collisionLow (B G s d q z : ℝ) : ℝ :=
  (G*(1-3*s/2)-s*B/2) + (3*G+B)*d + (6*G)*(d*d) +
    (1/10)*q + (1/2)*(d*q) + (-(1/5))*z

/-- Expand the angular gain and loss before testing any rank. The four
residuals measure the errors in D, D⁻³, D⁻⁵ and Q'(W,W), respectively. -/
theorem collision_boost_split (B G P s d q z D D3 D5 W a b c f : ℝ)
    (h : D = 1-d+s/2+a) (h3 : D3 = 1+3*d+6*d^2-3*s/2+b)
    (h5 : D5 = 1+5*d+c) (hw : W = q-2*z+f) :
    D3*G+D5*W/10-D*(B+P) - (collisionLow B G s d q z + (-1)*(B+P) + d*P) =
      b*G + (c*q-2*((D5-1)*z)+D5*f)/10 - a*(B+P) - (s*P)/2 := by
  rw [h, h3, h5, hw]
  unfold collisionLow
  ring

/-- X controls the cubic speed errors, Y the anisotropy times speed
squared errors. No smallness follows from the Doppler symbol alone. -/
theorem collision_boost_error (B G P s q z D5 a b c f X Y : ℝ)
    (hb : |b*G| ≤ X) (ha : |a*(B+P)| ≤ X)
    (hc : |c*q| ≤ Y) (hz : |(D5-1)*z| ≤ Y) (hf : |D5*f| ≤ Y) (hp : |s*P| ≤ Y) :
    |b*G + (c*q-2*((D5-1)*z)+D5*f)/10 - a*(B+P) - (s*P)/2| ≤ 2*X+9*Y/10 := by
  rw [abs_le] at hb ha hc hz hf hp ⊢
  constructor <;> linarith

/-- A bound on the two contracted inputs separately suffices. -/
theorem collision_velocity_bound (l : ℕ) {x y M N : ℝ} (hx : |x| ≤ M) (hy : |y| ≤ N) :
    |x + velocityUpperWeight l * y| ≤ M + N/2 := by
  refine (abs_add_le _ _).trans (add_le_add hx ?_)
  rw [abs_mul, abs_of_pos (velocity_upper_deficit l).1]
  calc
    _ ≤ (1/2)*N := mul_le_mul (velocity_upper_deficit l).2.1.le hy (abs_nonneg _) (by norm_num)
    _ = _ := by ring

/-- First-order brightness conversion for each input before multiplication
by a velocity component. The rate may be included in u and v. -/
theorem collision_temperature_error (l : ℕ) {B : ℝ} (hB : 0 < B)
    (p q x y u v K L ε : ℝ) (hu : |u| ≤ K*ε) (hv : |v| ≤ K*ε)
    (hp : |p/(4*B)-x| ≤ L*ε^2) (hq : |q/(4*B)-y| ≤ L*ε^2) :
    |(u*p + velocityUpperWeight l*(v*q))/(4*B) -
      (u*x + velocityUpperWeight l*(v*y))| ≤ 3*K*L*ε^3/2 := by
  have he := collision_velocity_bound l (brightness_product_error hu hp)
    (brightness_product_error hv hq)
  rw [show (u*p + velocityUpperWeight l*(v*q))/(4*B) -
      (u*x + velocityUpperWeight l*(v*y)) =
      u*(p/(4*B)-x) + velocityUpperWeight l*(v*(q/(4*B)-y)) by
        field_simp [hB.ne'] <;> ring]
  exact he.trans (le_of_eq (by ring))

/-- Scaling velocity and both anisotropies together gives zero first variation. -/
theorem collision_isotropic_variation (l : ℕ) (r u v x y : ℝ) :
    HasDerivAt (fun t : ℝ => r*((t*u)*(t*x) + velocityUpperWeight l*((t*v)*(t*y)))) 0 0 := by
  have h := hasDerivAt_id' (0 : ℝ)
  simpa using (((h.mul_const u).mul (h.mul_const x)).add
    (((h.mul_const v).mul (h.mul_const y)).const_mul (velocityUpperWeight l))).const_mul r

/-- Compare the explicit collision RHS with every signed gravitational LHS
coefficient. Uniform bounds are on the rate-weighted contractions. -/
theorem collision_signed_comparison (row : HierarchyChannel) (x y : ℕ → ℝ) (M N : ℝ)
    (hx : ∀ n ≥ 4, |x n| ≤ M) (hy : ∀ n ≥ 4, |y n| ≤ N) :
    Tendsto (fun n : ℕ => (x n + velocityUpperWeight n * y n)/(n:ℝ)) atTop (𝓝 0) ∧
    Tendsto (fun n : ℕ => row.lhs (n:ℝ)/(n:ℝ)) atTop (𝓝 row.slope) := by
  refine ⟨?_, hierarchy_signed_limits row⟩
  refine tendsto_bdd_div_atTop_nhds_zero (b := -(M+N/2)) (B := M+N/2) ?_ ?_
    tendsto_natCast_atTop_atTop
  · filter_upwards [eventually_ge_atTop 4] with n hn
    exact (abs_le.mp (collision_velocity_bound n (hx n hn) (hy n hn))).1
  · filter_upwards [eventually_ge_atTop 4] with n hn
    exact (abs_le.mp (collision_velocity_bound n (hx n hn) (hy n hn))).2

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

omit [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V] in
private theorem cr_diag {l : ℕ} (U : RestSpaceForm V l) : Continuous (diagonal U) :=
  continuous_iff_continuousAt.mpr fun e => (diagonal_hasFDerivAt U e).continuousAt

private theorem cr_int {l : ℕ} (U : RestSpaceForm V l) {f : V → ℝ} (h : Continuous f) :
    Integrable (fun e : sphere (0 : V) 1 => f e.val * diagonal U e.val) (sphereArea V) := by
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  exact ((h.comp continuous_subtype_val).mul
    ((cr_diag U).comp continuous_subtype_val)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)

private theorem cr_add {l : ℕ} (U : RestSpaceForm V l) {f g : V → ℝ}
    (hf : Continuous f) (hg : Continuous g) :
    skyModeTest U (fun e => f e + g e) = skyModeTest U f + skyModeTest U g := by
  simp only [skyModeTest, add_mul]
  rw [integral_add (cr_int U hf) (cr_int U hg), add_div]

private theorem cr_scale {l : ℕ} (U : RestSpaceForm V l) (a : ℝ) (f : V → ℝ) :
    skyModeTest U (fun e => a * f e) = a * skyModeTest U f := by
  unfold skyModeTest
  simp only [mul_assoc a]
  rw [integral_const_mul, mul_div_assoc]

/-- A fixed-test error estimate. The normalisation and test bound may depend on rank. -/
theorem collision_projection_error (b : OrthonormalBasis (Fin 3) ℝ V)
    {l : ℕ} (U : RestSpaceForm V l) (R : V → ℝ) (hr : Continuous R)
    {E M : ℝ} (he : ∀ e : sphere (0 : V) 1, |R e.val| ≤ E)
    (hu : ∀ e : sphere (0 : V) 1, |diagonal U e.val| ≤ M) :
    |skyModeTest U R| ≤ 4*Real.pi*(E*M) / skyDelta l := by
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  have bound (e : sphere (0 : V) 1) : |R e.val * diagonal U e.val| ≤ E*M := by
    rw [abs_mul]
    exact mul_le_mul (he e) (hu e) (abs_nonneg _) ((abs_nonneg _).trans (he e))
  have h := integral_mono (cr_int U hr).abs (integrable_const (E*M)) bound
  rw [sphere_area_integral_const b] at h
  unfold skyModeTest
  rw [abs_div, abs_of_pos (sky_delta_pos l)]
  exact div_le_div_of_nonneg_right (abs_integral_le_integral_abs.trans h) (sky_delta_pos l).le

def collisionLowSky (B G s : ℝ) (v : V) (Q : RestSpaceForm V 2) (e : V) : ℝ :=
  collisionLow B G s (inner (𝕜 := ℝ) v e) (diagonal Q e) (diagonal (Q.curryLeft v) e)

omit [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V] in
private theorem cr_low_cont (B G s : ℝ) (v : V) (Q : RestSpaceForm V 2) :
    Continuous (collisionLowSky B G s v Q) := by
  have hd : Continuous (fun e : V => inner (𝕜 := ℝ) v e) := continuous_const.inner continuous_id
  exact ((((continuous_const.add (continuous_const.mul hd)).add
    (continuous_const.mul (hd.mul hd))).add (continuous_const.mul (cr_diag Q))).add
      (continuous_const.mul (hd.mul (cr_diag Q)))).add (continuous_const.mul (cr_diag (Q.curryLeft v)))

/-- Even the boosted quadrupole gain reaches at most the octupole at this order. -/
theorem collision_low_test (b : OrthonormalBasis (Fin 3) ℝ V)
    (B G s : ℝ) (v : V) (Q : RestSpaceForm V 2) (hQ : tensorPSTFIn b Q = Q)
    (m : ℕ) (U : RestSpaceForm V (m+4)) (hU : tensorPSTFIn b U = U) :
    skyModeTest U (collisionLowSky B G s v Q) = 0 := by
  let d := fun e : V => inner (𝕜 := ℝ) v e
  have hd : Continuous d := continuous_const.inner continuous_id
  have hv : diagonal (velocityDipole v) = d := by
    funext e
    rw [velocityDipole, product_tensor_diagonal]
    simp [d]
  have hV := tensor_pstf_in_low_rank b (by decide : 1 ≤ 1) (velocityDipole v)
  have h1 := sky_mode_test_distinct_ranks b (velocityDipole v) U (by omega) hV hU
  rw [hv] at h1
  have h2 := sky_mode_test_distinct_ranks b Q U (by omega) hQ hU
  have h3 := sky_mode_test_distinct_ranks b (Q.curryLeft v) U
    (by omega : 1 ≠ m+4) (tensor_pstf_in_low_rank b (by decide : 1 ≤ 1) _) hU
  have hmul {n : ℕ} (A : RestSpaceForm V n) :
      accelerationSkyTerm v A 1 0 = fun e => d e * diagonal A e := by
    funext e
    simp only [accelerationSkyTerm, one_mul, zero_mul, add_zero, d]
  have h4 : skyModeTest U (fun e => d e * d e) = 0 := by
    simpa only [hmul, hv] using
      acceleration_other_mode_test b 0 v (velocityDipole v) U hV hU (by omega) (by omega) 1 0
  have h5 : skyModeTest U (fun e => d e * diagonal Q e) = 0 := by
    simpa only [hmul] using
      acceleration_other_mode_test b 1 v Q U hQ hU (by omega) (by omega) 1 0
  have h0 (k : ℝ) : skyModeTest U (fun _ => k) = 0 := by
    unfold skyModeTest
    rw [integral_const_mul, sphere_stf_mean_zero b (by omega) U hU, mul_zero, zero_div]
  let a := G*(1-3*s/2)-s*B/2
  have ca : Continuous (fun _ : V => a) := continuous_const
  have cb : Continuous (fun e => (3*G+B)*d e) := continuous_const.mul hd
  have cc : Continuous (fun e => (6*G)*(d e*d e)) := continuous_const.mul (hd.mul hd)
  have cq : Continuous (fun e => (1/10:ℝ)*diagonal Q e) := continuous_const.mul (cr_diag Q)
  have ct : Continuous (fun e => (1/2:ℝ)*(d e * diagonal Q e)) :=
    continuous_const.mul (hd.mul (cr_diag Q))
  have cz : Continuous (fun e => (-(1/5):ℝ)*diagonal (Q.curryLeft v) e) :=
    continuous_const.mul (cr_diag _)
  change skyModeTest U (fun e => a + (3*G+B)*d e + (6*G)*(d e*d e) +
    (1/10)*diagonal Q e + (1/2)*(d e * diagonal Q e) +
    (-(1/5))*diagonal (Q.curryLeft v) e) = 0
  rw [cr_add U ((((ca.add cb).add cc).add cq).add ct) cz,
    cr_add U (((ca.add cb).add cc).add cq) ct, cr_add U ((ca.add cb).add cc) cq,
    cr_add U (ca.add cb) cc, cr_add U ca cb, h0, cr_scale U _ d,
    cr_scale U _ (fun e => d e*d e), cr_scale U _ (diagonal Q),
    cr_scale U _ (fun e => d e * diagonal Q e), cr_scale U _ (diagonal (Q.curryLeft v)),
    h1, h2, h3, h4, h5]
  ring

/-- Retained intensity RHS at l=m+4. P has finite angular support.
The full incident brightness I = B+P is kept in the ordinary loss term.
The two positive terms come from multiplication, without angular differentiation. -/
theorem collision_rank_projection (b : OrthonormalBasis (Fin 3) ℝ V)
    (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm V (i+1))
    (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i) (c : ℝ) (v : V)
    (B G speedSq r : ℝ) (Q : RestSpaceForm V 2) (hQ : tensorPSTFIn b Q = Q)
    (m : ℕ) (U : RestSpaceForm V (m+4)) (hU : tensorPSTFIn b U = U) :
    let P := finiteTemperatureSky s T c
    let I := fun e => B + P e
    skyModeTest U (fun e => r * (collisionLowSky B G speedSq v Q e +
      (-1)*I e + inner (𝕜 := ℝ) v e * P e)) =
      r * (-skyModeTest U I +
        ((if m+2 ∈ s then tensorPairing b (accelerationRaised b v (T (m+2))) U else 0) +
        (if m+4 ∈ s then velocityUpperWeight (m+4) *
          tensorPairing b ((T (m+4)).curryLeft v) U else 0))) := by
  intro P I
  have hp : Continuous P := continuous_const.add (continuous_finset_sum s fun i _ => cr_diag (T i))
  have hi : Continuous I := continuous_const.add hp
  have hl := cr_low_cont B G speedSq v Q
  have hn : Continuous (fun e => (-1)*I e) := continuous_const.mul hi
  have hd : Continuous (fun e => inner (𝕜 := ℝ) v e * P e) :=
    (continuous_const.inner continuous_id).mul hp
  rw [cr_scale, cr_add U (hl.add hn) hd, cr_add U hl hn, cr_scale U (-1) I,
    collision_low_test b B G speedSq v Q hQ m U hU, zero_add, neg_one_mul]
  dsimp only [P]
  rw [finite_velocity_product b s T hT c v m U hU]

end CMBLean
