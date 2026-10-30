import CMBLean.PolynomialCalculus
import Mathlib.Analysis.InnerProductSpace.Projection

noncomputable section
namespace CMBLean

/-- Rank-n component arrays with their Euclidean (component-contraction) inner product. -/
abbrev TensorCoordinates (n d : ℕ) := EuclideanSpace ℝ (Fin n → Fin d)

def CoordinateSymmetric {n d : ℕ} (A : TensorCoordinates n d) : Prop :=
  ∀ s : Equiv.Perm (Fin n), ∀ a : Fin n → Fin d, A (fun i => a (s i)) = A a

/-- Every contraction in a pair of distinct slots vanishes. -/
def CoordinateTraceFree {n d : ℕ} (A : TensorCoordinates n d) : Prop :=
  ∀ i j : Fin n, i ≠ j → ∀ a : Fin n → Fin d,
    (∑ k : Fin d, A (Function.update (Function.update a i k) j k)) = 0

/-- The subspace is specified by permutation symmetry and actual metric contractions. -/
def coordinateSTFSubspace (n d : ℕ) : Submodule ℝ (TensorCoordinates n d) where
  carrier := {A | CoordinateSymmetric A ∧ CoordinateTraceFree A}
  zero_mem' := by
    constructor
    · intro s a
      rfl
    · intro i j hij a
      change (∑ _ : Fin d, (0 : ℝ)) = 0
      simp
  add_mem' := by
    intro A B hA hB
    constructor
    · intro s a
      change A (fun i => a (s i)) + B (fun i => a (s i)) = A a + B a
      rw [hA.1 s a, hB.1 s a]
    · intro i j hij a
      change (∑ k : Fin d, (A (Function.update (Function.update a i k) j k) +
        B (Function.update (Function.update a i k) j k))) = 0
      rw [Finset.sum_add_distrib, hA.2 i j hij a, hB.2 i j hij a, add_zero]
  smul_mem' := by
    intro c A hA
    constructor
    · intro s a
      change c * A (fun i => a (s i)) = c * A a
      rw [hA.1 s a]
    · intro i j hij a
      change (∑ k : Fin d, c * A (Function.update (Function.update a i k) j k)) = 0
      rw [← Finset.mul_sum, hA.2 i j hij a, mul_zero]

/-- Orthogonal projection onto the independently specified STF subspace. -/
def coordinatePSTF {n d : ℕ} : TensorCoordinates n d →L[ℝ] TensorCoordinates n d :=
  (coordinateSTFSubspace n d).subtypeL.comp (coordinateSTFSubspace n d).orthogonalProjection

theorem coordinate_pstf_stf {n d : ℕ} (A : TensorCoordinates n d) :
    CoordinateSymmetric (coordinatePSTF A) ∧ CoordinateTraceFree (coordinatePSTF A) :=
  ((coordinateSTFSubspace n d).orthogonalProjection A).property

theorem coordinate_pstf_add {n d : ℕ} (A B : TensorCoordinates n d) :
    coordinatePSTF (A + B) = coordinatePSTF A + coordinatePSTF B :=
  map_add coordinatePSTF A B

theorem coordinate_pstf_smul {n d : ℕ} (c : ℝ) (A : TensorCoordinates n d) :
    coordinatePSTF (c • A) = c • coordinatePSTF A :=
  map_smul coordinatePSTF c A

theorem coordinate_pstf_fixed_iff {n d : ℕ} (A : TensorCoordinates n d) :
    coordinatePSTF A = A ↔ CoordinateSymmetric A ∧ CoordinateTraceFree A :=
  Submodule.orthogonalProjection_eq_self_iff

theorem coordinate_pstf_idempotent {n d : ℕ} (A : TensorCoordinates n d) :
    coordinatePSTF (coordinatePSTF A) = coordinatePSTF A :=
  (coordinate_pstf_fixed_iff _).2 (coordinate_pstf_stf A)

theorem coordinate_pstf_residual_orthogonal {n d : ℕ} (A S : TensorCoordinates n d)
    (hS : CoordinateSymmetric S ∧ CoordinateTraceFree S) :
    inner (𝕜 := ℝ) (A - coordinatePSTF A) S = 0 :=
  Submodule.orthogonalProjection_inner_eq_zero (K := coordinateSTFSubspace n d) A S hS

theorem coordinate_pstf_unique {n d : ℕ} (A S : TensorCoordinates n d)
    (hS : CoordinateSymmetric S ∧ CoordinateTraceFree S)
    (horth : ∀ B : TensorCoordinates n d,
      CoordinateSymmetric B ∧ CoordinateTraceFree B → inner (𝕜 := ℝ) (A - S) B = 0) :
    coordinatePSTF A = S :=
  Submodule.eq_orthogonalProjection_of_mem_of_inner_eq_zero
    (K := coordinateSTFSubspace n d) hS horth

theorem coordinate_pstf_self_adjoint {n d : ℕ} (A B : TensorCoordinates n d) :
    inner (𝕜 := ℝ) (coordinatePSTF A) B = inner (𝕜 := ℝ) A (coordinatePSTF B) :=
  Submodule.inner_orthogonalProjection_left_eq_right (coordinateSTFSubspace n d) A B

theorem coordinate_pstf_contraction {n d : ℕ} (A S : TensorCoordinates n d)
    (hS : CoordinateSymmetric S ∧ CoordinateTraceFree S) :
    (∑ a : Fin n → Fin d, S a * coordinatePSTF A a) = ∑ a : Fin n → Fin d, S a * A a := by
  have h := coordinate_pstf_residual_orthogonal A S hS
  rw [inner_sub_left, sub_eq_zero] at h
  simpa [PiLp.inner_apply, mul_comm] using h.symm

/-- Components of the plain product of one vector, including the empty product at rank zero. -/
def coordinatePlainProduct (n : ℕ) {d : ℕ} (e : Fin d → ℝ) : TensorCoordinates n d :=
  (WithLp.equiv 2 _).symm (fun a => ∏ i : Fin n, e (a i))

theorem coordinate_pstf_plain_product {n d : ℕ} (S : TensorCoordinates n d)
    (hS : CoordinateSymmetric S ∧ CoordinateTraceFree S) (e : Fin d → ℝ) :
    (∑ a : Fin n → Fin d, S a * coordinatePSTF (coordinatePlainProduct n e) a) =
      ∑ a : Fin n → Fin d, S a * ∏ i : Fin n, e (a i) :=
  coordinate_pstf_contraction (coordinatePlainProduct n e) S hS

theorem coordinate_pstf_low_rank {n d : ℕ} (hn : n ≤ 1) (A : TensorCoordinates n d) :
    coordinatePSTF A = A := by
  letI : Subsingleton (Fin n) := ⟨fun i j => Fin.ext (by omega)⟩
  apply (coordinate_pstf_fixed_iff A).2
  constructor
  · intro s a
    have h : (fun i => a (s i)) = a := funext (fun i => congrArg a (Subsingleton.elim (s i) i))
    rw [h]
  · intro i j hij a
    exact False.elim (hij (Subsingleton.elim i j))

end CMBLean
