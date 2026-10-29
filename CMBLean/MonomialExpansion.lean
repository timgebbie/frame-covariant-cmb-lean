import CMBLean.FiniteProductSums

noncomputable section
namespace CMBLean
open MvPolynomial

theorem homogeneous_support_degree {d n : ℕ} (p : MvPolynomial (Fin d) ℝ)
    (hp : p.IsHomogeneous n) (m : Fin d →₀ ℕ) (hm : m ∈ p.support) :
    m.degree = n := by
  by_contra h
  exact (MvPolynomial.mem_support_iff.mp hm) (hp.coeff_eq_zero h)

theorem polynomial_coefficient_expansion {d : ℕ} (p : MvPolynomial (Fin d) ℝ) :
    (∑ m ∈ p.support, monomial m (coeff m p)) = p := by
  exact p.support_sum_monomial_coeff

theorem polynomial_evaluation_expansion {d : ℕ} (p : MvPolynomial (Fin d) ℝ)
    (x : Fin d → ℝ) :
    eval x p = ∑ m ∈ p.support, coeff m p * ∏ i : Fin d, x i ^ m i := by
  exact MvPolynomial.eval_eq' x p

/-- The support itself provides a finite family; no monomial representation is assumed. -/
theorem homogeneous_finite_monomial_expansion {d n : ℕ}
    (p : MvPolynomial (Fin d) ℝ) (hp : p.IsHomogeneous n) :
    ∃ (s : Finset (Fin d →₀ ℕ)) (c : (Fin d →₀ ℕ) → ℝ),
      (∀ m ∈ s, m.degree = n) ∧
      (∑ m ∈ s, monomial m (c m)) = p ∧
      (∀ x : Fin d → ℝ, eval x p = ∑ m ∈ s, c m * ∏ i : Fin d, x i ^ m i) := by
  exact ⟨p.support, fun m => coeff m p,
    homogeneous_support_degree p hp, polynomial_coefficient_expansion p,
    polynomial_evaluation_expansion p⟩

end CMBLean
