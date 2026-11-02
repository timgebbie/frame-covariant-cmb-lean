import CMBLean.PolynomialCalculus

noncomputable section
namespace CMBLean
open MvPolynomial

/-- The squared Euclidean radius in three orthonormal coordinates. -/
def radiusSquared : MvPolynomial (Fin 3) ℝ := ∑ i, X i ^ 2

/-- The linear polynomial associated with a fixed rest-space vector. -/
def linearPolynomial (v : Fin 3 → ℝ) : MvPolynomial (Fin 3) ℝ :=
  ∑ i, C (v i) * X i

/-- Differentiation in a constant coordinate direction. -/
def constantDirection (v : Fin 3 → ℝ) (p : MvPolynomial (Fin 3) ℝ) :=
  formalDirection p (fun i => C (v i))

theorem polynomial_partials_commute {d : ℕ} (p : MvPolynomial (Fin d) ℝ)
    (i j : Fin d) : pderiv i (pderiv j p) = pderiv j (pderiv i p) := by
  classical
  by_cases hij : i = j
  · subst j
    rfl
  induction p using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq => simp only [map_add, hp, hq]
  | mul_X p k hp =>
      by_cases hi : k = i <;> by_cases hj : k = j <;>
        simp [pderiv_mul, pderiv_X, Pi.single_apply, hi, hj, hij, Ne.symm hij, hp] <;> ring

theorem constant_direction_homogeneous (n : ℕ) (v : Fin 3 → ℝ)
    (p : MvPolynomial (Fin 3) ℝ) (hp : p.IsHomogeneous (n + 1)) :
    (constantDirection v p).IsHomogeneous n := by
  unfold constantDirection formalDirection
  apply IsHomogeneous.sum
  intro i hi
  simpa using hp.pderiv.C_mul (v i)

