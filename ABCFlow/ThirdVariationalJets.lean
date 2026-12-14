/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ThirdVariationalTaylor
import ABCFlow.SecondVariationalJets

/-! Exact third spatial variations of the normalized time jets. All eight
product-rule terms are retained, with ordered directions and no symmetry
assumption. These identities do not assert any numerical jet enclosure. -/

set_option autoImplicit false

namespace ABCFlow

/-- Three nested actual directional derivatives, with the outer direction
first, agree with the ordered third Fréchet derivative. -/
theorem triple_fderiv_apply_eq_third {f : Space → ℝ} (hf : ContDiff ℝ 3 f)
    (x u v w : Space) :
    fderiv ℝ (fun y => fderiv ℝ (fun z => fderiv ℝ f z w) y v) x u =
      iteratedFDeriv ℝ 3 f x ![u, v, w] := by
  have hg : ContDiff ℝ 2 (fderiv ℝ f) := hf.fderiv_right (m := 2) (by norm_num)
  rw [fderiv_fderiv_apply_eq_second (hg.clm_apply contDiff_const)]
  let L : (Space →L[ℝ] ℝ) →L[ℝ] ℝ := ContinuousLinearMap.apply ℝ ℝ w
  have he := L.iteratedFDeriv_comp_left hg.contDiffAt (x := x) (i := 2) le_rfl
  have ha := congrArg (fun M => M ![u, v]) he
  rw [iteratedFDeriv_succ_apply_right (n := 2) (f := f)]
  have hi : Fin.init ![u, v, w] = ![u, v] := by ext j; fin_cases j <;> rfl
  rw [hi]
  simpa only [L, Function.comp_def, ContinuousLinearMap.apply_apply] using! ha

namespace TimeJets

theorem trigSecondVariation_contDiff (n : ℕ) (u v : Space) (i : Fin 3) (r : ℕ∞) :
    ContDiff ℝ r (fun x => sinSecondVariation n x u v i) ∧
      ContDiff ℝ r (fun x => cosSecondVariation n x u v i) :=
  ⟨fderiv_apply_contDiff (trigVariation_contDiff n v i (r + 1)).1 u,
    fderiv_apply_contDiff (trigVariation_contDiff n v i (r + 1)).2 u⟩

theorem velocitySecondVariation_contDiff (n : ℕ) (u v : Space) (i : Fin 3) (r : ℕ∞) :
    ContDiff ℝ r (fun x => velocitySecondVariation n x u v i) :=
  (trigSecondVariation_contDiff n u v (sinIndex i) r).1.add
    (trigSecondVariation_contDiff n u v (cosIndex i) r).2

noncomputable def sinThirdVariation (n : ℕ) (x u v w : Space) (i : Fin 3) : ℝ :=
  fderiv ℝ (fun y => sinSecondVariation n y v w i) x u

noncomputable def cosThirdVariation (n : ℕ) (x u v w : Space) (i : Fin 3) : ℝ :=
  fderiv ℝ (fun y => cosSecondVariation n y v w i) x u

noncomputable def velocityThirdVariation (n : ℕ) (x u v w : Space) (i : Fin 3) : ℝ :=
  sinThirdVariation n x u v w (sinIndex i) + cosThirdVariation n x u v w (cosIndex i)

@[simp] theorem sinThirdVariation_zero (x u v w : Space) (i : Fin 3) :
    sinThirdVariation 0 x u v w i = -Real.cos (x i) * u i * v i * w i := by
  unfold sinThirdVariation
  simp only [sinSecondVariation_zero]
  have hd := ((((hasFDerivAt_apply i x).sin).neg).mul_const (v i)).mul_const (w i)
  simp only [Pi.neg_apply] at hd
  rw [hd.fderiv]
  simp only [smul_apply, neg_apply, ContinuousLinearMap.proj_apply, smul_eq_mul]
  ring

