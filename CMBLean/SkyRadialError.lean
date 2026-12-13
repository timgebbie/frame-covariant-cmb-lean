import CMBLean.SkyAngularError

/-! Bounds for the radial approximation in (91). The temperature spectrum
has a uniform bound on nonnegative arguments. The lens spectrum enters
through absolute fifth moments on the two sides of the cut. -/
noncomputable section
open MeasureTheory Set
open scoped Real
namespace CMBLean

def skyInnerFactor (l d M c1 c2 : ℝ) : ℝ :=
  (l+d)^2 * M / 2 * d + d^2 * |skySixth l c1 c2|

def skyOuterFactor (l d B c0 c1 c2 : ℝ) : ℝ :=
  (l/d+1)^2 * B + ((l/d)^2 / 2 * |c0| + |skyBracket l c0 c1 c2|)

variable {C P : ℝ → ℝ} {l d M L B : ℝ}

/-- Beyond d, use only the bound on C and its Taylor data at ℓ. -/
theorem sky_tail_mean_error (hl : 0 < l) (hd : 0 < d) (hL : d ≤ L)
    (hb : 0 ≤ B) (hc : ∀ x : ℝ, 0 ≤ x → |C x| ≤ B) :
    |skyExactMean C l L - skyRetained l (C l) (deriv C l) (deriv (deriv C) l) L| ≤
      skyOuterFactor l d B (C l) (deriv C l) (deriv (deriv C) l) * L^4 := by
  have h0 := hd.le.trans hL
  have hx : l ≤ l/d*L := by
    calc
      l = l/d*d := (div_mul_cancel₀ _ hd.ne').symm
      _ ≤ _ := mul_le_mul_of_nonneg_left hL (by positivity)
  have hf : |skyExactMean C l L| ≤ (l/d+1)^2 * B * L^4 := by
    apply sky_mean_abs_le
    intro u hu
    rw [abs_mul]
    refine (mul_le_mul (sky_kernel_bound hl h0 hu)
      (hc (skyDistance l u L) (Real.sqrt_nonneg _)) (abs_nonneg _) (by positivity)).trans ?_
    calc
      _ ≤ (l/d*L+L)^2*L^2*B := by gcongr
      _ = _ := by ring
  let q := skyBracket l (C l) (deriv C l) (deriv (deriv C) l)
  have hg : |skyRetained l (C l) (deriv C l) (deriv (deriv C) l) L| ≤
      ((l/d)^2 / 2 * |C l| + |q|) * L^4 := by
    rw [skyRetained, circle_retained l L _ _ _ hl]
    change |l^2*L^2/2*C l + L^4*q| ≤ _
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_of_nonneg (show 0 ≤ l^2*L^2/2 by positivity),
      abs_mul (L^4), abs_of_nonneg (show 0 ≤ L^4 by positivity)]
    calc
      _ ≤ (l/d*L)^2*L^2/2*|C l| + L^4*|q| := by gcongr
      _ = _ := by ring
  unfold skyOuterFactor
  rw [add_mul]
  rw [sub_eq_add_neg]
  refine (abs_add_le _ _).trans (add_le_add hf ?_)
  rw [abs_neg]
  exact hg

private theorem part_bound (P F : ℝ → ℝ) (s : Set ℝ) (hs : MeasurableSet s)
    (h0 : s ⊆ Ioi 0) (a : ℝ)
    (hi : IntegrableOn (fun L => L * P L * F L) (Ioi 0))
    (hp : IntegrableOn (fun L => L^5 * P L) (Ioi 0))
    (hb : ∀ L ∈ s, |F L| ≤ a * L^4) :
    |∫ L in s, L * P L * F L| ≤ a * ∫ L in s, |L^5 * P L| := by
  have hj := hi.mono_set h0
  have hk := hp.mono_set h0
  unfold IntegrableOn at hj hk
  rw [← integral_const_mul, ← Real.norm_eq_abs]
  refine (norm_integral_le_integral_norm _).trans ?_
  refine setIntegral_mono_on hj.norm (hk.abs.const_mul a) hs ?_
  intro L hL
  have hl : 0 < L := h0 hL
  simp only [Real.norm_eq_abs, abs_mul, abs_pow, abs_of_pos hl]
  calc
    _ ≤ L * |P L| * (a * L^4) := mul_le_mul_of_nonneg_left (hb L hL) (by positivity)
    _ = _ := by ring

