import CMBLean.IntrinsicPSTF
import CMBLean.PolynomialCalculus

noncomputable section
namespace CMBLean

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Fixed points of the independent STF projector, including scalars and dipoles. -/
theorem tensor_pstf_fixed_iff_harmonic {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    tensorPSTFIn b T = T ↔
      SlotSymmetric T ∧ coordinateLaplacian (tensorPolynomial T b) = 0 := by
  cases n with
  | zero =>
    have hf := tensor_pstf_in_low_rank b (by decide : 0 ≤ 1) T
    exact ⟨fun _ => ⟨by simpa only [hf] using tensor_pstf_in_symmetric b T,
      coordinate_laplacian_degree_zero _ (tensor_polynomial_homogeneous T b)⟩, fun _ => hf⟩
  | succ n =>
    cases n with
    | zero =>
      have hf := tensor_pstf_in_low_rank b (by decide : 1 ≤ 1) T
      exact ⟨fun _ => ⟨by simpa only [hf] using tensor_pstf_in_symmetric b T,
        coordinate_laplacian_degree_one _ (tensor_polynomial_homogeneous T b)⟩, fun _ => hf⟩
    | succ n =>
      rw [tensor_pstf_in_fixed_iff b T]
      exact and_congr_right fun hs => (tensor_formal_harmonic_iff_trace b T hs).symm

/-- Each homogeneous harmonic polynomial has exactly one STF representative. -/
theorem homogeneous_harmonic_unique_pstf {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (p : MvPolynomial (Fin d) ℝ) (hp : p.IsHomogeneous n) (hh : coordinateLaplacian p = 0) :
    ∃! T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ,
      tensorPSTFIn b T = T ∧ tensorPolynomial T b = p := by
  obtain ⟨T, ⟨hs, he⟩, hu⟩ := homogeneous_unique_basis_polynomial_tensor b.toBasis p hp
  have he' : tensorPolynomial T b = p := he
  refine ⟨T, ⟨(tensor_pstf_fixed_iff_harmonic b T).2 ⟨hs, by rwa [he']⟩, he'⟩, ?_⟩
  intro S hS
  exact hu S ⟨((tensor_pstf_fixed_iff_harmonic b S).1 hS.1).1, hS.2⟩

end CMBLean
