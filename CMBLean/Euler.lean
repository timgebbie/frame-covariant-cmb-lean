import Mathlib.RingTheory.MvPolynomial.EulerIdentity
import Mathlib.Data.Real.Basic

/-! UNCOMPILED DRAFT. Homogeneous polynomials in a rest-space coordinate basis.
No claim that a polynomial has already been identified with the paper's PSTF tensor. -/
namespace CMBLean
open MvPolynomial

theorem angular_euler (n : ℕ) (p : MvPolynomial (Fin 3) ℝ)
    (hp : p.IsHomogeneous n) :
    ∑ i : Fin 3, X i * pderiv i p = n • p := by
  exact hp.sum_X_mul_pderiv

end CMBLean
