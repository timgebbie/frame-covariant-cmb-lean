import CMBLean.BasisTransport

noncomputable section
namespace CMBLean
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Orthogonal contraction is independent of the orthonormal basis, even without symmetry. -/
theorem orthonormal_bilinear_contraction {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] {d e : ℕ}
    (B : V →L[ℝ] V →L[ℝ] F)
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin e) ℝ V) :
    (∑ i, B (b i) (b i)) = ∑ j, B (c j) (c j) := by
  have hfirst (i : Fin d) :
      B (b i) (b i) = ∑ j, inner (𝕜 := ℝ) (c j) (b i) • B (c j) (b i) := by
    have h := congrArg (fun v => B v (b i)) (c.sum_repr' (b i))
    simpa only [map_sum, map_smul, ContinuousLinearMap.sum_apply,
      ContinuousLinearMap.smul_apply] using h.symm
  have hsecond (j : Fin e) :
      (∑ i, inner (𝕜 := ℝ) (c j) (b i) • B (c j) (b i)) = B (c j) (c j) := by
    have h := congrArg (fun v => B (c j) v) (b.sum_repr' (c j))
    simpa only [map_sum, map_smul, real_inner_comm] using h
  calc
    _ = ∑ i, ∑ j, inner (𝕜 := ℝ) (c j) (b i) • B (c j) (b i) :=
      Finset.sum_congr rfl (fun i _ => hfirst i)
    _ = ∑ j, ∑ i, inner (𝕜 := ℝ) (c j) (b i) • B (c j) (b i) := Finset.sum_comm
    _ = ∑ j, B (c j) (c j) := Finset.sum_congr rfl (fun j _ => hsecond j)

/-- Contract the first two slots with the positive-definite rest-space metric. -/
def tensorMetricTrace {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ) :
    ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ :=
  ∑ i, (T.curryLeft (b i)).curryLeft (b i)

theorem tensor_metric_trace_apply {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (x : Fin n → V) :
    tensorMetricTrace b T x = ∑ i, T (Fin.cons (b i) (Fin.cons (b i) x)) := by
  simp only [tensorMetricTrace, ContinuousMultilinearMap.sum_apply,
    ContinuousMultilinearMap.curryLeft_apply]

theorem tensor_metric_trace_symmetric {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ)
    (hT : SlotSymmetric T) : SlotSymmetric (tensorMetricTrace b T) := by
  apply slot_symmetric_sum
  intro i
  exact symmetric_curry_left _ (symmetric_curry_left T hT (b i)) (b i)

theorem tensor_metric_trace_basis_independent {n d e : ℕ}
    (b : OrthonormalBasis (Fin d) ℝ V) (c : OrthonormalBasis (Fin e) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ) :
    tensorMetricTrace b T = tensorMetricTrace c T := by
  let B : V →L[ℝ] V →L[ℝ] ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ :=
    (continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin (n + 1) => V) ℝ
      ).toLinearIsometry.toContinuousLinearMap.comp T.curryLeft
  exact orthonormal_bilinear_contraction B b c

theorem tensor_metric_trace_diagonal {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ) (x : V) :
    diagonal (tensorMetricTrace b T) x =
      ∑ i, T (Fin.cons (b i) (Fin.cons (b i) (fun _ : Fin n => x))) :=
  tensor_metric_trace_apply b T (fun _ => x)

theorem tensor_metric_trace_add {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T S : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ) :
    tensorMetricTrace b (T + S) = tensorMetricTrace b T + tensorMetricTrace b S := by
  ext x
  simp only [tensor_metric_trace_apply, ContinuousMultilinearMap.add_apply,
    Finset.sum_add_distrib]

theorem tensor_metric_trace_smul {n d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (n + 2) => V) ℝ) (a : ℝ) :
    tensorMetricTrace b (a • T) = a • tensorMetricTrace b T := by
  ext x
  simp only [tensor_metric_trace_apply, ContinuousMultilinearMap.smul_apply,
    Finset.smul_sum]

end CMBLean

