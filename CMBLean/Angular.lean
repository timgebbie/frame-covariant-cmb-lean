import Mathlib.Analysis.InnerProductSpace.Basic
import CMBLean.Euler
import Mathlib.Tactic

/-! Pointwise rest-space screen algebra and formal polynomial differentiation.
No tensor/PSTF correspondence or analytic sphere derivative is assumed here. -/
namespace CMBLean

section Screen
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The rest-space part of h - e ⊗ e; h acts as the identity on V. -/
noncomputable def screen (e K : V) : V := K - inner (𝕜 := ℝ) e K • e

theorem screen_tangent (e K : V) (he : inner (𝕜 := ℝ) e e = 1) :
    inner (𝕜 := ℝ) e (screen e K) = 0 := by
  simp [screen, inner_sub_right, inner_smul_right, he]

theorem screen_of_tangent (e K : V) (hK : inner (𝕜 := ℝ) e K = 0) :
    screen e K = K := by
  simp [screen, hK]

theorem screen_idempotent (e K : V) (he : inner (𝕜 := ℝ) e e = 1) :
    screen e (screen e K) = screen e K := by
  exact screen_of_tangent e (screen e K) (screen_tangent e K he)

theorem screen_radial_zero (e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    screen e e = 0 := by
  simp [screen, he]

/-- Applies to any linear functional; identifying a derivative is a separate bridge. -/
theorem linear_screen_split (e K : V) (L : V →ₗ[ℝ] ℝ) :
    L (screen e K) = L K - inner (𝕜 := ℝ) e K * L e := by
  simp [screen]
end Screen

section FormalPolynomial
open MvPolynomial

/-- Formal directional derivative with polynomial components. -/
noncomputable def formalDirection (p : MvPolynomial (Fin 3) ℝ)
    (v : Fin 3 → MvPolynomial (Fin 3) ℝ) : MvPolynomial (Fin 3) ℝ :=
  ∑ i, v i * pderiv i p

theorem formal_direction_sub (p : MvPolynomial (Fin 3) ℝ)
    (v w : Fin 3 → MvPolynomial (Fin 3) ℝ) :
    formalDirection p (fun i => v i - w i) =
      formalDirection p v - formalDirection p w := by
  simp [formalDirection, sub_mul, Finset.sum_sub_distrib]

theorem formal_direction_radial (n : ℕ) (p : MvPolynomial (Fin 3) ℝ)
    (hp : p.IsHomogeneous n) : formalDirection p X = n • p := by
  exact angular_euler n p hp

/-- Algebraic transverse split; a is arbitrary, so no sphere/tensor claim is implicit. -/
theorem formal_direction_transverse (n : ℕ) (p : MvPolynomial (Fin 3) ℝ)
    (hp : p.IsHomogeneous n) (v : Fin 3 → MvPolynomial (Fin 3) ℝ)
    (a : MvPolynomial (Fin 3) ℝ) :
    formalDirection p (fun i => v i - a * X i) =
      formalDirection p v - a * (n • p) := by
  rw [formal_direction_sub]
  have h : formalDirection p (fun i => a * X i) = a * (n • p) := by
    simp only [formalDirection, mul_assoc, ← Finset.mul_sum]
    rw [hp.sum_X_mul_pderiv]
  rw [h]
end FormalPolynomial
end CMBLean