@[simp] theorem cosThirdVariation_zero (x u v w : Space) (i : Fin 3) :
    cosThirdVariation 0 x u v w i = Real.sin (x i) * u i * v i * w i := by
  unfold cosThirdVariation
  simp only [cosSecondVariation_zero]
  have hd := ((((hasFDerivAt_apply i x).cos).neg).mul_const (v i)).mul_const (w i)
  simp only [Pi.neg_apply] at hd
  rw [hd.fderiv]
  simp only [smul_apply, neg_apply, ContinuousLinearMap.proj_apply, smul_eq_mul]
  ring

theorem velocityThirdVariation_eq (n : ℕ) (x u v w : Space) (i : Fin 3) :
    velocityThirdVariation n x u v w i =
      fderiv ℝ (fun y => velocitySecondVariation n y v w i) x u := by
  unfold velocityThirdVariation velocitySecondVariation
  rw [fderiv_fun_add
    ((trigSecondVariation_contDiff n v w (sinIndex i) 1).1.differentiable (by simp) x)
    ((trigSecondVariation_contDiff n v w (cosIndex i) 1).2.differentiable (by simp) x),
    add_apply]
  rfl

private theorem fderiv_div_const_apply {f : Space → ℝ} {x : Space}
    (hf : DifferentiableAt ℝ f x) (c : ℝ) (u : Space) :
    fderiv ℝ (fun y => f y / c) x u = fderiv ℝ f x u / c := by
  simp only [div_eq_mul_inv, fderiv_mul_const hf, smul_apply, smul_eq_mul]
  ring

theorem position_third_variation_recurrence (n : ℕ) (x u v w : Space) (i : Fin 3) :
    TimeTaylor.thirdCoefficient (n + 1) x u v w i =
      velocityThirdVariation n x u v w i / (n + 1) := by
  rw [TimeTaylor.thirdCoefficient, ← triple_fderiv_apply_eq_third
    (position_coefficient_contDiff (n + 1) i 3)]
  have he (y : Space) :
      fderiv ℝ (fun z => fderiv ℝ (fun p => TimeTaylor.coefficient (n + 1) p i) z w) y v =
        TimeTaylor.secondCoefficient (n + 1) y v w i :=
    fderiv_fderiv_apply_eq_second (position_coefficient_contDiff (n + 1) i 2) y v w
  simp only [he, position_second_variation_recurrence]
  rw [fderiv_div_const_apply
    ((velocitySecondVariation_contDiff n v w i 1).differentiable (by simp) x),
    ← velocityThirdVariation_eq]

@[simp] theorem position_third_variation_zero (x u v w : Space) (i : Fin 3) :
    TimeTaylor.thirdCoefficient 0 x u v w i = 0 := by
  rw [TimeTaylor.thirdCoefficient, ← triple_fderiv_apply_eq_third
    (position_coefficient_contDiff 0 i 3)]
  simp [TimeTaylor.coefficient_zero, (hasFDerivAt_apply i _).fderiv]

private theorem four_products_derivative
    (a b c d e f g h : Space → ℝ) (x u : Space)
    (ha : DifferentiableAt ℝ a x) (hb : DifferentiableAt ℝ b x)
    (hc : DifferentiableAt ℝ c x) (hd : DifferentiableAt ℝ d x)
    (he : DifferentiableAt ℝ e x) (hf : DifferentiableAt ℝ f x)
    (hg : DifferentiableAt ℝ g x) (hh : DifferentiableAt ℝ h x) :
    fderiv ℝ (fun y => a y * b y + c y * d y + e y * f y + g y * h y) x u =
      fderiv ℝ a x u * b x + a x * fderiv ℝ b x u +
      fderiv ℝ c x u * d x + c x * fderiv ℝ d x u +
      fderiv ℝ e x u * f x + e x * fderiv ℝ f x u +
      fderiv ℝ g x u * h x + g x * fderiv ℝ h x u := by
  have hsum : HasFDerivAt
      (fun y => a y * b y + c y * d y + e y * f y + g y * h y)
      ((a x • fderiv ℝ b x + b x • fderiv ℝ a x) +
        (c x • fderiv ℝ d x + d x • fderiv ℝ c x) +
        (e x • fderiv ℝ f x + f x • fderiv ℝ e x) +
        (g x • fderiv ℝ h x + h x • fderiv ℝ g x)) x := by
    simpa only [Pi.add_apply, Pi.mul_apply] using!
      (((ha.hasFDerivAt.mul hb.hasFDerivAt).add
        (hc.hasFDerivAt.mul hd.hasFDerivAt)).add
        (he.hasFDerivAt.mul hf.hasFDerivAt)).add
        (hg.hasFDerivAt.mul hh.hasFDerivAt)
  rw [hsum.fderiv]
  simp only [add_apply, smul_apply, smul_eq_mul]
  ring

