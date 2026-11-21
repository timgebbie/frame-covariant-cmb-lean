import CMBLean.FiniteAngularSky

noncomputable section
namespace CMBLean

variable {V W : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [NormedAddCommGroup W] [InnerProductSpace ℝ W]

/-- Pullback has the same components in the source basis as the original
tensor in the transported basis, including the empty tuple at rank zero. -/
theorem tensor_coordinates_pullback_isometry {n d : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (L : V ≃ₗᵢ[ℝ] W)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => W) ℝ) :
    tensorCoordinates b (tensorPullback T L.toLinearIsometry.toContinuousLinearMap) =
      tensorCoordinates (b.map L) T := rfl

/-- Spatial STF projection commutes with pullback along a linear isometry
equivalence. The two orthonormal bases can be chosen independently. -/
theorem tensor_pstf_pullback_isometry {n d k : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin k) ℝ W)
    (L : V ≃ₗᵢ[ℝ] W) (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => W) ℝ) :
    tensorPullback (tensorPSTFIn c T) L.toLinearIsometry.toContinuousLinearMap =
      tensorPSTFIn b (tensorPullback T L.toLinearIsometry.toContinuousLinearMap) := by
  rw [tensor_pstf_in_basis_independent c (b.map L) T]
  apply tensor_coordinates_injective b
  rw [tensor_coordinates_pullback_isometry b L _, tensor_pstf_in_components (b.map L) T,
    tensor_pstf_in_components b _, tensor_coordinates_pullback_isometry b L T]

/-- The angular tensor in direction L e pulls back to the angular tensor
in direction e, at every rank and for arbitrary spatial vectors e. -/
theorem angular_pstf_pullback_isometry {d k : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin k) ℝ W)
    (L : V ≃ₗᵢ[ℝ] W) (n : ℕ) (e : V) :
    tensorPullback (angularPSTF c n (L e)) L.toLinearIsometry.toContinuousLinearMap =
      angularPSTF b n e := by
  unfold angularPSTF
  rw [tensor_pstf_pullback_isometry b c L]
  apply congrArg (tensorPSTFIn b)
  ext x
  simp only [tensor_pullback_apply, productTensor, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    ContinuousMultilinearMap.mkPiAlgebra_apply]
  change (∏ i : Fin n, inner (𝕜 := ℝ) (L e) (L (x i))) =
    ∏ i : Fin n, inner (𝕜 := ℝ) e (x i)
  simp only [L.inner_map_map]

end CMBLean
