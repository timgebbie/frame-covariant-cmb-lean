import CMBLean.HarmonicProjection

noncomputable section
namespace CMBLean
open MvPolynomial
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Formal constant coordinate differentiation agrees with the actual
directional derivative in the represented rest-space vector. -/
theorem constant_direction_basis_derivative
    (b : OrthonormalBasis (Fin 3) ℝ V)
    (p : MvPolynomial (Fin 3) ℝ) (x K : V) :
    basisPolynomial b (constantDirection (fun i => inner (𝕜 := ℝ) (b i) K) p) x =
      (fderiv ℝ (basisPolynomial b p) x) K := by
  have h := (polynomial_linear_eval_hasFDerivAt p
    (fun i => innerSL ℝ (b i)) x).fderiv
  have he := congrArg (fun D : V →L[ℝ] ℝ => D K) h
  simpa [basisPolynomial, constantDirection, formalDirection,
    ContinuousLinearMap.sum_apply, ContinuousLinearMap.smul_apply,
    smul_eq_mul, mul_comm] using he.symm

/-- The rank factor comes from symmetry of the actual tensor. -/
theorem tensor_constant_direction_rank_factor {n : ℕ}
    (b : OrthonormalBasis (Fin 3) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 1) => V) ℝ)
    (hT : SlotSymmetric T) (x K : V) :
    basisPolynomial b
      (constantDirection (fun i => inner (𝕜 := ℝ) (b i) K)
        (tensorPolynomial T b)) x =
      ((n + 1 : ℕ) : ℝ) * T (Function.update (fun _ => x) 0 K) := by
  rw [constant_direction_basis_derivative]
  have hf : basisPolynomial b (tensorPolynomial T b) = diagonal T :=
    funext (tensor_polynomial_inner_eval b T)
  rw [hf, symmetric_diagonal_derivative T hT x K 0]
  simp only [nsmul_eq_mul]

/-- Degree-zero inputs have no derivative correction. -/
theorem constant_direction_degree_zero (v : Fin 3 → ℝ)
    (p : MvPolynomial (Fin 3) ℝ) (hp : p.IsHomogeneous 0) :
    constantDirection v p = 0 := by
  have hc : p = C (coeff 0 p) := totalDegree_eq_zero_iff_eq_C.mp
    ((totalDegree_zero_iff_isHomogeneous (Fin 3)).mpr hp)
  rw [hc]
  simp [constantDirection, formalDirection]

/-- The degree-zero raising boundary is a linear product, handled separately
from the positive-degree harmonicRaise parameterization. -/
theorem linear_product_degree_zero_homogeneous (v : Fin 3 → ℝ)
    (p : MvPolynomial (Fin 3) ℝ) (hp : p.IsHomogeneous 0) :
    (linearPolynomial v * p).IsHomogeneous 1 := by
  have hl : (linearPolynomial v).IsHomogeneous 1 := by
    apply IsHomogeneous.sum
    intro i hi
    exact (isHomogeneous_X ℝ i).C_mul (v i)
  simpa using hl.mul hp

theorem linear_product_degree_zero_harmonic (v : Fin 3 → ℝ)
    (p : MvPolynomial (Fin 3) ℝ) (hp : p.IsHomogeneous 0) :
    coordinateLaplacian (linearPolynomial v * p) = 0 :=
  coordinate_laplacian_degree_one _
    (linear_product_degree_zero_homogeneous v p hp)

/-- Evaluating the independent STF projection recovers the rank-dependent
metric correction for a symmetric linear-product representative. -/
theorem tensor_raise_projector_rank_factor {n : ℕ}
    (b : OrthonormalBasis (Fin 3) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 1) => V) ℝ)
    (hT : SlotSymmetric T) (hh : coordinateLaplacian (tensorPolynomial T b) = 0)
    (K x : V) (A : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hA : SlotSymmetric A)
    (hAp : tensorPolynomial A b =
      linearPolynomial (fun i => inner (𝕜 := ℝ) (b i) K) * tensorPolynomial T b) :
    diagonal (tensorPSTFIn b A) x =
      inner (𝕜 := ℝ) K x * diagonal T x -
        (((n : ℝ) + 1) / (2 * (n : ℝ) + 3)) * inner (𝕜 := ℝ) x x *
          T (Function.update (fun _ => x) 0 K) := by
  let v := fun i : Fin 3 => inner (𝕜 := ℝ) (b i) K
  let y := fun i : Fin 3 => inner (𝕜 := ℝ) (b i) x
  have hp := harmonic_raise_projector_polynomial b n v (tensorPolynomial T b)
    (tensor_polynomial_homogeneous T b) hh A hA hAp
  rw [← tensor_polynomial_inner_eval b (tensorPSTFIn b A) x, hp]
  have hd : (∑ i, v i * y i) = inner (𝕜 := ℝ) K x := by
    simpa only [v, y, real_inner_comm K] using b.sum_inner_mul_inner K x
  have hr : (∑ i, y i ^ 2) = inner (𝕜 := ℝ) x x := by
    simpa only [y, real_inner_comm x, pow_two] using b.sum_inner_mul_inner x x
  have split := harmonic_raise_eval_split n v y (tensorPolynomial T b)
  change (∑ i, v i * y i) * basisPolynomial b (tensorPolynomial T b) x =
    basisPolynomial b (harmonicRaise n v (tensorPolynomial T b)) x +
    (1 / (2 * (n : ℝ) + 3)) * (∑ i, y i ^ 2) *
      basisPolynomial b (constantDirection v (tensorPolynomial T b)) x at split
  rw [hd, hr, tensor_polynomial_inner_eval,
    tensor_constant_direction_rank_factor b T hT x K] at split
  simp only [Nat.cast_add, Nat.cast_one, div_eq_mul_inv, one_mul] at split ⊢
  linear_combination -split

end CMBLean
