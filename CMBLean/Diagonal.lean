import CMBLean.Angular
import Mathlib.Analysis.Calculus.FDeriv.Analytic

/-! Analytic derivatives of finite-rank continuous multilinear diagonal functions.
No symmetry, trace-freeness, coordinate-polynomial equivalence or sphere quotient is assumed. -/
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

noncomputable def diagonal {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (x : V) : ℝ :=
  T (fun _ => x)

noncomputable def diagonalDeriv {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (x : V) : V →L[ℝ] ℝ :=
  ∑ i : Fin n, T.toContinuousLinearMap (fun _ => x) i

theorem diagonal_hasFDerivAt {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (x : V) :
    HasFDerivAt (diagonal T) (diagonalDeriv T x) x := by
  simpa only [diagonal, diagonalDeriv, ContinuousLinearMap.comp_id] using
    (HasFDerivAt.multilinear_comp T
      (g := fun _ : Fin n => fun y : V => y)
      (g' := fun _ : Fin n => ContinuousLinearMap.id ℝ V)
      (fun _ => hasFDerivAt_id x))

theorem diagonal_fderiv {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (x : V) :
    fderiv ℝ (diagonal T) x = diagonalDeriv T x := by
  exact (diagonal_hasFDerivAt T x).fderiv

theorem diagonal_deriv_apply {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (x v : V) :
    (diagonalDeriv T x) v =
      ∑ i : Fin n, T (Function.update (fun _ => x) i v) := by
  simp [diagonalDeriv, ContinuousMultilinearMap.toContinuousLinearMap]

theorem diagonal_deriv_radial {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (x : V) :
    (diagonalDeriv T x) x = n • diagonal T x := by
  rw [diagonal_deriv_apply]
  simp [diagonal]

section Screen
variable [InnerProductSpace ℝ V]

theorem diagonal_fderiv_screen {n : ℕ}
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) (e K : V) :
    (fderiv ℝ (diagonal T) e) (screen e K) =
      (fderiv ℝ (diagonal T) e) K -
        inner (𝕜 := ℝ) e K * (n • diagonal T e) := by
  rw [diagonal_fderiv]
  simpa only [diagonal_deriv_radial] using
    (linear_screen_split e K (diagonalDeriv T e).toLinearMap)
end Screen
end CMBLean
