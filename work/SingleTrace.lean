import CMBLean.ShearLongitudinal

noncomputable section
namespace CMBLean
open MvPolynomial
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- On polynomial representatives, symmetrized metric insertion is
multiplication by the squared radius. -/
theorem symmetrized_metric_insert_polynomial {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (Q : RestSpaceForm V n) :
    tensorPolynomial (tensorSymmetrize (tensorMetricInsert b Q)) b =
      radiusSquared * tensorPolynomial Q b := by
  apply MvPolynomial.funext
  intro y
  let x := b.toBasis.equivFunL.symm y
  have hx : (fun i => inner (𝕜 := ℝ) (b i) x) = y := by
    calc
      _ = (b.toBasis.repr x : Fin 3 → ℝ) := by
        funext i
        simp only [b.coe_toBasis_repr_apply, b.repr_apply_apply]
      _ = y := b.toBasis.equivFunL.apply_symm_apply y
  rw [← hx]
  have hr : ∑ i : Fin 3, inner (𝕜 := ℝ) (b i) x ^ 2 = inner (𝕜 := ℝ) x x := by
    simpa only [real_inner_comm x, pow_two] using b.sum_inner_mul_inner x x
  have hv : (fun _ : Fin (n+2) => x) = Fin.cons x (Fin.cons x (fun _ : Fin n => x)) := by
    funext i
    exact Fin.cases rfl (fun j => Fin.cases rfl (fun _ => rfl) j) i
  rw [eval_mul]
  change basisPolynomial b _ x = eval _ radiusSquared * basisPolynomial b _ x
  rw [tensor_polynomial_inner_eval, tensor_symmetrize_diagonal, tensor_polynomial_inner_eval]
  simp only [radiusSquared, eval_sum, eval_pow, eval_X, hr]
  unfold diagonal
  rw [hv, tensor_metric_insert_apply]

end CMBLean