theorem laplacian_constant_direction (v : Fin 3 → ℝ)
    (p : MvPolynomial (Fin 3) ℝ) :
    coordinateLaplacian (constantDirection v p) =
      constantDirection v (coordinateLaplacian p) := by
  unfold coordinateLaplacian constantDirection formalDirection
  simp only [map_sum, pderiv_C_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  congr 1
  rw [polynomial_partials_commute p j i,
    polynomial_partials_commute (pderiv j p) j i]

theorem laplacian_linear_product (v : Fin 3 → ℝ)
    (p : MvPolynomial (Fin 3) ℝ) :
    coordinateLaplacian (linearPolynomial v * p) =
      linearPolynomial v * coordinateLaplacian p + 2 * constantDirection v p := by
  simp [coordinateLaplacian, linearPolynomial, constantDirection, formalDirection,
    Fin.sum_univ_succ, pderiv_mul, pderiv_C_mul, map_add]
  ring

private theorem laplacian_radius_product_raw (p : MvPolynomial (Fin 3) ℝ) :
    coordinateLaplacian (radiusSquared * p) =
      radiusSquared * coordinateLaplacian p + 4 * formalDirection p X + 6 * p := by
  have htwo (i : Fin 3) : pderiv i (2 : MvPolynomial (Fin 3) ℝ) = 0 := by
    rw [show (2 : MvPolynomial (Fin 3) ℝ) = C (2 : ℝ) by simp only [map_ofNat]]
    simp
  simp [coordinateLaplacian, radiusSquared, formalDirection,
    Fin.sum_univ_succ, pderiv_mul, pderiv_pow, map_add, htwo]
  ring

theorem laplacian_radius_product (n : ℕ) (p : MvPolynomial (Fin 3) ℝ)
    (hp : p.IsHomogeneous n) :
    coordinateLaplacian (radiusSquared * p) =
      radiusSquared * coordinateLaplacian p + C (4 * (n : ℝ) + 6) * p := by
  rw [laplacian_radius_product_raw, formal_direction_radial n p hp]
  simp only [nsmul_eq_mul, map_add, map_mul, map_natCast, map_ofNat]
  ring

/-- Harmonic raising candidate for an input of degree n+1. Its relation to
the independently constructed tensor STF projector is a separate obligation. -/
def harmonicRaise (n : ℕ) (v : Fin 3 → ℝ) (p : MvPolynomial (Fin 3) ℝ) :
    MvPolynomial (Fin 3) ℝ :=
  linearPolynomial v * p -
    C (1 / (2 * (n : ℝ) + 3)) * (radiusSquared * constantDirection v p)

theorem harmonic_raise_homogeneous (n : ℕ) (v : Fin 3 → ℝ)
    (p : MvPolynomial (Fin 3) ℝ) (hp : p.IsHomogeneous (n + 1)) :
    (harmonicRaise n v p).IsHomogeneous (n + 2) := by
  have hl : (linearPolynomial v).IsHomogeneous 1 := by
    apply IsHomogeneous.sum
    intro i hi
    exact (isHomogeneous_X ℝ i).C_mul (v i)
  have hr : radiusSquared.IsHomogeneous 2 := by
    apply IsHomogeneous.sum
    intro i hi
    exact (isHomogeneous_X ℝ i).pow 2
  unfold harmonicRaise
  apply IsHomogeneous.sub
  · simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using hl.mul hp
  · simpa [Nat.add_comm] using
      (hr.mul (constant_direction_homogeneous n v p hp)).C_mul (1 / (2 * (n : ℝ) + 3))

theorem harmonic_raise_harmonic (n : ℕ) (v : Fin 3 → ℝ)
    (p : MvPolynomial (Fin 3) ℝ) (hp : p.IsHomogeneous (n + 1))
    (hh : coordinateLaplacian p = 0) :
    coordinateLaplacian (harmonicRaise n v p) = 0 := by
  have hd : coordinateLaplacian (constantDirection v p) = 0 := by
    rw [laplacian_constant_direction, hh]
    simp [constantDirection, formalDirection]
  have hc : (1 / (2 * (n : ℝ) + 3)) * (4 * (n : ℝ) + 6) = 2 := by
    field_simp [show 2 * (n : ℝ) + 3 ≠ 0 by positivity]
    <;> ring
  have hsub (a b : MvPolynomial (Fin 3) ℝ) :
      coordinateLaplacian (a - b) = coordinateLaplacian a - coordinateLaplacian b := by
    simp [coordinateLaplacian, map_sub, Finset.sum_sub_distrib]
  have hC (a : ℝ) (b : MvPolynomial (Fin 3) ℝ) :
      coordinateLaplacian (C a * b) = C a * coordinateLaplacian b := by
    simp [coordinateLaplacian, pderiv_C_mul, Finset.mul_sum]
  rw [harmonicRaise, hsub, hC, laplacian_linear_product,
    laplacian_radius_product n _ (constant_direction_homogeneous n v p hp), hh, hd]
  simp only [mul_zero, zero_add, add_zero, ← mul_assoc, ← map_mul, hc, map_ofNat,
    sub_self]

theorem harmonic_raise_eval_split (n : ℕ) (v x : Fin 3 → ℝ)
    (p : MvPolynomial (Fin 3) ℝ) :
    (∑ i, v i * x i) * eval x p = eval x (harmonicRaise n v p) +
      (1 / (2 * (n : ℝ) + 3)) * (∑ i, x i ^ 2) * eval x (constantDirection v p) := by
  simp [harmonicRaise, linearPolynomial, radiusSquared]
  ring

theorem harmonic_raise_unit_split (n : ℕ) (v x : Fin 3 → ℝ)
    (p : MvPolynomial (Fin 3) ℝ) (hx : ∑ i, x i ^ 2 = 1) :
    (∑ i, v i * x i) * eval x p = eval x (harmonicRaise n v p) +
      (1 / (2 * (n : ℝ) + 3)) * eval x (constantDirection v p) := by
  simpa only [hx, mul_one] using harmonic_raise_eval_split n v x p

theorem harmonic_raise_unique_tensor {V : Type*} [NormedAddCommGroup V]
    [InnerProductSpace ℝ V] (b : OrthonormalBasis (Fin 3) ℝ V)
    (n : ℕ) (v : Fin 3 → ℝ) (p : MvPolynomial (Fin 3) ℝ)
    (hp : p.IsHomogeneous (n + 1)) (hh : coordinateLaplacian p = 0) :
    ∃! T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ,
      SlotSymmetric T ∧ tensorPolynomial T b.toBasis = harmonicRaise n v p ∧
        tensorMetricTrace b T = 0 :=
  homogeneous_formal_harmonic_unique_tensor b _
    (harmonic_raise_homogeneous n v p hp) (harmonic_raise_harmonic n v p hp hh)

end CMBLean
