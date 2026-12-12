import CMBLean.AccelerationHierarchy
import CMBLean.BrightnessBoost

noncomputable section
namespace CMBLean
open MeasureTheory Metric Filter Set
open scoped Topology

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- At one event use the same unit-energy photon for the two labels. The
velocity w is spatial. The original rest components of the new direction
have tangent −v⊥. The common-label temperature derivative includes the
modulation and the derivative ρ of the reference-temperature ratio. -/
theorem photon_label_variation {M : Type*} [NormedAddCommGroup M] [NormedSpace ℝ M]
    (g : M →L[ℝ] M →L[ℝ] ℝ) (u e w : M) (r : M →L[ℝ] V) (f : M → ℝ)
    (hs : ∀ x y, g x y = g y x) (hu : g u u = -1)
    (hrest : ∀ x, g x u = 0 → 0 ≤ g x x)
    (he : g e u = 0) (hee : g e e = 1) (hw : g w u = 0)
    (hr : r u = 0) (hpair : inner (𝕜 := ℝ) (r w) (r e) = g w e)
    (hint : IntegrableOn (fun E : ℝ => E^3 * f (E • (u+e))) (Ioi 0))
    (a T R ρ : ℝ) (T' R' : ℝ → ℝ) (ha : 0 < a) (hT : 0 ≤ T) (hR : 0 < R)
    (hzero : R' 0 = R) (hρ : HasDerivAt (fun t => R / R' t) ρ 0)
    (hB : directionalBrightness f u e = a*T^4)
    (hnear : ∀ᶠ t in 𝓝 (0:ℝ),
      let u' := boostedObserver g u (t • w)
      let D := photonEnergy g (u+e) u'
      g (t • w) (t • w) < 1 ∧ 0 ≤ T' t ∧ 0 < R' t ∧
        directionalBrightness f u' (photonDirection D (u+e) u') = a*(T' t)^4) :
    let observer := fun t : ℝ => boostedObserver g u (t • w)
    let D := fun t => photonEnergy g (u+e) (observer t)
    let label := fun t => r (photonDirection (D t) (u+e) (observer t))
    let d := inner (𝕜 := ℝ) (r w) (r e)
    let τ := T/R - 1
    label 0 = r e ∧ HasDerivAt label (-screen (r e) (r w)) 0 ∧
      HasDerivAt (fun t => T' t / R' t - 1) (-d - d*τ + ρ*(1+τ)) 0 := by
  intro observer D label d τ
  have energy (t : ℝ) : D t = photonBoostGamma (g (t • w) (t • w)) * (1-g (t • w) e) := by
    simpa only [D, observer, mul_one] using
      boosted_photon_energy g (u+e) u e (t • w) 1 hs hu he (by simp [hw]) (by simp)
  have hD0 : D 0 = 1 := by rw [energy]; simp [photonBoostGamma]
  obtain ⟨hD,hd⟩ := photon_boost_first_variation g (u+e) u e w 1 hs hu he hw
    (by norm_num) (by simp)
  have hD' : HasDerivAt D (-d) 0 := by simpa only [d, hpair, neg_mul, one_mul] using hD
  refine ⟨?_, ?_, ?_⟩
  · dsimp only [label, photonDirection]
    rw [hD0]
    simp [observer, boostedObserver, photonBoostGamma]
  · have h := r.hasFDerivAt.comp_hasDerivAt (0:ℝ) hd
    have hvec : r (-w + g w e • (u+e)) = -screen (r e) (r w) := by
      simp only [screen, real_inner_comm (r e) (r w), hpair, map_add, map_smul, map_neg,
        hr, zero_add]
      abel
    rw [hvec] at h
    exact h
  · have eqn : (fun t => T' t / R' t - 1) =ᶠ[𝓝 (0:ℝ)]
        (fun t => D t * (R / R' t) * (T/R) - 1) := by
      filter_upwards [hnear] with t ht
      obtain ⟨hsub,ht',hr',hb⟩ := ht
      change directionalBrightness f (observer t) (photonDirection (D t) (u+e) (observer t)) =
        a*(T' t)^4 at hb
      rw [energy] at hb
      have htT := photon_directional_temperature g u e (t • w) f hs hu hrest he hee
        (by simp [hw]) hsub hint a T (T' t) ha hT ht' hB hb
      rw [htT, energy]
      field_simp [hR.ne',hr'.ne'] <;> ring
    have h := (((hD'.mul hρ).mul_const (T/R)).sub_const 1).congr_of_eventuallyEq eqn
    rw [hzero, div_self hR.ne', hD0] at h
    convert h using 1
    dsimp only [τ]
    ring

/-- Undoing the change of argument adds the positive screen derivative.
The common-label variation q can include the full T07 normalisation terms. -/
theorem fixed_label_variation (F : ℝ × V → ℝ) (label : ℝ → V) (e v : V) (q : ℝ)
    (hF : DifferentiableAt ℝ F (0,e)) (hz : label 0 = e)
    (hd : HasDerivAt label (-screen e v) 0)
    (hq : HasDerivAt (fun t => F (t,label t)) q 0) :
    HasDerivAt (fun t => F (t,e))
      (q + fderiv ℝ (fun x => F (0,x)) e (screen e v)) 0 := by
  let L := fderiv ℝ F (0,e)
  have h : HasFDerivAt F L (0,e) := hF.hasFDerivAt
  have hc : HasFDerivAt F L ((0:ℝ),label 0) := by rw [hz]; exact h
  have hq' : q = L (1,-screen e v) :=
    hq.unique (hc.comp_hasDerivAt (0:ℝ) ((hasDerivAt_id (0:ℝ)).prodMk hd))
  have htan : fderiv ℝ (fun x => F (0,x)) e (screen e v) = L (0,screen e v) := by
    have hs := h.comp e (hasFDerivAt_prodMk_right (𝕜 := ℝ) (0:ℝ) e)
    exact congrArg (fun A : V →L[ℝ] ℝ => A (screen e v)) hs.fderiv
  rw [hq', htan, ← map_add, show ((1:ℝ),-screen e v) + (0,screen e v) = (1,0) by
    ext <;> simp]
  exact h.comp_hasDerivAt (0:ℝ) ((hasDerivAt_id (0:ℝ)).prodMk (hasDerivAt_const (0:ℝ) e))

variable [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]

private theorem test_integrable {j : ℕ} (U : RestSpaceForm V j) {f : V → ℝ}
    (hf : Continuous f) :
    Integrable (fun e : sphere (0 : V) 1 => f e.val * diagonal U e.val) (sphereArea V) := by
  have hu : Continuous (diagonal U) :=
    continuous_iff_continuousAt.mpr fun x => (diagonal_hasFDerivAt U x).continuousAt
  letI : IsFiniteMeasure (sphereArea V) := by unfold sphereArea; infer_instance
  exact ((hf.comp continuous_subtype_val).mul
    (hu.comp continuous_subtype_val)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)

private theorem test_sub_dipole {j : ℕ} (U : RestSpaceForm V j) (v : V)
    (f : V → ℝ) (hf : Continuous f) :
    skyModeTest U (fun e => f e - inner (𝕜 := ℝ) v e) =
    skyModeTest U f - skyModeTest U (fun e => inner (𝕜 := ℝ) v e) := by
  have hv : Continuous (fun e => inner (𝕜 := ℝ) v e) := continuous_const.inner continuous_id
  unfold skyModeTest
  simp only [sub_mul]
  rw [integral_sub (test_integrable U hf) (test_integrable U hv), sub_div]

private theorem dipole_diagonal (v : V) :
    (fun e => inner (𝕜 := ℝ) v e) =
      diagonal (productTensor (n := 1) (fun _ => innerSL ℝ v)) := by
  funext e
  simp [diagonal, productTensor, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    ContinuousMultilinearMap.mkPiAlgebra_apply]

/-- Equation (74) above the dipole, after removing the two unenhanced
corrections from the common-label variation. -/
theorem common_label_higher_test (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (U : RestSpaceForm V (m+2)) (hU : tensorPSTFIn b U = U)
    (v : V) (f : V → ℝ) (hf : Continuous f) :
    skyModeTest U (fun e => f e - inner (𝕜 := ℝ) v e) = skyModeTest U f := by
  rw [test_sub_dipole U v f hf, dipole_diagonal,
    sky_mode_test_distinct_ranks b (productTensor (n := 1) (fun _ => innerSL ℝ v)) U
      (by omega) (tensor_pstf_in_low_rank b (by decide) _) hU,
    sub_zero]

/-- The rank-one common-label shift is exactly minus the tilt covector. -/
theorem common_label_dipole_test (b : OrthonormalBasis (Fin 3) ℝ V)
    (U : RestSpaceForm V 1) (v : V) (f : V → ℝ) (hf : Continuous f) :
    skyModeTest U (fun e => f e - inner (𝕜 := ℝ) v e) =
      skyModeTest U f - U (fun _ => v) := by
  rw [test_sub_dipole U v f hf, dipole_diagonal,
    sky_mode_test_same_rank b (productTensor (n := 1) (fun _ => innerSL ℝ v)) U
      (tensor_pstf_in_low_rank b (by decide) _)
      (tensor_pstf_in_low_rank b (by decide) _),
    tensor_pairing_test_covectors b (fun _ => v) U]

/-- Index i stores the coefficient of rank i+1. The monopole c is arbitrary. -/
def finiteTemperatureSky (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm V (i+1))
    (c : ℝ) (x : V) : ℝ :=
  c + ∑ i ∈ s, diagonal (T i) x

private theorem finite_angular_sum (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm V (i+1))
    (c : ℝ) (v e : V) :
    fderiv ℝ (finiteTemperatureSky s T c) e (screen e v) =
      ∑ i ∈ s, accelerationSkyTerm v (T i) 0 1 e := by
  have hd := HasFDerivAt.sum (u := s) (fun i _ => diagonal_hasFDerivAt (T i) e)
  have h := hd.const_add c
  unfold finiteTemperatureSky
  rw [h.fderiv, ContinuousLinearMap.sum_apply]
  simp only [accelerationSkyTerm, zero_mul, one_mul, zero_add, diagonal_fderiv]

private theorem angular_continuous (b : OrthonormalBasis (Fin 3) ℝ V) {i : ℕ}
    (T : RestSpaceForm V (i+1)) (hT : tensorPSTFIn b T = T) (v : V) :
    Continuous (accelerationSkyTerm v T 0 1) := by
  have hc {n : ℕ} (A : RestSpaceForm V n) : Continuous (diagonal A) :=
    continuous_iff_continuousAt.mpr fun e => (diagonal_hasFDerivAt A e).continuousAt
  have heq : accelerationSkyTerm v T 0 1 = fun e =>
      (i+1) • diagonal (T.curryLeft v) e - inner (𝕜 := ℝ) e v * ((i+1) • diagonal T e) := by
    funext e
    simp only [accelerationSkyTerm, zero_mul, one_mul, zero_add, pstf_sky_screen_derivative b T hT,
      angular_pstf_pairing b T hT, angular_pstf_pairing b _ (pstf_curry_left_fixed b T hT v)]
  rw [heq]
  simp only [nsmul_eq_mul]
  exact (continuous_const.mul (hc _)).sub
    ((continuous_id.inner continuous_const).mul (continuous_const.mul (hc _)))

private theorem finite_angular_projection {j : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm V (i+1))
    (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i) (c : ℝ) (v : V) (U : RestSpaceForm V j) :
    skyModeTest U (fun e => fderiv ℝ (finiteTemperatureSky s T c) e (screen e v)) =
      ∑ i ∈ s, skyModeTest U (accelerationSkyTerm v (T i) 0 1) := by
  have hi := fun i (h : i ∈ s) => test_integrable U (angular_continuous b (T i) (hT i h) v)
  simp only [skyModeTest, finite_angular_sum, Finset.sum_mul]
  rw [integral_finset_sum s hi, Finset.sum_div]

/-- Equation (75) from the vector angular reduction (53), tested against
an arbitrary target PSTF tensor of rank ℓ=m+2. Either neighbour may be absent. -/
theorem finite_relabelling_test (b : OrthonormalBasis (Fin 3) ℝ V)
    (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm V (i+1))
    (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i) (c : ℝ) (v : V)
    (m : ℕ) (U : RestSpaceForm V (m+2)) (hU : tensorPSTFIn b U = U) :
    let l := (m : ℝ) + 2
    skyModeTest U (fun e => fderiv ℝ (finiteTemperatureSky s T c) e (screen e v)) =
      (if m ∈ s then -(l-1) * tensorPairing b (accelerationRaised b v (T m)) U else 0) +
      (if m+2 ∈ s then (l+1)*(l+2)/(2*l+3) * tensorPairing b ((T (m+2)).curryLeft v) U
       else 0) := by
  intro l
  let a := -(l-1) * tensorPairing b (accelerationRaised b v (T m)) U
  let d := (l+1)*(l+2)/(2*l+3) * tensorPairing b ((T (m+2)).curryLeft v) U
  have point (i : ℕ) (hi : i ∈ s) : skyModeTest U (accelerationSkyTerm v (T i) 0 1) =
      (if m = i then a else 0) + (if m+2 = i then d else 0) := by
    by_cases h : m = i
    · subst i
      rw [acceleration_raised_mode_test b m v (T m) U (hT m hi) hU, if_pos rfl,
        if_neg (show m+2 ≠ m by omega)]
      dsimp only [a, l]
      ring
    by_cases k : m+2 = i
    · subst i
      rw [acceleration_contracted_mode_test b (m+2) v (T (m+2)) U (hT _ hi) hU,
        if_neg h, if_pos rfl]
      simp only [d, l, Nat.cast_add, Nat.cast_ofNat]
      ring
    rw [acceleration_other_mode_test b i v (T i) U (hT i hi) hU (by omega) (by omega),
      if_neg h, if_neg k, add_zero]
  rw [finite_angular_projection b s T hT c v U, Finset.sum_congr rfl point, Finset.sum_add_distrib]
  simp [Finset.sum_ite_eq, a, d]

/-- At rank one, undoing the label adds the quadrupole contraction with
coefficient 6/5 to the Doppler dipole. The monopole derivative vanishes. -/
theorem finite_relabelling_dipole (b : OrthonormalBasis (Fin 3) ℝ V)
    (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm V (i+1))
    (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i) (c : ℝ) (v : V)
    (U : RestSpaceForm V 1) :
    skyModeTest U (fun e => fderiv ℝ (finiteTemperatureSky s T c) e (screen e v) -
        inner (𝕜 := ℝ) v e) =
      (if 1 ∈ s then 6/5 * tensorPairing b ((T 1).curryLeft v) U else 0) - U (fun _ => v) := by
  have hU := tensor_pstf_in_low_rank b (by decide : 1 ≤ 1) U
  have hc : Continuous (fun e => fderiv ℝ (finiteTemperatureSky s T c) e (screen e v)) := by
    simp only [finite_angular_sum]
    exact continuous_finset_sum s fun i hi => angular_continuous b (T i) (hT i hi) v
  rw [common_label_dipole_test b U v _ hc, finite_angular_projection b s T hT c v U]
  have point (i : ℕ) (hi : i ∈ s) : skyModeTest U (accelerationSkyTerm v (T i) 0 1) =
      if 1 = i then 6/5 * tensorPairing b ((T 1).curryLeft v) U else 0 := by
    by_cases h : 1 = i
    · subst i
      rw [acceleration_contracted_mode_test b 1 v (T 1) U (hT 1 hi) hU, if_pos rfl]
      norm_num
    rw [acceleration_other_mode_test b i v (T i) U (hT i hi) hU (by omega) h.symm, if_neg h]
  rw [Finset.sum_congr rfl point]
  simp [Finset.sum_ite_eq]

end CMBLean