private noncomputable def secondConvolution (n : ℕ) (v w : Space) (i : Fin 3)
    (a : ℕ → Space → ℝ) (y : Space) : ℝ :=
  ∑ k ∈ Finset.range (n + 1),
    (fderiv ℝ (fun z => fderiv ℝ (a k) z w) y v * velocityJet (n - k) y i +
      fderiv ℝ (a k) y w * velocityVariation (n - k) y v i +
      fderiv ℝ (a k) y v * velocityVariation (n - k) y w i +
      a k y * velocitySecondVariation (n - k) y v w i)

private theorem secondConvolution_differentiable (n : ℕ) (x v w : Space) (i : Fin 3)
    (a : ℕ → Space → ℝ) (ha : ∀ k, ContDiff ℝ 3 (a k)) :
    DifferentiableAt ℝ (secondConvolution n v w i a) x := by
  apply DifferentiableAt.fun_sum
  intro k _
  exact (((((fderiv_apply_contDiff (r := 1)
    (fderiv_apply_contDiff (r := 2) (ha k) w) v).differentiable (by simp) x).mul
    (velocityJet_differentiable (n - k) i x)).add
    (((fderiv_apply_contDiff (r := 2) (ha k) w).differentiable (by norm_num) x).mul
      ((velocityVariation_contDiff (n - k) v i 1).differentiable (by simp) x))).add
    (((fderiv_apply_contDiff (r := 2) (ha k) v).differentiable (by norm_num) x).mul
      ((velocityVariation_contDiff (n - k) w i 1).differentiable (by simp) x))).add
    (((ha k).differentiable (by norm_num) x).mul
      ((velocitySecondVariation_contDiff (n - k) v w i 1).differentiable (by simp) x))

private theorem secondConvolution_derivative (n : ℕ) (x u v w : Space) (i : Fin 3)
    (a : ℕ → Space → ℝ) (ha : ∀ k, ContDiff ℝ 3 (a k)) :
    fderiv ℝ (secondConvolution n v w i a) x u =
      ∑ k ∈ Finset.range (n + 1),
        (fderiv ℝ (fun y => fderiv ℝ (fun z => fderiv ℝ (a k) z w) y v) x u *
            velocityJet (n - k) x i +
          fderiv ℝ (fun z => fderiv ℝ (a k) z w) x v * velocityVariation (n - k) x u i +
          fderiv ℝ (fun z => fderiv ℝ (a k) z w) x u * velocityVariation (n - k) x v i +
          fderiv ℝ (a k) x w * velocitySecondVariation (n - k) x u v i +
          fderiv ℝ (fun z => fderiv ℝ (a k) z v) x u * velocityVariation (n - k) x w i +
          fderiv ℝ (a k) x v * velocitySecondVariation (n - k) x u w i +
          fderiv ℝ (a k) x u * velocitySecondVariation (n - k) x v w i +
          a k x * velocityThirdVariation (n - k) x u v w i) := by
  have ha0 (k : ℕ) := (ha k).differentiable (by norm_num) x
  have ha1 (k : ℕ) (d : Space) :=
    (fderiv_apply_contDiff (r := 2) (ha k) d).differentiable (by norm_num) x
  have ha2 (k : ℕ) := (fderiv_apply_contDiff (r := 1)
    (fderiv_apply_contDiff (r := 2) (ha k) w) v).differentiable (by simp) x
  have hb0 (k : ℕ) := velocityJet_differentiable k i x
  have hb1 (k : ℕ) (d : Space) :=
    (velocityVariation_contDiff k d i 1).differentiable (by simp) x
  have hb2 (k : ℕ) :=
    (velocitySecondVariation_contDiff k v w i 1).differentiable (by simp) x
  unfold secondConvolution
  rw [fderiv_fun_sum (A := fun k y =>
    fderiv ℝ (fun z => fderiv ℝ (a k) z w) y v * velocityJet (n - k) y i +
      fderiv ℝ (a k) y w * velocityVariation (n - k) y v i +
      fderiv ℝ (a k) y v * velocityVariation (n - k) y w i +
      a k y * velocitySecondVariation (n - k) y v w i)
    (fun k _ => ((((ha2 k).mul (hb0 (n - k))).add
    ((ha1 k w).mul (hb1 (n - k) v))).add
    ((ha1 k v).mul (hb1 (n - k) w))).add ((ha0 k).mul (hb2 (n - k)))), sum_apply]
  apply Finset.sum_congr rfl
  intro k _
  rw [four_products_derivative _ _ _ _ _ _ _ _ x u
    (ha2 k) (hb0 (n - k)) (ha1 k w) (hb1 (n - k) v)
    (ha1 k v) (hb1 (n - k) w) (ha0 k) (hb2 (n - k))]
  simp only [← velocityVariation_eq, ← velocitySecondVariation_eq, ← velocityThirdVariation_eq]

