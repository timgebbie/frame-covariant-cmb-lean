import CMBLean.AlignedBeta

noncomputable section
namespace CMBLean

open Filter
open scoped Topology

/-- The three terms on the right of (82), including the centred second difference. -/
def alignedStencilSplit (cp cm hi mid lo : ℝ) : ℝ :=
  (cp+cm)/2 * (hi-lo) + (cp-cm)*mid + (cp-cm)/2 * (hi-2*mid+lo)

/-- Newtonian and CDM stencils on the same arbitrary normalized sequence, at ℓ=n+4.
The CDM term (85) is separate from the split of the two shifted amplitudes. -/
theorem aligned_stencil_split (n : ℕ) (f : ℕ → ℝ) :
    let l := (n:ℝ)+4
    alignedNewtonianPlus l * f (n+5) - alignedNewtonianMinus l * f (n+3) =
      alignedStencilSplit (alignedNewtonianPlus l) (alignedNewtonianMinus l)
        (f (n+5)) (f (n+4)) (f (n+3)) ∧
    alignedCDMPlus l * f (n+6) - alignedCDMMinus l * f (n+2) +
        alignedCDMPreserving l * f (n+4) =
      alignedStencilSplit (alignedCDMPlus l) (alignedCDMMinus l)
        (f (n+6)) (f (n+4)) (f (n+2)) + alignedCDMPreserving l * f (n+4) := by
  dsimp only [alignedStencilSplit]
  constructor <;> ring

/-- Width times the centred first-difference weight, divided by target rank, tends
to one in each threading. Widths are two for the Newtonian stencil and four for CDM. -/
theorem aligned_stencil_width_limits :
    Tendsto (fun n : ℕ => 2 * ((alignedNewtonianPlus n + alignedNewtonianMinus n)/2) / (n:ℝ))
      atTop (𝓝 (1:ℝ)) ∧
    Tendsto (fun n : ℕ => 4 * ((alignedCDMPlus n + alignedCDMMinus n)/2) / (n:ℝ))
      atTop (𝓝 (1:ℝ)) := by
  have ratio (a b : ℝ) (d : ℝ) (hd : d ≠ 0) :
      Tendsto (fun n : ℕ => (a+1*(n:ℝ))/(b+d*(n:ℝ))) atTop (𝓝 (1/d)) :=
    RCLike.tendsto_add_mul_div_add_mul_atTop_nhds a b 1 hd
  have np := (ratio 1 3 2 (by norm_num)).mul (ratio 2 0 1 (by norm_num))
  have nm := (ratio (-1) (-1) 2 (by norm_num)).mul (ratio 0 0 1 (by norm_num))
  have cp := ((ratio 1 3 2 (by norm_num)).mul (ratio 2 5 2 (by norm_num))).mul
    (ratio 3 0 1 (by norm_num))
  have cm := ((ratio (-1) (-1) 2 (by norm_num)).mul (ratio (-2) (-3) 2 (by norm_num))).mul
    (ratio 0 0 1 (by norm_num))
  constructor
  · convert np.add nm using 1
    · funext n
      simp only [alignedNewtonianPlus, alignedNewtonianMinus, div_eq_mul_inv, mul_inv_rev]
      ring
    · norm_num
  · have twice := (cp.add cm).add (cp.add cm)
    convert twice using 1
    · funext n
      simp only [alignedCDMPlus, alignedCDMMinus, div_eq_mul_inv, mul_inv_rev]
      ring
    · norm_num

end CMBLean
