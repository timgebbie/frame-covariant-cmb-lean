import CMBLean.Rotation

noncomputable section
namespace CMBLean

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
variable [Fact (Module.finrank ℝ V = 3)]

/-- Equations (27)–(30) at the same event and unit direction. The natural
rank is m+2. The scalar and dipole boundaries have separate statements. -/
theorem t03_angular_reductions (b : OrthonormalBasis (Fin 3) ℝ V)
    (o : Orientation ℝ V (Fin 3)) (m : ℕ) (A ω : V)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2))
    (hσ : tensorPSTFIn b σ = σ) (hT : tensorPSTFIn b T = T)
    (e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    let n : ℝ := (m : ℝ) + 2
    let mode := fun {k : ℕ} (U : RestSpaceForm V k) => tensorPairing b (angularPSTF b k e) U
    let S := shearEndomorphism b σ
    let R := shearEndomorphism b (rotationTwoForm o ω)
    (inner (𝕜 := ℝ) A e * mode T =
      mode (accelerationRaised b A T) + n/(2*n+1) * mode (T.curryLeft A)) ∧
    (diagonal σ e * mode T =
      mode (tensorPSTFIn b (shearSymProduct b σ T)) + (2*n/(2*n+3)) * mode (shearMixed b S T) +
      (n*(n-1)/((2*n+1)*(2*n-1))) * mode (shearDouble b S T)) ∧
    (mode (T.curryLeft (S e)) =
      mode (shearMixed b S T) + ((n-1)/(2*n-1)) * mode (shearDouble b S T)) ∧
    (mode (T.curryLeft (R e)) = mode (rotationCoefficient o b ω T)) := by
  dsimp only
  refine ⟨?_, ?_, ?_, rotation_reduction o b m ω T hT e he⟩
  · rw [acceleration_pstf_reduction b (m+1) T hT A e he]
    push_cast
    ring_nf
  · rw [shear_longitudinal_reduction b m σ T hσ hT e he]
    ring_nf
  · rw [shear_tensor_transverse b m σ T hT e he]
    ring_nf

end CMBLean
