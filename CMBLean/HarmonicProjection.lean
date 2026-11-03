import CMBLean.HarmonicRaising
import CMBLean.MetricInsertion

noncomputable section
namespace CMBLean
open MvPolynomial
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The previously constructed harmonic raising polynomial is exactly the
polynomial of the independently defined orthogonal STF projection of the
symmetric linear-product representative. The positive input degree is n+1. -/
theorem harmonic_raise_projector_polynomial
    (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (v : Fin 3 → ℝ)
    (p : MvPolynomial (Fin 3) ℝ) (hp : p.IsHomogeneous (n + 1))
    (hh : coordinateLaplacian p = 0)
    (A : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hA : SlotSymmetric A) (hAp : tensorPolynomial A b = linearPolynomial v * p) :
    tensorPolynomial (tensorPSTFIn b A) b = harmonicRaise n v p := by
  obtain ⟨S, hS, _⟩ := harmonic_raise_unique_tensor b n v p hp hh
  obtain ⟨Q, hQ, _⟩ := homogeneous_unique_basis_polynomial_tensor b.toBasis
    (constantDirection v p) (constant_direction_homogeneous n v p hp)
  change SlotSymmetric S ∧ tensorPolynomial S b = harmonicRaise n v p ∧ tensorMetricTrace b S = 0 at hS
  change SlotSymmetric Q ∧ tensorPolynomial Q b = constantDirection v p at hQ
  let c : ℝ := 1 / (2 * (n : ℝ) + 3)
  have hd : A - S = c • tensorSymmetrize (tensorMetricInsert b Q) := by
    apply symmetric_tensor_diagonal_injective
    · intro s x
      change A (fun i => x (s i)) - S (fun i => x (s i)) = A x - S x
      rw [hA s x, hS.1 s x]
    · intro s x
      change c * tensorSymmetrize (tensorMetricInsert b Q) (fun i => x (s i)) =
        c * tensorSymmetrize (tensorMetricInsert b Q) x
      rw [tensor_symmetrize_symmetric _ s x]
    · intro x
      have hax := tensor_polynomial_inner_eval b A x
      have hsx := tensor_polynomial_inner_eval b S x
      have hqx := tensor_polynomial_inner_eval b Q x
      rw [hAp] at hax
      rw [hS.2.1] at hsx
      rw [hQ.2] at hqx
      have hr : (∑ i : Fin 3, inner (𝕜 := ℝ) (b i) x ^ 2) = inner (𝕜 := ℝ) x x := by
        simpa only [real_inner_comm x, pow_two] using b.sum_inner_mul_inner x x
      have split := harmonic_raise_eval_split n v (fun i => inner (𝕜 := ℝ) (b i) x) p
      have ha : diagonal A x = (∑ i, v i * inner (𝕜 := ℝ) (b i) x) *
          eval (fun i => inner (𝕜 := ℝ) (b i) x) p := by
        rw [← hax]
        simp [basisPolynomial, linearPolynomial]
      have hi : diagonal (tensorMetricInsert b Q) x = inner (𝕜 := ℝ) x x * diagonal Q x := by
        have he : (fun _ : Fin (n + 2) => x) = Fin.cons x (Fin.cons x (fun _ : Fin n => x)) := by
          funext i
          exact Fin.cases rfl (fun j => Fin.cases rfl (fun k => rfl) j) i
        unfold diagonal
        rw [he, tensor_metric_insert_apply]
      change diagonal A x - diagonal S x = c * diagonal (tensorSymmetrize (tensorMetricInsert b Q)) x
      rw [tensor_symmetrize_diagonal, hi, ha, ← hsx, ← hqx]
      unfold basisPolynomial
      rw [hr] at split
      dsimp [c]
      linarith [split]
  rw [tensor_pstf_eq_of_metric_correction b A S Q c hS.1 hS.2.2 hd]
  exact hS.2.1

/-- The linear-product representative required above always exists for the
stated homogeneous harmonic input; the projection identity is non-vacuous. -/
theorem harmonic_raise_projector_exists
    (b : OrthonormalBasis (Fin 3) ℝ V) (n : ℕ) (v : Fin 3 → ℝ)
    (p : MvPolynomial (Fin 3) ℝ) (hp : p.IsHomogeneous (n + 1))
    (hh : coordinateLaplacian p = 0) :
    ∃ A : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ,
      SlotSymmetric A ∧ tensorPolynomial A b = linearPolynomial v * p ∧
        tensorPolynomial (tensorPSTFIn b A) b = harmonicRaise n v p := by
  have hl : (linearPolynomial v).IsHomogeneous 1 := by
    apply IsHomogeneous.sum
    intro i hi
    exact (isHomogeneous_X ℝ i).C_mul (v i)
  have hprod : (linearPolynomial v * p).IsHomogeneous (n + 2) := by
    simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using hl.mul hp
  obtain ⟨A, hA, _⟩ := homogeneous_unique_basis_polynomial_tensor b.toBasis _ hprod
  exact ⟨A, hA.1, hA.2, harmonic_raise_projector_polynomial b n v p hp hh A hA.1 hA.2⟩

end CMBLean
