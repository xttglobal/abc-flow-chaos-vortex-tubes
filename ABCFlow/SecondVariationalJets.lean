/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SecondVariationalTaylor
import ABCFlow.VariationalJets

/-!
# Exact twice-differentiated time-jet recurrences

Every second variation is a derivative of an actual first variation.
Each convolution includes both mixed product terms, as well as the
second variation of each factor.
-/

set_option autoImplicit false

namespace ABCFlow

theorem fderiv_apply_contDiff {f : Space → ℝ} {r : ℕ∞}
    (hf : ContDiff ℝ (r + 1) f) (u : Space) :
    ContDiff ℝ r (fun x => fderiv ℝ f x u) :=
  (hf.fderiv_right le_rfl).clm_apply contDiff_const

theorem fderiv_fderiv_apply_eq_second {f : Space → ℝ} (hf : ContDiff ℝ 2 f) (x u v : Space) :
    fderiv ℝ (fun y => fderiv ℝ f y v) x u = iteratedFDeriv ℝ 2 f x ![u, v] := by
  have hd := (((hf.fderiv_right (m := 1) (by norm_num)).differentiable (by simp) x).hasFDerivAt).clm_apply
    (hasFDerivAt_const v x)
  rw [hd.fderiv, iteratedFDeriv_two_apply]
  simp

namespace TimeJets

theorem trigVariation_contDiff (n : ℕ) (u : Space) (i : Fin 3) (r : ℕ∞) :
    ContDiff ℝ r (fun x => sinVariation n x u i) ∧ ContDiff ℝ r (fun x => cosVariation n x u i) :=
  ⟨fderiv_apply_contDiff (trigJet_contDiff n i (r + 1)).1 u,
    fderiv_apply_contDiff (trigJet_contDiff n i (r + 1)).2 u⟩

theorem velocityVariation_contDiff (n : ℕ) (u : Space) (i : Fin 3) (r : ℕ∞) :
    ContDiff ℝ r (fun x => velocityVariation n x u i) :=
  (trigVariation_contDiff n u (sinIndex i) r).1.add (trigVariation_contDiff n u (cosIndex i) r).2

noncomputable def sinSecondVariation (n : ℕ) (x u v : Space) (i : Fin 3) : ℝ :=
  fderiv ℝ (fun y => sinVariation n y v i) x u

noncomputable def cosSecondVariation (n : ℕ) (x u v : Space) (i : Fin 3) : ℝ :=
  fderiv ℝ (fun y => cosVariation n y v i) x u

noncomputable def velocitySecondVariation (n : ℕ) (x u v : Space) (i : Fin 3) : ℝ :=
  sinSecondVariation n x u v (sinIndex i) + cosSecondVariation n x u v (cosIndex i)

@[simp] theorem sinSecondVariation_zero (x u v : Space) (i : Fin 3) :
    sinSecondVariation 0 x u v i = -Real.sin (x i) * u i * v i := by
  unfold sinSecondVariation
  simp only [sinVariation_zero]
  rw [(((hasFDerivAt_apply i x).cos).mul_const (v i)).fderiv]
  simp only [smul_apply, ContinuousLinearMap.proj_apply, smul_eq_mul]
  ring

@[simp] theorem cosSecondVariation_zero (x u v : Space) (i : Fin 3) :
    cosSecondVariation 0 x u v i = -Real.cos (x i) * u i * v i := by
  unfold cosSecondVariation
  simp only [cosVariation_zero]
  have hd : HasFDerivAt (fun y : Space => -Real.sin (y i) * v i)
      ((v i) • (-(Real.cos (x i) • (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ)))) x := by
    simpa only [Pi.neg_apply] using! (((hasFDerivAt_apply i x).sin).neg).mul_const (v i)
  rw [hd.fderiv]
  simp only [smul_apply, neg_apply, ContinuousLinearMap.proj_apply, smul_eq_mul]
  ring

theorem velocitySecondVariation_eq (n : ℕ) (x u v : Space) (i : Fin 3) :
    velocitySecondVariation n x u v i = fderiv ℝ (fun y => velocityVariation n y v i) x u := by
  unfold velocitySecondVariation velocityVariation
  rw [fderiv_fun_add
    ((trigVariation_contDiff n v (sinIndex i) 1).1.differentiable (by simp) x)
    ((trigVariation_contDiff n v (cosIndex i) 1).2.differentiable (by simp) x), add_apply]
  rfl

private theorem fderiv_div_const_apply {f : Space → ℝ} {x : Space}
    (hf : DifferentiableAt ℝ f x) (c : ℝ) (u : Space) :
    fderiv ℝ (fun y => f y / c) x u = fderiv ℝ f x u / c := by
  simp only [div_eq_mul_inv, fderiv_mul_const hf, smul_apply, smul_eq_mul]
  ring

theorem position_second_variation_recurrence (n : ℕ) (x u v : Space) (i : Fin 3) :
    TimeTaylor.secondCoefficient (n + 1) x u v i = velocitySecondVariation n x u v i / (n + 1) := by
  rw [TimeTaylor.secondCoefficient, ← fderiv_fderiv_apply_eq_second
    (position_coefficient_contDiff (n + 1) i 2)]
  simp only [position_variation_recurrence]
  rw [fderiv_div_const_apply ((velocityVariation_contDiff n v i 1).differentiable (by simp) x),
    ← velocitySecondVariation_eq]

