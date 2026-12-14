import CMBLean.AngularReductions
import CMBLean.FixedEndpoint
import CMBLean.ConformalConnection

noncomputable section
namespace CMBLean

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Appendix E. Substitute an arbitrary STF shear into the screen
derivative and use both shear rows of T03. No scalar alignment enters. -/
theorem sky_shear_operator [Fact (Module.finrank ℝ V = 3)]
    (b : OrthonormalBasis (Fin 3) ℝ V) (o : Orientation ℝ V (Fin 3))
    (m : ℕ) (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2))
    (hσ : tensorPSTFIn b σ = σ) (hT : tensorPSTFIn b T = T)
    (e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    let n : ℝ := (m : ℝ) + 2
    let mode := fun {k : ℕ} (U : RestSpaceForm V k) => tensorPairing b (angularPSTF b k e) U
    let S := shearEndomorphism b σ
    fderiv ℝ (diagonal T) e (screen e (S e)) =
      n * ((mode (shearMixed b S T) + ((n-1)/(2*n-1)) * mode (shearDouble b S T)) -
        (mode (tensorPSTFIn b (shearSymProduct b σ T)) +
          (2*n/(2*n+3)) * mode (shearMixed b S T) +
          (n*(n-1)/((2*n+1)*(2*n-1))) * mode (shearDouble b S T))) := by
  have h := t03_angular_reductions b o m 0 0 σ T hσ hT e he
  dsimp only at h ⊢
  rw [pstf_sky_screen_derivative b T hT, shear_endomorphism_diagonal,
    ← h.2.2.1, ← h.2.1]
  simp only [nsmul_eq_mul]
  push_cast
  ring

/-- A conformal metric variation has equal diagonal rates on any two
unit directions. It cannot represent a nonzero polarisation contrast. -/
theorem sky_conformal_exclusion (C : V → V → V) (g e y z : V)
    (hm : ∀ u v w, inner (𝕜 := ℝ) w (C u v) + inner (𝕜 := ℝ) v (C u w) =
      2 * inner (𝕜 := ℝ) g u * inner (𝕜 := ℝ) v w)
    (hy : inner (𝕜 := ℝ) y y = 1) (hz : inner (𝕜 := ℝ) z z = 1)
    (σ : RestSpaceForm V 2) (hne : diagonal σ y ≠ diagonal σ z) :
    ¬ (inner (𝕜 := ℝ) y (C e y) = diagonal σ y ∧
       inner (𝕜 := ℝ) z (C e z) = diagonal σ z) := by
  rintro ⟨h₁,h₂⟩
  have a := hm e y y
  have b := hm e z z
  rw [hy, h₁] at a
  rw [hz, h₂] at b
  apply hne
  linarith

/-- T10 applied pointwise to a family of selected rays, including rays
with tensor contributions. A change of intermediate frames preserves
the first variation whenever it exists. Physical endpoints are shared
between the two solutions at each parameter value. -/
theorem sky_frame_variation {W : Type*} [NormedAddCommGroup W] [NormedSpace ℝ W]
    (r : ℝ → SelectedRay W) (s t : ∀ a, RaySolution (r a)) (d : ℝ)
    (hs : HasDerivAt (fun a => (s a).trace (r a).finish) d 0) :
    HasDerivAt (fun a => (t a).trace (r a).finish) d 0 := by
  apply hs.congr_of_eventuallyEq
  exact Filter.Eventually.of_forall fun a => (fixed_endpoint_arrival (t a) (s a)).2

end CMBLean
