import Mathlib.Tactic

/-! UNCOMPILED DRAFT. Algebra of one displayed row, not a PSTF derivation. -/
namespace CMBLean

theorem acceleration_sum (l : ℕ) (_hl : 4 ≤ l) :
    4 * ((l : ℝ) + 1) / (2 * (l : ℝ) + 3) -
      ((l : ℝ) + 1) * ((l : ℝ) + 2) / (2 * (l : ℝ) + 3) =
    -(((l : ℝ) + 1) * ((l : ℝ) - 2)) / (2 * (l : ℝ) + 3) := by
  have hd : 2 * (l : ℝ) + 3 ≠ 0 := ne_of_gt (by positivity)
  field_simp
  <;> ring

end CMBLean