@[simp] theorem position_second_variation_zero (x u v : Space) (i : Fin 3) :
    TimeTaylor.secondCoefficient 0 x u v i = 0 := by
  rw [TimeTaylor.secondCoefficient, ← fderiv_fderiv_apply_eq_second
    (position_coefficient_contDiff 0 i 2)]
  simp [TimeTaylor.coefficient_zero, (hasFDerivAt_apply i _).fderiv]

private theorem convolution_derivative (n : ℕ) (x u v : Space) (i : Fin 3)
    (a : ℕ → Space → ℝ) (ha : ∀ k, ContDiff ℝ 2 (a k)) :
    fderiv ℝ (fun y => ∑ k ∈ Finset.range (n + 1),
      (fderiv ℝ (a k) y v * velocityJet (n - k) y i + a k y * velocityVariation (n - k) y v i)) x u =
      ∑ k ∈ Finset.range (n + 1),
        (fderiv ℝ (fun y => fderiv ℝ (a k) y v) x u * velocityJet (n - k) x i +
          fderiv ℝ (a k) x v * velocityVariation (n - k) x u i +
          fderiv ℝ (a k) x u * velocityVariation (n - k) x v i +
          a k x * velocitySecondVariation (n - k) x u v i) := by
  have ha' (k : ℕ) := (ha k).differentiable (by norm_num) x
  have hd (k : ℕ) := (fderiv_apply_contDiff (r := 1) (ha k) v).differentiable (by simp) x
  have hv (k : ℕ) := (velocityVariation_contDiff k v i 1).differentiable (by simp) x
  rw [fderiv_fun_sum (A := fun k y =>
    fderiv ℝ (a k) y v * velocityJet (n - k) y i + a k y * velocityVariation (n - k) y v i)
    (fun k _ => (hd k |>.mul (velocityJet_differentiable (n - k) i x)).add
    ((ha' k).mul (hv (n - k)))), sum_apply]
  apply Finset.sum_congr rfl
  intro k _
  rw [fderiv_fun_add
    (f := fun y => fderiv ℝ (a k) y v * velocityJet (n - k) y i)
    (g := fun y => a k y * velocityVariation (n - k) y v i)
    ((hd k).mul (velocityJet_differentiable (n - k) i x)) ((ha' k).mul (hv (n - k))),
    add_apply, fderiv_fun_mul (hd k) (velocityJet_differentiable (n - k) i x),
    fderiv_fun_mul (ha' k) (hv (n - k))]
  simp only [add_apply, smul_apply, smul_eq_mul, ← velocityVariation_eq, ← velocitySecondVariation_eq]
  ring

private theorem convolution_differentiable (n : ℕ) (x v : Space) (i : Fin 3)
    (a : ℕ → Space → ℝ) (ha : ∀ k, ContDiff ℝ 2 (a k)) :
    DifferentiableAt ℝ (fun y => ∑ k ∈ Finset.range (n + 1),
      (fderiv ℝ (a k) y v * velocityJet (n - k) y i + a k y * velocityVariation (n - k) y v i)) x :=
  DifferentiableAt.fun_sum fun k _ =>
    (((fderiv_apply_contDiff (r := 1) (ha k) v).differentiable (by simp) x).mul
      (velocityJet_differentiable (n - k) i x)).add
      (((ha k).differentiable (by norm_num) x).mul
        ((velocityVariation_contDiff (n - k) v i 1).differentiable (by simp) x))

theorem sin_second_variation_recurrence (n : ℕ) (x u v : Space) (i : Fin 3) :
    sinSecondVariation (n + 1) x u v i =
      (∑ k ∈ Finset.range (n + 1),
        (cosSecondVariation k x u v i * velocityJet (n - k) x i +
          cosVariation k x v i * velocityVariation (n - k) x u i +
          cosVariation k x u i * velocityVariation (n - k) x v i +
          cosJet k x i * velocitySecondVariation (n - k) x u v i)) / (n + 1) := by
  unfold sinSecondVariation
  simp only [sin_variation_recurrence, cosVariation]
  rw [fderiv_div_const_apply (convolution_differentiable n x v i _
    (fun k => (trigJet_contDiff k i 2).2))]
  rw [convolution_derivative n x u v i _ (fun k => (trigJet_contDiff k i 2).2)]
  rfl

theorem cos_second_variation_recurrence (n : ℕ) (x u v : Space) (i : Fin 3) :
    cosSecondVariation (n + 1) x u v i =
      -(∑ k ∈ Finset.range (n + 1),
        (sinSecondVariation k x u v i * velocityJet (n - k) x i +
          sinVariation k x v i * velocityVariation (n - k) x u i +
          sinVariation k x u i * velocityVariation (n - k) x v i +
          sinJet k x i * velocitySecondVariation (n - k) x u v i)) / (n + 1) := by
  unfold cosSecondVariation
  simp only [cos_variation_recurrence, sinVariation]
  rw [fderiv_div_const_apply
    (f := fun y => -(∑ k ∈ Finset.range (n + 1),
      (fderiv ℝ (fun z => sinJet k z i) y v * velocityJet (n - k) y i +
        sinJet k y i * velocityVariation (n - k) y v i)))
    (convolution_differentiable n x v i _
    (fun k => (trigJet_contDiff k i 2).1)).neg, fderiv_fun_neg, neg_apply]
  rw [convolution_derivative n x u v i _ (fun k => (trigJet_contDiff k i 2).1)]
  rfl

end TimeJets
end ABCFlow
