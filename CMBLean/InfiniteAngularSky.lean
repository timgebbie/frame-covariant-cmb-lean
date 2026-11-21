import CMBLean.FiniteAngularSky
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Topology.UniformSpace.LocallyUniformConvergence

noncomputable section
namespace CMBLean
open Filter Metric
open scoped Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

/-- On a parameter ball, one summable value and locally uniform convergence of
the derivative partial sums suffice for differentiation at every point. -/
theorem chart_series_derivative {a : E} {R : ℝ} {f : ℕ → E → ℝ}
    {L : ℕ → E → E →L[ℝ] ℝ} {D : E → E →L[ℝ] ℝ}
    (hf : ∀ i y, y ∈ ball a R → HasFDerivAt (f i) (L i y) y)
    (ha : Summable (fun i => f i a))
    (hL : TendstoLocallyUniformlyOn (fun (s : Finset ℕ) y => ∑ i ∈ s, L i y)
      D atTop (ball a R)) {x : E} (hx : x ∈ ball a R) :
    Summable (fun i => f i x) ∧ HasFDerivAt (fun y => ∑' i, f i y) (D x) x := by
  have hd (s : Finset ℕ) (y : E) (hy : y ∈ ball a R) :=
    HasFDerivAt.sum (u := s) (fun i _ => hf i y hy)
  have hsum (y : E) (hy : y ∈ ball a R) : Summable (fun i => f i y) := by
    obtain ⟨r, hyr, hr⟩ := exists_between (mem_ball.mp hy)
    have hsub : closedBall a r ⊆ ball a R := closedBall_subset_ball hr
    have hu := (tendstoLocallyUniformlyOn_iff_forall_isCompact isOpen_ball).1 hL
      (closedBall a r) hsub (isCompact_closedBall a r)
    have hsmall : ball a r ⊆ ball a R := fun z hz => hsub (ball_subset_closedBall hz)
    have hrpos : 0 < r := lt_of_le_of_lt dist_nonneg hyr
    rw [summable_iff_cauchySeq_finset] at ha ⊢
    exact cauchy_map_of_uniformCauchySeqOn_fderiv (f := fun (s : Finset ℕ) z => ∑ i ∈ s, f i z)
      isOpen_ball (convex_ball a r).isPreconnected
      (hu.mono ball_subset_closedBall).uniformCauchySeqOn
      (fun s z hz => hd s z (hsmall hz)) (mem_ball_self hrpos) (mem_ball.mpr hyr) ha
  exact ⟨hsum x hx, hasFDerivAt_of_tendstoLocallyUniformlyOn isOpen_ball hL hd
    (fun y hy => (hsum y hy).hasSum) hx⟩

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The derivative of the infinite PSTF sky in a unit-sphere parametrisation,
evaluated on a parameter vector whose image is the screened direction. -/
theorem infinite_pstf_sky_screen_derivative {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : (n : ℕ) → ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ)
    (hT : ∀ n, tensorPSTFIn b (T n) = T n) (c : ℝ)
    (φ : E → sphere (0 : V) 1) (J : E → E →L[ℝ] V) {a x : E} {R : ℝ}
    (hφ : ∀ y ∈ ball a R, HasFDerivAt (fun z => (φ z : V)) (J y) y)
    (ha : Summable (fun n => diagonal (T n) (φ a)))
    (D : E → E →L[ℝ] ℝ)
    (hD : TendstoLocallyUniformlyOn (fun (s : Finset ℕ) y =>
      ∑ n ∈ s, (diagonalDeriv (T n) (φ y)).comp (J y)) D atTop (ball a R))
    (hx : x ∈ ball a R) (v : E) (K : V) (hv : J x v = screen (φ x : V) K) :
    HasFDerivAt (fun y => c + ∑' n, tensorPairing b (angularPSTF b (n+1) (φ y)) (T n))
      (D x) x ∧
    HasSum (fun n => (n+1) • tensorPairing b (angularPSTF b n (φ x)) ((T n).curryLeft K) -
      inner (𝕜 := ℝ) (φ x : V) K * ((n+1) • tensorPairing b (angularPSTF b (n+1) (φ x)) (T n)))
      (D x v) := by
  have hd (n : ℕ) (y : E) (hy : y ∈ ball a R) :=
    (diagonal_hasFDerivAt (T n) (φ y)).comp y (hφ y hy)
  have hs := chart_series_derivative (f := fun n y => diagonal (T n) (φ y)) hd ha hD hx
  constructor
  · have hp (n : ℕ) (y : E) := angular_pstf_pairing b (T n) (hT n) (φ y : V)
    simpa only [hp] using hs.2.const_add c
  · have hsum : HasSum (fun n => (diagonalDeriv (T n) (φ x)).comp (J x)) (D x) :=
      hD.tendsto_at hx
    have hterm (n : ℕ) := pstf_sky_screen_derivative b (T n) (hT n) (φ x) K
    simpa only [ContinuousLinearMap.apply_apply, ContinuousLinearMap.comp_apply, hv,
      ← diagonal_fderiv, hterm] using hsum.mapL (ContinuousLinearMap.apply ℝ ℝ v)

/-- Equation (26) with the two infinite sums written separately.
Summability of the radial correction suffices for both sums to exist. -/
theorem infinite_pstf_sky_screen_split {d : ℕ} (b : OrthonormalBasis (Fin d) ℝ V)
    (T : (n : ℕ) → ContinuousMultilinearMap ℝ (fun _ : Fin (n+1) => V) ℝ)
    (hT : ∀ n, tensorPSTFIn b (T n) = T n) (c : ℝ)
    (φ : E → sphere (0 : V) 1) (J : E → E →L[ℝ] V) {a x : E} {R : ℝ}
    (hφ : ∀ y ∈ ball a R, HasFDerivAt (fun z => (φ z : V)) (J y) y)
    (ha : Summable (fun n => diagonal (T n) (φ a)))
    (D : E → E →L[ℝ] ℝ)
    (hD : TendstoLocallyUniformlyOn (fun (s : Finset ℕ) y =>
      ∑ n ∈ s, (diagonalDeriv (T n) (φ y)).comp (J y)) D atTop (ball a R))
    (hx : x ∈ ball a R) (v : E) (K : V) (hv : J x v = screen (φ x : V) K)
    (hr : Summable (fun n => inner (𝕜 := ℝ) (φ x : V) K * ((n+1) • tensorPairing b (angularPSTF b (n+1) (φ x)) (T n)))) :
    Summable (fun n => (n+1) • tensorPairing b (angularPSTF b n (φ x)) ((T n).curryLeft K)) ∧
      (fderiv ℝ (fun y => c + ∑' n, tensorPairing b (angularPSTF b (n+1) (φ y)) (T n)) x) v =
        (∑' n, (n+1) • tensorPairing b (angularPSTF b n (φ x)) ((T n).curryLeft K)) -
        (∑' n, inner (𝕜 := ℝ) (φ x : V) K * ((n+1) • tensorPairing b (angularPSTF b (n+1) (φ x)) (T n))) := by
  obtain ⟨hd, hdiff⟩ := infinite_pstf_sky_screen_derivative b T hT c φ J hφ ha D hD hx v K hv
  have hfirst := hdiff.add hr.hasSum
  simp only [sub_add_cancel] at hfirst
  exact ⟨hfirst.summable, by rw [hd.fderiv, hfirst.tsum_eq]; abel⟩

end CMBLean
