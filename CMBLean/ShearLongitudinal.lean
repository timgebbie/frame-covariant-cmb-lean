import CMBLean.ShearContraction

noncomputable section
namespace CMBLean
open MvPolynomial
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
abbrev RestPolynomial3 := MvPolynomial (Fin 3) ℝ
abbrev RestSpaceForm (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℝ V] (n : ℕ) :=
  ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ

private theorem lap_add (p q : RestPolynomial3) :
    coordinateLaplacian (p+q) = coordinateLaplacian p + coordinateLaplacian q := by
  simp [coordinateLaplacian, Finset.sum_add_distrib]
private theorem lap_sub (p q : RestPolynomial3) :
    coordinateLaplacian (p-q) = coordinateLaplacian p - coordinateLaplacian q := by
  simp [coordinateLaplacian, Finset.sum_sub_distrib]
private theorem lap_c (c : ℝ) (p : RestPolynomial3) :
    coordinateLaplacian (C c * p) = C c * coordinateLaplacian p := by
  simp [coordinateLaplacian, pderiv_C_mul, Finset.mul_sum]
private theorem lap_mul (p q : RestPolynomial3) :
    coordinateLaplacian (p*q) = coordinateLaplacian p*q + p*coordinateLaplacian q +
      2*∑ i, pderiv i p * pderiv i q := by
  simp only [coordinateLaplacian, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  simp only [pderiv_mul, map_add]
  ring

private theorem partial_tensor {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (T : RestSpaceForm V (n+1)) (hT : SlotSymmetric T) (i : Fin 3) :
    pderiv i (tensorPolynomial T b) = C ((n:ℝ)+1) * tensorPolynomial (T.curryLeft (b i)) b := by
  apply MvPolynomial.funext
  intro y
  let x := b.toBasis.equivFunL.symm y
  have hx : (fun j => inner (𝕜 := ℝ) (b j) x) = y := by
    calc
      _ = (b.toBasis.repr x : Fin 3 → ℝ) := by
        funext j
        simp only [b.coe_toBasis_repr_apply, b.repr_apply_apply]
      _ = y := b.toBasis.equivFunL.apply_symm_apply y
  have hf := polynomial_basis_directional_derivative b (tensorPolynomial T b) x i
  rw [show basisPolynomial b (tensorPolynomial T b) = diagonal T from
    funext (tensor_polynomial_inner_eval b T), symmetric_diagonal_curry T hT] at hf
  have he := tensor_polynomial_inner_eval b (T.curryLeft (b i)) x
  simp only [basisPolynomial,hx] at hf he
  simp only [eval_mul,eval_C,he,← hf,nsmul_eq_mul,Nat.cast_add,Nat.cast_one]

private theorem radius_hom : radiusSquared.IsHomogeneous 2 := by
  apply IsHomogeneous.sum
  intro i _
  exact (isHomogeneous_X ℝ i).pow 2

/-- Identify the independent PSTF projection by a harmonic part and a metric remainder. -/
theorem pstf_polynomial_of_radial_remainder {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (A : RestSpaceForm V (n+2)) (hA : SlotSymmetric A) (H R : RestPolynomial3)
    (hH : H.IsHomogeneous (n+2)) (hR : R.IsHomogeneous n)
    (harm : coordinateLaplacian H = 0)
    (split : tensorPolynomial A b = H + radiusSquared * R) :
    tensorPolynomial (tensorPSTFIn b A) b = H := by
  obtain ⟨S, hS, _⟩ := homogeneous_formal_harmonic_unique_tensor b H hH harm
  obtain ⟨Q, hQ, _⟩ := homogeneous_unique_basis_polynomial_tensor b.toBasis R hR
  change SlotSymmetric S ∧ tensorPolynomial S b = H ∧ tensorMetricTrace b S = 0 at hS
  change SlotSymmetric Q ∧ tensorPolynomial Q b = R at hQ
  have hd : A - S = (1:ℝ) • tensorSymmetrize (tensorMetricInsert b Q) := by
    rw [one_smul]
    apply symmetric_tensor_diagonal_injective
    · intro s x
      change A (fun i => x (s i)) - S (fun i => x (s i)) = A x - S x
      rw [hA s x,hS.1 s x]
    · exact tensor_symmetrize_symmetric _
    · intro x
      have hr : (∑ i : Fin 3, inner (𝕜 := ℝ) (b i) x ^ 2) = inner (𝕜 := ℝ) x x := by
        simpa only [real_inner_comm x,pow_two] using b.sum_inner_mul_inner x x
      have hi : diagonal (tensorMetricInsert b Q) x = inner (𝕜 := ℝ) x x * diagonal Q x := by
        have hv : (fun _ : Fin (n+2) => x) = Fin.cons x (Fin.cons x (fun _ : Fin n => x)) := by
          funext i
          exact Fin.cases rfl (fun j => Fin.cases rfl (fun k => rfl) j) i
        unfold diagonal
        rw [hv,tensor_metric_insert_apply]
      change diagonal A x - diagonal S x = _
      rw [tensor_symmetrize_diagonal,hi,← tensor_polynomial_inner_eval b A,
        ← tensor_polynomial_inner_eval b S,← tensor_polynomial_inner_eval b Q,split,hS.2.1,hQ.2]
      simp [basisPolynomial,radiusSquared,hr]
  rw [tensor_pstf_eq_of_metric_correction b A S Q 1 hS.1 hS.2.2 hd,hS.2.1]

private theorem harmonic_fixed {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (T : RestSpaceForm V n) (h : tensorPSTFIn b T = T) :
    coordinateLaplacian (tensorPolynomial T b) = 0 := by
  cases n with
  | zero => exact coordinate_laplacian_degree_zero _ (tensor_polynomial_homogeneous T b)
  | succ n =>
    cases n with
    | zero => exact coordinate_laplacian_degree_one _ (tensor_polynomial_homogeneous T b)
    | succ m =>
      exact (tensor_formal_harmonic_iff_trace b T ((tensor_pstf_in_fixed_iff b T).1 h).1).2
        (((tensor_pstf_in_fixed_iff b T).1 h).2)

/-- Polynomial before removing the metric trace from the mixed contraction. -/
def shearMixedPolynomial {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V) (σ : RestSpaceForm V 2)
    (T : RestSpaceForm V (n+1)) : RestPolynomial3 :=
  ∑ i, tensorPolynomial (σ.curryLeft (b i)) b * tensorPolynomial (T.curryLeft (b i)) b

private theorem mixed_poly_eq {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V) (σ : RestSpaceForm V 2)
    (T : RestSpaceForm V (n+1)) : shearMixedPolynomial b σ T =
      tensorPolynomial (tensorSymmetrize (shearSlot (shearEndomorphism b σ) T)) b := by
  apply MvPolynomial.funext
  intro x
  simp only [shearMixedPolynomial, eval_sum, eval_mul,tensor_polynomial_eval,tensor_symmetrize_diagonal]
  let v := ∑ j : Fin 3, x j • b j
  change (∑ i, diagonal (σ.curryLeft (b i)) v * diagonal (T.curryLeft (b i)) v) =
    diagonal (T.curryLeft (shearEndomorphism b σ v)) v
  simp only [shearEndomorphism, ContinuousLinearMap.sum_apply, ContinuousLinearMap.smulRight_apply,
    map_sum,map_smul,diagonal_tensor_sum,diagonal_tensor_smul,rank_two_bilinear_apply]
  rfl

private theorem lap_shear_product {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (n+1)) (hσ : tensorPSTFIn b σ = σ) (hT : tensorPSTFIn b T = T) :
    coordinateLaplacian (tensorPolynomial σ b * tensorPolynomial T b) =
      C (4*((n:ℝ)+1)) * shearMixedPolynomial b σ T := by
  have hs := tensor_pstf_in_symmetric b σ
  have ht := tensor_pstf_in_symmetric b T
  rw [hσ] at hs
  rw [hT] at ht
  rw [lap_mul,harmonic_fixed b σ hσ,harmonic_fixed b T hT,zero_mul,mul_zero,zero_add,zero_add]
  simp only [shearMixedPolynomial,partial_tensor b σ hs,partial_tensor b T ht,Finset.mul_sum,map_mul]
  apply Finset.sum_congr rfl
  intro i _
  norm_num
  simp only [map_ofNat]
  ring

private theorem lap_mixed {m : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2)) (hT : tensorPSTFIn b T = T) :
    coordinateLaplacian (shearMixedPolynomial b σ T) =
      C (2*((m:ℝ)+1)) * tensorPolynomial (shearDouble b (shearEndomorphism b σ) T) b := by
  have hs (i : Fin 3) : SlotSymmetric (σ.curryLeft (b i)) :=
    by intro s x; congr 1; funext j; exact congrArg x (Subsingleton.elim _ _)
  have ht (i : Fin 3) := tensor_pstf_in_symmetric b (T.curryLeft (b i))
  have ht' (i : Fin 3) : SlotSymmetric (T.curryLeft (b i)) := by
    simpa only [pstf_curry_left_fixed b T hT] using ht i
  have lsum (f : Fin 3 → RestPolynomial3) : coordinateLaplacian (∑ i, f i) = ∑ i, coordinateLaplacian (f i) := by
    simp only [coordinateLaplacian,map_sum]; rw [Finset.sum_comm]
  simp only [shearMixedPolynomial,lsum,lap_mul,coordinate_laplacian_degree_one _ (tensor_polynomial_homogeneous _ _),
    harmonic_fixed b _ (pstf_curry_left_fixed b T hT _),zero_mul,mul_zero,zero_add,
    partial_tensor b _ (hs _),partial_tensor b _ (ht' _)]
  apply MvPolynomial.funext
  intro x
  simp only [eval_sum,eval_mul,eval_C,eval_ofNat,tensor_polynomial_eval]
  let v := ∑ i : Fin 3, x i • b i
  change _ = _ * shearDouble b (shearEndomorphism b σ) T (fun _ => v)
  rw [shear_tensor_double_contraction,Finset.sum_comm]
  simp only [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [rank_two_bilinear_apply]
  have hd : diagonal ((σ.curryLeft (b i)).curryLeft (b j)) v =
      σ (Fin.cons (b i) (fun _ : Fin 1 => b j)) := by
    unfold diagonal
    simp only [ContinuousMultilinearMap.curryLeft_apply]
    apply congrArg σ
    apply congrArg (fun t : Fin 1 → V => (Fin.cons (b i) t : Fin 2 → V))
    funext k
    exact Fin.cases rfl (fun l => Fin.elim0 l) k
  change 2 * ((_ * diagonal ((σ.curryLeft (b i)).curryLeft (b j)) v) *
    (_ * diagonal ((T.curryLeft (b i)).curryLeft (b j)) v)) = _
  rw [hd]
  simp only [diagonal,ContinuousMultilinearMap.curryLeft_apply,Nat.cast_zero,zero_add]
  ring

private theorem double_fixed {m : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (S : V →L[ℝ] V) (T : RestSpaceForm V (m+2)) (hT : tensorPSTFIn b T = T) :
    tensorPSTFIn b (shearDouble b S T) = shearDouble b S T := by
  simp only [shearDouble,map_sum,pstf_curry_left_fixed b _ (pstf_curry_left_fixed b T hT _) _]

private theorem radius_hom_mul {n : ℕ} (p : RestPolynomial3) (hp : p.IsHomogeneous n) :
    (radiusSquared * p).IsHomogeneous (n+2) := by
  simpa [Nat.add_comm] using radius_hom.mul hp

/-- Polynomial of the mixed coefficient after its one metric trace is removed. -/
theorem shear_mixed_polynomial_detrace {m : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2)) (hT : tensorPSTFIn b T = T) :
    shearMixedPolynomial b σ T = tensorPolynomial (shearMixed b (shearEndomorphism b σ) T) b +
      radiusSquared * (C (((m:ℝ)+1)/(2*(m:ℝ)+3)) *
        tensorPolynomial (shearDouble b (shearEndomorphism b σ) T) b) := by
  let S := shearEndomorphism b σ
  let D := tensorPolynomial (shearDouble b S T) b
  let M := shearMixedPolynomial b σ T
  let c : ℝ := ((m:ℝ)+1)/(2*(m:ℝ)+3)
  let A := tensorSymmetrize (shearSlot S T)
  have ha : M = tensorPolynomial A b := mixed_poly_eq b σ T
  have hd : D.IsHomogeneous m := tensor_polynomial_homogeneous _ _
  have hm : M.IsHomogeneous (m+2) := by rw [ha]; exact tensor_polynomial_homogeneous _ _
  have hc : c * (4*(m:ℝ)+6) = 2*((m:ℝ)+1) := by dsimp [c]; field_simp; ring
  have hh : coordinateLaplacian (M - radiusSquared*(C c*D)) = 0 := by
    rw [lap_sub,laplacian_radius_product m _ (hd.C_mul c),lap_c,
      show coordinateLaplacian D = 0 from harmonic_fixed b _ (double_fixed b S T hT),
      mul_zero,mul_zero,zero_add,show coordinateLaplacian M = C (2*((m:ℝ)+1))*D from lap_mixed b σ T hT]
    rw [← mul_assoc,← map_mul,mul_comm (4*(m:ℝ)+6),hc,sub_self]
  have h := pstf_polynomial_of_radial_remainder b A (tensor_symmetrize_symmetric _)
    (M-radiusSquared*(C c*D)) (C c*D) (hm.sub (radius_hom_mul _ (hd.C_mul c)))
    (hd.C_mul c) hh (by rw [← ha]; ring)
  rw [shear_mixed_eq_pstf]
  change M = tensorPolynomial (tensorPSTFIn b A) b + radiusSquared*(C c*D)
  rw [h]; ring

theorem shear_product_representative {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V n) :
    ∃! A : RestSpaceForm V (n+2), SlotSymmetric A ∧
      tensorPolynomial A b = tensorPolynomial σ b * tensorPolynomial T b := by
  apply homogeneous_unique_basis_polynomial_tensor b.toBasis
  simpa [Nat.add_comm] using (tensor_polynomial_homogeneous σ b).mul (tensor_polynomial_homogeneous T b)

/-- The symmetric product σ⊙T is defined by its full diagonal polynomial,
before projection. Its representative is unique. -/
def shearSymProduct {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V n) : RestSpaceForm V (n+2) :=
  (shear_product_representative b σ T).exists.choose

private theorem symProduct_spec {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V n) :
    SlotSymmetric (shearSymProduct b σ T) ∧ tensorPolynomial (shearSymProduct b σ T) b =
      tensorPolynomial σ b * tensorPolynomial T b :=
  (shear_product_representative b σ T).exists.choose_spec

theorem shear_sym_product_diagonal {n : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V n) (x : V) :
    diagonal (shearSymProduct b σ T) x = diagonal σ x * diagonal T x := by
  rw [← tensor_polynomial_inner_eval b, (symProduct_spec b σ T).2,
    ← tensor_polynomial_inner_eval b σ, ← tensor_polynomial_inner_eval b T]
  simp [basisPolynomial]

theorem shear_top_basis_independent {n : ℕ} (b c : OrthonormalBasis (Fin 3) ℝ V)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V n) :
    tensorPSTFIn b (shearSymProduct b σ T) = tensorPSTFIn c (shearSymProduct c σ T) := by
  rw [tensor_pstf_in_basis_independent b c]
  apply congrArg (tensorPSTFIn c)
  apply symmetric_tensor_diagonal_injective _ _ (symProduct_spec b σ T).1 (symProduct_spec c σ T).1
  intro x
  rw [shear_sym_product_diagonal,shear_sym_product_diagonal]

/-- Full homogeneous decomposition before restricting the direction to the sky.
Rank is n=m+2. The homogeneous powers of r² distinguish the two traces. -/
theorem shear_longitudinal_polynomial {m : ℕ} (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2)) (hσ : tensorPSTFIn b σ = σ) (hT : tensorPSTFIn b T = T) :
    tensorPolynomial σ b * tensorPolynomial T b =
      tensorPolynomial (tensorPSTFIn b (shearSymProduct b σ T)) b +
      radiusSquared * (C (2*((m:ℝ)+2)/(2*(m:ℝ)+7)) *
        tensorPolynomial (shearMixed b (shearEndomorphism b σ) T) b +
        radiusSquared * (C ((((m:ℝ)+2)*((m:ℝ)+1))/((2*(m:ℝ)+5)*(2*(m:ℝ)+3))) *
          tensorPolynomial (shearDouble b (shearEndomorphism b σ) T) b)) := by
  let S := shearEndomorphism b σ
  let K := tensorPolynomial (shearMixed b S T) b
  let D := tensorPolynomial (shearDouble b S T) b
  let P := tensorPolynomial σ b * tensorPolynomial T b
  let a : ℝ := 2*((m:ℝ)+2)/(2*(m:ℝ)+7)
  let d : ℝ := (((m:ℝ)+2)*((m:ℝ)+1))/((2*(m:ℝ)+5)*(2*(m:ℝ)+3))
  let c : ℝ := ((m:ℝ)+1)/(2*(m:ℝ)+3)
  let R := C a*K + radiusSquared*(C d*D)
  let A := shearSymProduct b σ T
  have hA : tensorPolynomial A b = P := (symProduct_spec b σ T).2
  have hp : P.IsHomogeneous ((m+2)+2) := hA ▸ tensor_polynomial_homogeneous A b
  have hk : K.IsHomogeneous (m+2) := tensor_polynomial_homogeneous _ _
  have hd : D.IsHomogeneous m := tensor_polynomial_homogeneous _ _
  have hr : R.IsHomogeneous (m+2) := (hk.C_mul a).add (radius_hom_mul _ (hd.C_mul d))
  have hK : coordinateLaplacian K = 0 := by
    apply harmonic_fixed
    rw [shear_mixed_eq_pstf]
    exact tensor_pstf_in_idempotent b _
  have hD : coordinateLaplacian D = 0 := harmonic_fixed b _ (double_fixed b S T hT)
  have hM : shearMixedPolynomial b σ T = K + radiusSquared*(C c*D) :=
    shear_mixed_polynomial_detrace b σ T hT
  have hP : coordinateLaplacian P = C (4*((m:ℝ)+2)) * (K + radiusSquared*(C c*D)) := by
    have h := lap_shear_product b σ T hσ hT
    rw [hM] at h
    simpa only [Nat.cast_add,Nat.cast_one,show (∀ t : ℝ, t+1+1=t+2) by intro t; ring] using h
  have hR : coordinateLaplacian R = C ((4*(m:ℝ)+6)*d)*D := by
    change coordinateLaplacian (C a*K + radiusSquared*(C d*D)) = _
    rw [lap_add,lap_c,hK,mul_zero,zero_add,laplacian_radius_product m _ (hd.C_mul d),
      lap_c,hD,mul_zero,mul_zero,zero_add,← mul_assoc,← map_mul]
  have ha : (4*(((m:ℝ)+2))+6)*a = 4*((m:ℝ)+2) := by dsimp [a]; field_simp; ring
  have hdc : (4*(m:ℝ)+6)*d + (4*((m:ℝ)+2)+6)*d = 4*((m:ℝ)+2)*c := by
    dsimp [d,c]; field_simp; ring
  have hh : coordinateLaplacian (P-radiusSquared*R) = 0 := by
    rw [lap_sub,hP,laplacian_radius_product (m+2) R hr,hR]
    simp only [Nat.cast_add,Nat.cast_ofNat]
    change _ - (radiusSquared * (C _ * D) + C (4*((m:ℝ)+2)+6) *
      (C a*K + radiusSquared*(C d*D))) = 0
    have ea := congrArg (C (σ := Fin 3) (R := ℝ)) ha
    have ed := congrArg (C (σ := Fin 3) (R := ℝ)) hdc
    simp only [map_mul,map_add] at ea ed
    simp only [map_mul,map_add]
    linear_combination -K * ea - (radiusSquared*D) * ed
  have ht := pstf_polynomial_of_radial_remainder b A (symProduct_spec b σ T).1
    (P-radiusSquared*R) R (hp.sub (radius_hom_mul R hr)) hr hh (by rw [hA]; ring)
  change P = tensorPolynomial (tensorPSTFIn b A) b + radiusSquared*R
  rw [ht]; ring

/-- Frozen manuscript (28) on every unit direction for arbitrary STF shear
and STF multipoles of rank n=m+2, with the actual mixed/double contractions. -/
theorem shear_longitudinal_reduction (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V (m+2)) (hσ : tensorPSTFIn b σ = σ)
    (hT : tensorPSTFIn b T = T) (e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    diagonal σ e * tensorPairing b (angularPSTF b (m+2) e) T =
      tensorPairing b (angularPSTF b (m+4) e) (tensorPSTFIn b (shearSymProduct b σ T)) +
      (2*((m:ℝ)+2)/(2*(m:ℝ)+7)) *
        tensorPairing b (angularPSTF b (m+2) e) (shearMixed b (shearEndomorphism b σ) T) +
      ((((m:ℝ)+2)*((m:ℝ)+1))/((2*(m:ℝ)+5)*(2*(m:ℝ)+3))) *
        tensorPairing b (angularPSTF b m e) (shearDouble b (shearEndomorphism b σ) T) := by
  let S := shearEndomorphism b σ
  have hk : tensorPSTFIn b (shearMixed b S T) = shearMixed b S T := by
    rw [shear_mixed_eq_pstf]; exact tensor_pstf_in_idempotent b _
  rw [angular_pstf_pairing b T hT,angular_pstf_pairing b _ (tensor_pstf_in_idempotent b _),
    angular_pstf_pairing b _ hk,angular_pstf_pairing b _ (double_fixed b S T hT)]
  have hr : basisPolynomial b radiusSquared e = 1 := by
    change (eval (fun i => inner (𝕜 := ℝ) (b i) e) radiusSquared) = 1
    simp only [radiusSquared,eval_sum,eval_pow,eval_mul,eval_X,pow_two]
    simpa only [real_inner_comm e,he] using b.sum_inner_mul_inner e e
  have h := congrArg (fun P => basisPolynomial b P e) (shear_longitudinal_polynomial b σ T hσ hT)
  change basisPolynomial b _ e = basisPolynomial b _ e at h
  simp only [basisPolynomial,eval_mul,eval_add,eval_C] at h hr
  simp only [hr,one_mul] at h
  simp only [←tensor_polynomial_inner_eval b,basisPolynomial]
  simpa only [add_assoc] using h

/-- Dipole boundary in tensor notation: the mixed term has coefficient 2/5
and there is no rank-minus-one term. -/
theorem shear_longitudinal_dipole (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : RestSpaceForm V 2) (T : RestSpaceForm V 1) (hσ : tensorPSTFIn b σ = σ)
    (e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    diagonal σ e * tensorPairing b (angularPSTF b 1 e) T =
      tensorPairing b (angularPSTF b 3 e) (tensorPSTFIn b (shearSymProduct b σ T)) +
      (2/5 : ℝ) * tensorPairing b (angularPSTF b 1 e) (shearMixed b (shearEndomorphism b σ) T) := by
  let A := shearSymProduct b σ T
  let P := tensorPolynomial σ b * tensorPolynomial T b
  let K := tensorPolynomial (shearMixed b (shearEndomorphism b σ) T) b
  have hA : tensorPolynomial A b = P := (symProduct_spec b σ T).2
  have hp : P.IsHomogeneous 3 := hA ▸ tensor_polynomial_homogeneous A b
  have hk : K.IsHomogeneous 1 := tensor_polynomial_homogeneous _ _
  have hM : shearMixedPolynomial b σ T = K := by
    change _ = tensorPolynomial (shearMixed b _ _) b
    rw [shear_mixed_eq_pstf,tensor_pstf_in_low_rank b (by decide),mixed_poly_eq]
  have hP := lap_shear_product b σ T hσ (tensor_pstf_in_low_rank b (by decide) T)
  rw [hM] at hP
  have hh : coordinateLaplacian (P-radiusSquared*(C (2/5:ℝ)*K)) = 0 := by
    change coordinateLaplacian (_ - _) = 0
    rw [lap_sub,show coordinateLaplacian P = C (4*((0:ℝ)+1))*K by simpa only [Nat.cast_zero] using hP,
      laplacian_radius_product 1 _ (hk.C_mul _),coordinate_laplacian_degree_one _ (hk.C_mul _),mul_zero,zero_add,
      ← mul_assoc,← map_mul]
    norm_num
  have ht := pstf_polynomial_of_radial_remainder b A (symProduct_spec b σ T).1
    (P-radiusSquared*(C (2/5:ℝ)*K)) (C (2/5:ℝ)*K) (hp.sub (radius_hom_mul _ (hk.C_mul _)))
    (hk.C_mul _) hh (by rw [hA]; ring)
  have hr : (∑ i : Fin 3, inner (𝕜 := ℝ) (b i) e ^ 2) = 1 := by
    simpa only [pow_two,real_inner_comm e,he] using b.sum_inner_mul_inner e e
  rw [angular_pstf_pairing b _ (tensor_pstf_in_low_rank b (by decide) T),
    angular_pstf_pairing b _ (tensor_pstf_in_idempotent b _),
    angular_pstf_pairing b _ (tensor_pstf_in_low_rank b (by decide) _)]
  have h := congrArg (basisPolynomial b · e) ht
  change basisPolynomial b (tensorPolynomial (tensorPSTFIn b A) b) e =
    basisPolynomial b (P-radiusSquared*(C (2/5:ℝ)*K)) e at h
  simp only [basisPolynomial,P,K,radiusSquared,eval_sub,eval_mul,eval_sum,eval_pow,eval_X,eval_C,hr,one_mul] at h
  change diagonal σ e * diagonal T e = diagonal (tensorPSTFIn b A) e + _
  simp only [←tensor_polynomial_inner_eval b,basisPolynomial]
  linarith only [h]


/-- First reduction of (28), n=m+2. The double contraction already has its
final coefficient. The first term still depends on the evaluation direction
and must undergo the independent trace removal before it is a sky coefficient. -/
theorem shear_longitudinal_first_split (b : OrthonormalBasis (Fin 3) ℝ V) (m : ℕ)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin (m+2) => V) ℝ)
    (hT : tensorPSTFIn b T = T) (e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    diagonal σ e * tensorPairing b (angularPSTF b (m+2) e) T =
      tensorPairing b (angularPSTF b (m+3) e)
        (accelerationRaised b (shearEndomorphism b σ e) T) +
      (((m : ℝ)+2)/(2*(m : ℝ)+5)) *
        tensorPairing b (angularPSTF b (m+2) e) (shearMixed b (shearEndomorphism b σ) T) +
      ((((m : ℝ)+2)*((m : ℝ)+1))/((2*(m : ℝ)+5)*(2*(m : ℝ)+3))) *
        tensorPairing b (angularPSTF b m e) (shearDouble b (shearEndomorphism b σ) T) := by
  have h := acceleration_pstf_reduction b (m+1) T hT (shearEndomorphism b σ e) e he
  rw [real_inner_comm e (shearEndomorphism b σ e), shear_endomorphism_diagonal,
    shear_tensor_transverse b m σ T hT e he] at h
  rw [h]
  push_cast
  field_simp
  ring

/-- Scalar boundary of (28). Multiplying STF shear by a scalar yields only
the rank-two term. No lower-rank coefficient is defined or needed. -/
theorem shear_longitudinal_scalar (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (hσ : tensorPSTFIn b σ = σ)
    (T : ContinuousMultilinearMap ℝ (fun _ : Fin 0 => V) ℝ) (e : V) :
    diagonal σ e * tensorPairing b (angularPSTF b 0 e) T =
      tensorPairing b (angularPSTF b 2 e) (diagonal T (0 : V) • σ) := by
  have hfix : tensorPSTFIn b (diagonal T (0 : V) • σ) = diagonal T (0 : V) • σ := by
    rw [tensor_pstf_in_smul, hσ]
  rw [angular_pstf_pairing b T (tensor_pstf_in_low_rank b (by decide) T),
    angular_pstf_pairing b _ hfix, diagonal_tensor_smul, mul_comm]
  congr 1
  exact rank_zero_diagonal T 0 _
/-- Rank one in (28). A one-form Π corresponds to its raised vector v;
the lower contraction is σ(v,e) and the top term is STF(v⊗σ).
There is no negative-rank term. -/
theorem shear_longitudinal_rank_one (b : OrthonormalBasis (Fin 3) ℝ V)
    (σ : ContinuousMultilinearMap ℝ (fun _ : Fin 2 => V) ℝ)
    (hσ : tensorPSTFIn b σ = σ) (v e : V) (he : inner (𝕜 := ℝ) e e = 1) :
    diagonal σ e * inner (𝕜 := ℝ) v e =
      tensorPairing b (angularPSTF b 3 e) (accelerationRaised b v σ) +
      (2 / 5 : ℝ) * rankTwoBilinear σ v e := by
  have h := acceleration_pstf_reduction b 1 σ hσ v e he
  rw [angular_pstf_pairing b σ hσ, angular_pstf_pairing b _ (pstf_curry_left_fixed b σ hσ v)] at h
  rw [mul_comm (diagonal σ e), rank_two_bilinear_apply]
  change _ = _ + _ * diagonal (σ.curryLeft v) e
  convert h using 2
  norm_num

end CMBLean