theorem sin_third_variation_recurrence (n : ℕ) (x u v w : Space) (i : Fin 3) :
    sinThirdVariation (n + 1) x u v w i =
      (∑ k ∈ Finset.range (n + 1),
        (cosThirdVariation k x u v w i * velocityJet (n - k) x i +
          cosSecondVariation k x v w i * velocityVariation (n - k) x u i +
          cosSecondVariation k x u w i * velocityVariation (n - k) x v i +
          cosVariation k x w i * velocitySecondVariation (n - k) x u v i +
          cosSecondVariation k x u v i * velocityVariation (n - k) x w i +
          cosVariation k x v i * velocitySecondVariation (n - k) x u w i +
          cosVariation k x u i * velocitySecondVariation (n - k) x v w i +
          cosJet k x i * velocityThirdVariation (n - k) x u v w i)) / (n + 1) := by
  unfold sinThirdVariation
  simp only [sin_second_variation_recurrence, cosSecondVariation, cosVariation]
  change fderiv ℝ (fun y => secondConvolution n v w i (fun k z => cosJet k z i) y /
    (n + 1)) x u = _
  rw [fderiv_div_const_apply (secondConvolution_differentiable n x v w i _
    (fun k => (trigJet_contDiff k i 3).2))]
  rw [secondConvolution_derivative n x u v w i _ (fun k => (trigJet_contDiff k i 3).2)]
  rfl

theorem cos_third_variation_recurrence (n : ℕ) (x u v w : Space) (i : Fin 3) :
    cosThirdVariation (n + 1) x u v w i =
      -(∑ k ∈ Finset.range (n + 1),
        (sinThirdVariation k x u v w i * velocityJet (n - k) x i +
          sinSecondVariation k x v w i * velocityVariation (n - k) x u i +
          sinSecondVariation k x u w i * velocityVariation (n - k) x v i +
          sinVariation k x w i * velocitySecondVariation (n - k) x u v i +
          sinSecondVariation k x u v i * velocityVariation (n - k) x w i +
          sinVariation k x v i * velocitySecondVariation (n - k) x u w i +
          sinVariation k x u i * velocitySecondVariation (n - k) x v w i +
          sinJet k x i * velocityThirdVariation (n - k) x u v w i)) / (n + 1) := by
  unfold cosThirdVariation
  simp only [cos_second_variation_recurrence, sinSecondVariation, sinVariation]
  change fderiv ℝ (fun y => -secondConvolution n v w i (fun k z => sinJet k z i) y /
    (n + 1)) x u = _
  rw [fderiv_div_const_apply
    (f := fun y => -secondConvolution n v w i (fun k z => sinJet k z i) y)
    (secondConvolution_differentiable n x v w i _ (fun k => (trigJet_contDiff k i 3).1)).neg,
    fderiv_fun_neg, neg_apply]
  rw [secondConvolution_derivative n x u v w i _ (fun k => (trigJet_contDiff k i 3).1)]
  rfl

end TimeJets
end ABCFlow

