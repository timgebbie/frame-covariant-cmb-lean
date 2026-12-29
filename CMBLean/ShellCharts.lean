import CMBLean.FixedEndpoint
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-! Paper 1 v5, App. I, Eq. (I1). Work at a point of a common open
overlap. S is an intrinsic coordinate model for the physical shell, so
the inverse laws below never require an open set of ambient null vectors.
The affine spray is supplied once, in S coordinates. -/

noncomputable section
namespace CMBLean
open Filter
open scoped Topology

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
variable {g : V →L[ℝ] V →L[ℝ] ℝ} {p : V}

/-- Reading a positive energy and a spatial direction after writing them. -/
theorem shell_read_write (u e : V) (E : ℝ) (hu : g u u = -1)
    (he : g e u = 0) (hE : 0 < E) :
    readPhoton g u (writePhoton u (E, e)) = (E, e) := by
  have h : photonEnergy g (writePhoton u (E, e)) u = E := by
    simp [photonEnergy, writePhoton, hu, he]
  unfold readPhoton
  rw [h]
  simp [photonDirection, writePhoton, smul_smul, inv_mul_cancel₀ hE.ne']

/-- The two readings of one nonzero future-null momentum reconstruct it
exactly. Both spatial directions have unit length in their own frames. -/
theorem shell_common_momentum (c n : RayObserver g p)
    (hs : ∀ x y, g x y = g y x) (hn : g p p = 0) :
    writePhoton c.u (readPhoton g c.u p) = p ∧
    writePhoton n.u (readPhoton g n.u p) = p ∧
    g (readPhoton g c.u p).2 c.u = 0 ∧
    g (readPhoton g n.u p).2 n.u = 0 ∧
    g (readPhoton g c.u p).2 (readPhoton g c.u p).2 = 1 ∧
    g (readPhoton g n.u p).2 (readPhoton g n.u p).2 = 1 := by
  obtain ⟨hc, ac, bc⟩ := observer_read_write c hs hn
  obtain ⟨hw, an, bn⟩ := observer_read_write n hs hn
  exact ⟨hc, hw, ac, an, bc, bn⟩

variable {S C N : Type*}
  [NormedAddCommGroup S] [NormedSpace ℝ S]
  [NormedAddCommGroup C] [NormedSpace ℝ C]
  [NormedAddCommGroup N] [NormedSpace ℝ N]

/-- q writes a threading label into the common shell chart and r reads it.
The two identities need hold only near the indicated points. -/
structure ShellChartAt (q : C → S) (r : S → C) (y : S) : Prop where
  writeDiff : DifferentiableAt ℝ q (r y)
  readDiff : DifferentiableAt ℝ r y
  writeRead : q ∘ r =ᶠ[𝓝 y] id
  readWrite : r ∘ q =ᶠ[𝓝 (r y)] id

variable {q : C → S} {r : S → C} {Q : N → S} {R : S → N} {y : S}

/-- Intrinsic tangent components of the same affine vector in a threading. -/
def shellLift (r : S → C) (y Y : S) : C := fderiv ℝ r y Y

/-- Action on a test field at a labelled point. -/
def shellAction (f : C → ℝ) (x v : C) : ℝ := fderiv ℝ f x v

theorem shell_chart_point (c : ShellChartAt q r y) : q (r y) = y :=
  c.writeRead.eq_of_nhds

theorem shell_transition_point (c : ShellChartAt q r y) (R : S → N) :
    (R ∘ q) (r y) = R y :=
  congrArg R (shell_chart_point c)

theorem shell_transition_inverse (c : ShellChartAt q r y) (n : ShellChartAt Q R y) :
    (r ∘ Q) ((R ∘ q) (r y)) = r y := by
  rw [shell_transition_point c R, shell_transition_point n r]

/-- Differentiate the local inverse identity before applying it to Y. -/
theorem shell_lift_writes (c : ShellChartAt q r y) (Y : S) :
    fderiv ℝ q (r y) (shellLift r y Y) = Y := by
  have h := c.writeRead.fderiv_eq (𝕜 := ℝ)
  rw [fderiv_comp y c.writeDiff c.readDiff, fderiv_id] at h
  exact DFunLike.congr_fun h Y

theorem shell_lift_reads (c : ShellChartAt q r y) (v : C) :
    shellLift r y (fderiv ℝ q (r y) v) = v := by
  have hr : DifferentiableAt ℝ r (q (r y)) := by
    rw [shell_chart_point c]
    exact c.readDiff
  have h := c.readWrite.fderiv_eq (𝕜 := ℝ)
  rw [fderiv_comp (r y) hr c.writeDiff, shell_chart_point c, fderiv_id] at h
  exact DFunLike.congr_fun h v

theorem shell_lift_unique (c : ShellChartAt q r y) (v : C) (Y : S) :
    fderiv ℝ q (r y) v = Y ↔ v = shellLift r y Y := by
  constructor
  · intro hv
    rw [← hv, shell_lift_reads c]
  · intro hv
    rw [hv, shell_lift_writes c]

theorem shell_transition_diff (c : ShellChartAt q r y) (n : ShellChartAt Q R y) :
    DifferentiableAt ℝ (R ∘ q) (r y) := by
  have h : DifferentiableAt ℝ R (q (r y)) := by
    rw [shell_chart_point c]
    exact n.readDiff
  exact h.comp (r y) c.writeDiff

/-- The two sprays are computed separately from Y. Their transformation
law is a consequence of the chain rule, not a condition on the charts. -/
theorem shell_push_spray (c : ShellChartAt q r y) (n : ShellChartAt Q R y) (Y : S) :
    fderiv ℝ (R ∘ q) (r y) (shellLift r y Y) = shellLift R y Y := by
  have h : DifferentiableAt ℝ R (q (r y)) := by
    rw [shell_chart_point c]
    exact n.readDiff
  rw [fderiv_comp (r y) h c.writeDiff, ContinuousLinearMap.comp_apply,
    shell_chart_point c, shell_lift_writes c] <;> rfl

/-- Eq. (I1) on arbitrary differentiable fields, without imposing the
collisionless equation on the test field or dividing by either energy. -/
theorem shell_affine_transport (c : ShellChartAt q r y) (n : ShellChartAt Q R y)
    (Y : S) (f : N → ℝ) (hf : DifferentiableAt ℝ f (R y)) :
    shellAction (f ∘ (R ∘ q)) (r y) (shellLift r y Y) =
      shellAction f (R y) (shellLift R y Y) := by
  have h : DifferentiableAt ℝ f ((R ∘ q) (r y)) := by
    rw [shell_transition_point c R]
    exact hf
  unfold shellAction
  rw [fderiv_comp (r y) h (shell_transition_diff c n), ContinuousLinearMap.comp_apply,
    shell_transition_point c R, shell_push_spray c n]

/-- Equivalent formulation for any given pair of coordinate representatives
whose images agree in the common chart. -/
theorem shell_affine_representatives (c : ShellChartAt q r y) (n : ShellChartAt Q R y)
    (v : C) (w : N) (h : fderiv ℝ q (r y) v = fderiv ℝ Q (R y) w)
    (f : N → ℝ) (hf : DifferentiableAt ℝ f (R y)) :
    shellAction (f ∘ (R ∘ q)) (r y) v = shellAction f (R y) w := by
  have hv := (shell_lift_unique c v _).mp h
  rw [hv, shell_affine_transport c n _ f hf, shell_lift_reads n]

/- A local test of the lift. For x > 0 use (x,E) ↦ (x,xE), and test xE
in the target coordinates. This is a coordinate example, not a boost law. -/
def shellProbe (z : ℝ × ℝ) : ℝ := z.1 * z.2
def shellRescale (z : ℝ × ℝ) : ℝ × ℝ := (z.1, shellProbe z)

theorem shell_probe_derivative (z v : ℝ × ℝ) :
    shellAction shellProbe z v = z.1 * v.2 + z.2 * v.1 := by
  have h := (hasFDerivAt_fst (𝕜 := ℝ) (p := z)).mul
    (hasFDerivAt_snd (𝕜 := ℝ) (p := z))
  unfold shellAction shellProbe
  rw [h.fderiv] <;> rfl

theorem shell_rescale_derivative (z v : ℝ × ℝ) :
    fderiv ℝ shellRescale z v = (v.1, z.1 * v.2 + z.2 * v.1) := by
  have a := hasFDerivAt_fst (𝕜 := ℝ) (p := z)
  have b := hasFDerivAt_snd (𝕜 := ℝ) (p := z)
  unfold shellRescale shellProbe
  rw [(a.prodMk (a.mul b)).fderiv] <;> rfl

theorem shell_mixed_test :
    shellAction (shellProbe ∘ shellRescale) (2, 3) (1, 0) = 12 ∧
    shellAction shellProbe (2, 6) (1, 3) = 12 ∧
    shellAction shellProbe (2, 6) (1, 0) = 6 := by
  have a := hasFDerivAt_fst (𝕜 := ℝ) (p := ((2, 3) : ℝ × ℝ))
  have b := hasFDerivAt_snd (𝕜 := ℝ) (p := ((2, 3) : ℝ × ℝ))
  have h : DifferentiableAt ℝ shellRescale (2, 3) :=
    (a.prodMk (a.mul b)).differentiableAt
  have hf : DifferentiableAt ℝ shellProbe (shellRescale (2, 3)) :=
    ((hasFDerivAt_fst (𝕜 := ℝ) (p := shellRescale (2, 3))).mul
      (hasFDerivAt_snd (𝕜 := ℝ) (p := shellRescale (2, 3)))).differentiableAt
  refine ⟨?_, ?_, ?_⟩
  · unfold shellAction
    rw [fderiv_comp _ hf h, ContinuousLinearMap.comp_apply, shell_rescale_derivative]
    change shellAction shellProbe (shellRescale (2, 3)) (1, 2 * 0 + 3 * 1) = 12
    rw [shell_probe_derivative]
    norm_num [shellRescale, shellProbe]
  · norm_num [shell_probe_derivative]
  · norm_num [shell_probe_derivative]

end CMBLean
