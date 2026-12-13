import CMBLean.FixedEndpoint
import CMBLean.AngularReductions

noncomputable section
namespace CMBLean
open Set Filter MeasureTheory Topology

variable {V X W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [NormedAddCommGroup X] [NormedSpace ℝ X]
  [NormedAddCommGroup W] [InnerProductSpace ℝ W] [Fact (Module.finrank ℝ W = 3)]

/-- The three angular contributions to a mode of rank n=m+2. Keep the
transverse and longitudinal terms together, with the sign on the RHS of (20). -/
def reducedReceiverMode (b : OrthonormalBasis (Fin 3) ℝ W)
    (o : Orientation ℝ W (Fin 3)) (A ω x : W) (σ : RestSpaceForm W 2)
    (m : ℕ) (T : RestSpaceForm W (m+2)) : ℝ :=
  let n := (m : ℝ) + 2
  let mode := fun {j : ℕ} (U : RestSpaceForm W j) => tensorPairing b (angularPSTF b j x) U
  let S := shearEndomorphism b σ
  n * (mode (T.curryLeft A) -
      (mode (accelerationRaised b A T) + n/(2*n+1) * mode (T.curryLeft A))) +
  n * ((mode (shearMixed b S T) + ((n-1)/(2*n-1)) * mode (shearDouble b S T)) -
      (mode (tensorPSTFIn b (shearSymProduct b σ T)) + (2*n/(2*n+3)) * mode (shearMixed b S T) +
        (n*(n-1)/((2*n+1)*(2*n-1))) * mode (shearDouble b S T))) +
  n * mode (rotationCoefficient o b ω T)

theorem receiver_mode_reduction (b : OrthonormalBasis (Fin 3) ℝ W)
    (o : Orientation ℝ W (Fin 3)) (A ω x : W) (σ : RestSpaceForm W 2)
    (m : ℕ) (T : RestSpaceForm W (m+2)) (hx : inner (𝕜 := ℝ) x x = 1)
    (hσ : tensorPSTFIn b σ = σ) (hT : tensorPSTFIn b T = T) :
    fderiv ℝ (diagonal T) x (screen x (A + shearEndomorphism b σ x +
      shearEndomorphism b (rotationTwoForm o ω) x)) =
      reducedReceiverMode b o A ω x σ m T := by
  have split (y z : W) : screen x (y+z) = screen x y + screen x z := by
    simp only [screen, inner_add_right, add_smul]
    abel
  have red := t03_angular_reductions b o m A ω σ T hσ hT x hx
  dsimp only at red
  obtain ⟨hA,hS,hM,hR⟩ := red
  rw [split, split, map_add, map_add]
  simp only [pstf_sky_screen_derivative (n := m+1) b T hT,
    shear_endomorphism_diagonal b σ x, rotation_action_tangent, nsmul_eq_mul, Nat.cast_add, Nat.cast_one]
  dsimp only [reducedReceiverMode]
  rw [← hA, ← hS, ← hM, ← hR, real_inner_comm A x]
  ring

/-- Index i denotes source rank i+1. Rank one retains its direct
transverse contraction and longitudinal subtraction with no negative ranks. -/
def receiverAngularTerm (b : OrthonormalBasis (Fin 3) ℝ W)
    (o : Orientation ℝ W (Fin 3)) (A ω x : W) (σ : RestSpaceForm W 2) :
    (i : ℕ) → RestSpaceForm W (i+1) → ℝ
  | 0, T =>
    let K := A + shearEndomorphism b σ x + shearEndomorphism b (rotationTwoForm o ω) x
    tensorPairing b (angularPSTF b 0 x) (T.curryLeft K) -
      inner (𝕜 := ℝ) x K * tensorPairing b (angularPSTF b 1 x) T
  | m+1, T => reducedReceiverMode b o A ω x σ m T

/-- Apply (26) and then (27)–(30) to the full finite angular sum. Only the
restriction of the chart brightness to the sphere is used. -/
theorem receiver_angular_hierarchy (b : OrthonormalBasis (Fin 3) ℝ W)
    (o : Orientation ℝ W (Fin 3)) (A ω x : W) (σ : RestSpaceForm W 2)
    (hx : inner (𝕜 := ℝ) x x = 1) (hσ : tensorPSTFIn b σ = σ)
    (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm W (i+1))
    (hT : ∀ i ∈ s, tensorPSTFIn b (T i) = T i)
    (c : ℝ) (f : W → ℝ) (hf : DifferentiableAt ℝ f x)
    (hexp : ∀ y, inner (𝕜 := ℝ) y y = 1 →
      f y = c + ∑ i ∈ s, diagonal (T i) y) :
    fderiv ℝ f x (screen x (A + shearEndomorphism b σ x +
      shearEndomorphism b (rotationTwoForm o ω) x)) =
      ∑ i ∈ s, receiverAngularTerm b o A ω x σ i (T i) := by
  let K := A + shearEndomorphism b σ x + shearEndomorphism b (rotationTwoForm o ω) x
  have hsky (y : W) (hy : inner (𝕜 := ℝ) y y = 1) :
      f y = c + ∑ i ∈ s, tensorPairing b (angularPSTF b (i+1) y) (T i) := by
    rw [hexp y hy]
    exact congrArg (fun z : ℝ => c + z)
      (Finset.sum_congr rfl (fun i hi => (angular_pstf_pairing b (T i) (hT i hi) y).symm))
  rw [finite_pstf_sky_screen_derivative b s (fun i => i) T hT c f x K hx hf hsky]
  apply Finset.sum_congr rfl
  intro i hi
  cases i with
  | zero => simp [receiverAngularTerm, K]
  | succ m =>
    exact (pstf_sky_screen_derivative (n := m+1) b (T (m+1)) (hT _ hi) x K).symm.trans
      (receiver_mode_reduction b o A ω x σ m (T (m+1)) hx hσ (hT _ hi))

variable {u : V} {embedDir : W → V} {f₁ f₂ : V → ℝ}

/-- The microscopic input to (20) follows from identifying the local phase
curve with the selected solution near the terminal affine parameter. -/
theorem arrival_chart_derivative {e : V} {a : ℝ} (q : RayComparison u e a f₁ f₂)
    (P : ℝ → ℝ) (hP : P =ᶠ[𝓝 (0:ℝ)] (fun t => q.left.trace (t + q.ray.finish))) :
    HasDerivAt P (q.ray.source q.ray.finish (q.ray.momentum q.ray.finish)) 0 := by
  have hd := scalar_trace_derivative q.left q.ray.finish Set.right_mem_uIcc
  have h : HasDerivAt q.left.trace (q.ray.source q.ray.finish (q.ray.momentum q.ray.finish))
      ((0:ℝ) + q.ray.finish) := by rw [zero_add]; exact hd
  have ht : HasDerivAt (fun t : ℝ => t + q.ray.finish) 1 0 :=
    (hasDerivAt_id (0:ℝ)).add_const _
  have d := h.comp (0:ℝ) ht
  rw [mul_one] at d
  exact d.congr_of_eventuallyEq hP

/-- Equation (20) in a receiver chart for the first description, with the
angular hierarchy computed from the second description's sky. Both are
tied to the same microscopic transport. No hierarchy equality is an input. -/
theorem transported_receiver_hierarchy (data : ReceiverComparison u embedDir f₁ f₂)
    (x : W) (hx : inner (𝕜 := ℝ) x x = 1)
    (k : ThreadingGradient data.metric u) (r : PhotonRestData k W) (h : V →L[ℝ] X) (v : W →L[ℝ] X)
    (hsym : ∀ x y, data.metric x y = data.metric y x) (hunit : data.metric u u = -1)
    (F : X × ℝ → ℝ) (z : X) (D : ℝ → X →L[ℝ] ℝ) (dE C : ℝ → ℝ)
    (dom : BrightnessDomination F z D)
    (hfull : ∀ a ∈ Ioi (0 : ℝ), HasFDerivAt F
      ((D a).coprod (dE a • ContinuousLinearMap.id ℝ ℝ)) (z,a))
    (h₄ : IntegrableOn (fun a => a ^ 4 * dE a) (Ioi (0 : ℝ)))
    (hzero : Tendsto (fun a => a ^ 4 * F (z,a)) (𝓝[>] 0) (𝓝 0))
    (hinfty : Tendsto (fun a => a ^ 4 * F (z,a)) atTop (𝓝 0))
    (hc : IntegrableOn (fun a => a ^ 2 * C a) (Ioi (0 : ℝ)))
    (ray : ℝ → BrightnessRay V) (atEvent : ∀ a ∈ Ioi (0 : ℝ), (ray a).AtEvent k (embedDir x) a)
    (path : ℝ → ℝ → X) (hz : ∀ a ∈ Ioi (0 : ℝ), path a 0 = z)
    (hpath : ∀ a ∈ Ioi (0 : ℝ), HasDerivAt (path a)
      (h ((ray a).p 0) + v (r.project (deriv (ray a).dir 0 + (ray a).connection ((ray a).dir 0)))) 0)
    (projection : ∀ y, r.project (embedDir y) = y)
    (chart : ∀ y, inner (𝕜 := ℝ) y y = 1 → ∀ a ∈ Ioi (0:ℝ),
      F (v y + (z - v x),a) = f₁ (a • (u + embedDir y)))
    (along : ∀ a (ha : a ∈ Ioi (0:ℝ)),
      let q := data.rays x hx a ha
      (fun t => F (path a t, (ray a).energy t)) =ᶠ[𝓝 (0:ℝ)]
        (fun t => q.left.trace (t + q.ray.finish)))
    (source : ∀ a (ha : a ∈ Ioi (0:ℝ)),
      let q := data.rays x hx a ha
      C a = q.ray.source q.ray.finish (q.ray.momentum q.ray.finish))
    (hσ : tensorPSTFIn r.basis r.shear = r.shear)
    (s : Finset ℕ) (T : ∀ i : ℕ, RestSpaceForm W (i+1))
    (hT : ∀ i ∈ s, tensorPSTFIn r.basis (T i) = T i)
    (c : ℝ) (hexp : ∀ y, inner (𝕜 := ℝ) y y = 1 →
      directionalBrightness f₂ u (embedDir y) = c + ∑ i ∈ s, diagonal (T i) y) :
    let e := embedDir x
    let Q := k.expansion / 3 + data.metric e k.acceleration + k.shear e e
    let B := fderiv ℝ (rayBrightness F) z
    B (h u) + B (h e) =
      -4 * Q * directionalBrightness f₂ u e +
      (∑ i ∈ s, receiverAngularTerm r.basis r.orientation (r.project k.acceleration)
        r.vorticity x r.shear i (T i)) + ∫ a in Ioi (0:ℝ), a^2 * C a := by
  have microscopic (a : ℝ) (ha : a ∈ Ioi (0:ℝ)) :
      HasDerivAt (fun t => F (path a t, (ray a).energy t)) (C a) 0 := by
    rw [source a ha]
    exact arrival_chart_derivative (data.rays x hx a ha) _ (along a ha)
  have balance := brightness_liouville k r h v hsym hunit F z D dE C dom hfull
    h₄ hzero hinfty hc ray atEvent path hz hpath microscopic
  let φ := fun y => v y + (z - v x)
  have hφ : φ x = z := by dsimp only [φ]; abel
  have same (y : W) (hy : inner (𝕜 := ℝ) y y = 1) :
      rayBrightness F (φ y) = directionalBrightness f₂ u (embedDir y) := by
    rw [← fixed_receiver_brightness data y hy]
    unfold directionalBrightness rayBrightness
    apply integral_congr_ae
    filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioi] with a ha
    exact congrArg (fun w : ℝ => a^3 * w) (chart y hy a ha)
  have hb := same x hx
  rw [hφ] at hb
  have partialD (a : ℝ) (ha : a ∈ Ioi (0:ℝ)) :
      HasFDerivAt (fun y => F (y,a)) (D a) z := by
    have hp := (hasFDerivAt_id z).prodMk (hasFDerivAt_const a z (𝕜 := ℝ))
    convert (hfull a ha).comp z hp using 1
    ext w
    simp
  have hd : HasFDerivAt (rayBrightness F) (fderiv ℝ (rayBrightness F) z) (φ x) := by
    rw [hφ]
    exact (ray_brightness_derivative dom partialD).2.differentiableAt.hasFDerivAt
  have hv : HasFDerivAt φ v x := v.hasFDerivAt.add_const (z - v x)
  have hs := hd.comp x hv
  have ang := receiver_angular_hierarchy r.basis r.orientation (r.project k.acceleration)
    r.vorticity x r.shear hx hσ s T hT c (rayBrightness F ∘ φ) hs.differentiableAt
    (fun y hy => (same y hy).trans (hexp y hy))
  rw [hs.fderiv, ContinuousLinearMap.comp_apply] at ang
  dsimp only at balance ⊢
  rw [projection, hb, photonDeflection, ang] at balance
  exact balance

end CMBLean