/-- Integrated error for the exact angular kernel. No estimate of the
outer fifth moment in terms of the inner one is assumed. -/
theorem sky_radial_error_bound (h : SkyLocalBound C l d M) (hc : Continuous C)
    (hb : 0 ≤ B) (hB : ∀ x : ℝ, 0 ≤ x → |C x| ≤ B)
    (h3 : IntegrableOn (fun L => L^3 * P L) (Ioi 0))
    (h5 : IntegrableOn (fun L => L^5 * P L) (Ioi 0))
    (hf : IntegrableOn (fun L => L * P L * skyExactMean C l L) (Ioi 0)) :
    |skyRadialChange P (skyExactMean C l) l (C l) -
      skyQuarticChange P l (C l) (deriv C l) (deriv (deriv C) l)| ≤
      (1 / (2 * π)) *
        (skyInnerFactor l d M (deriv C l) (deriv (deriv C) l) *
          (∫ L in Ioc (0 : ℝ) d, |L^5 * P L|) +
        skyOuterFactor l d B (C l) (deriv C l) (deriv (deriv C) l) *
          ∫ L in Ioi d, |L^5 * P L|) := by
  have hl := h.radius.trans h.small
  have hd := h.radius
  have hm := h.nonneg
  let F (L : ℝ) := skyExactMean C l L -
    skyRetained l (C l) (deriv C l) (deriv (deriv C) l) L
  have hi : IntegrableOn (fun L => L * P L * F L) (Ioi 0) := by
    have hj := (sky_retained_cancellation h3 h5 l (C l) (deriv C l)
      (deriv (deriv C) l) hl).1
    simp only [F, mul_sub]
    unfold IntegrableOn at hf hj
    exact hf.sub hj
  have hs : Ioc 0 d ⊆ Ioi 0 := fun _ hx => hx.1
  have ht : Ioi d ⊆ Ioi 0 := fun _ hx => hd.trans hx
  have he : Ioc 0 d ∪ Ioi d = Ioi (0 : ℝ) := by
    ext x
    simp only [mem_union, mem_Ioc, mem_Ioi]
    constructor
    · rintro (⟨hx, _⟩ | hx)
      · exact hx
      · exact hd.trans hx
    · intro hx
      rcases le_or_gt x d with ha | ha
      · exact Or.inl ⟨hx, ha⟩
      · exact Or.inr ha
  have hu : Disjoint (Ioc 0 d) (Ioi d) :=
    disjoint_left.mpr fun _ hx hy => (not_lt.mpr hx.2) hy
  rw [sky_radial_error_identity h3 h5 l _ _ _ hl _ hf, abs_mul,
    abs_of_pos (show 0 < 1 / (2 * π) by positivity)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  rw [← he, setIntegral_union hu measurableSet_Ioi (hi.mono_set hs) (hi.mono_set ht)]
  refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
  · apply part_bound P F _ measurableSet_Ioc hs _ hi h5
    intro L hL
    have h0 := hL.1.le
    have h1 := hL.2
    refine (sky_local_mean_error h hc ⟨h0, h1⟩).trans ?_
    unfold skyInnerFactor
    calc
      _ = ((l+d)^2 * M / 2 * L +
          L^2 * |skySixth l (deriv C l) (deriv (deriv C) l)|) * L^4 := by ring
      _ ≤ _ := by gcongr
  · apply part_bound P F _ measurableSet_Ioi ht _ hi h5
    intro L hL
    exact sky_tail_mean_error hl hd (le_of_lt hL) hb hB

end CMBLean
