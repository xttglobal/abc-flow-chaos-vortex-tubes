/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.VariationalTaylor

/-!
# Exact spatially differentiated time-jet recurrences

Every variation below is the derivative in an initial-state direction of
a previously proved actual time coefficient. The recurrences can therefore
be enclosed by rational arithmetic and used with `coverFlow_fderiv_error`.
-/

set_option autoImplicit false

namespace ABCFlow.TimeJets

noncomputable def sinVariation (n : ℕ) (x u : Space) (i : Fin 3) : ℝ :=
  fderiv ℝ (fun y => sinJet n y i) x u

noncomputable def cosVariation (n : ℕ) (x u : Space) (i : Fin 3) : ℝ :=
  fderiv ℝ (fun y => cosJet n y i) x u

noncomputable def velocityVariation (n : ℕ) (x u : Space) (i : Fin 3) : ℝ :=
  sinVariation n x u (sinIndex i) + cosVariation n x u (cosIndex i)

@[simp] theorem sinVariation_zero (x u : Space) (i : Fin 3) :
    sinVariation 0 x u i = Real.cos (x i) * u i := by
  unfold sinVariation
  simp only [sinJet_zero, (hasFDerivAt_apply i x).sin.fderiv,
    smul_apply, ContinuousLinearMap.proj_apply, smul_eq_mul]

@[simp] theorem cosVariation_zero (x u : Space) (i : Fin 3) :
    cosVariation 0 x u i = -Real.sin (x i) * u i := by
  unfold cosVariation
  simp only [cosJet_zero, (hasFDerivAt_apply i x).cos.fderiv,
    smul_apply, ContinuousLinearMap.proj_apply, smul_eq_mul]

theorem velocityVariation_eq (n : ℕ) (x u : Space) (i : Fin 3) :
    velocityVariation n x u i = fderiv ℝ (fun y => velocityJet n y i) x u := by
  unfold velocityVariation velocityJet
  rw [fderiv_fun_add ((trigJet_differentiable n (sinIndex i)).1 x)
    ((trigJet_differentiable n (cosIndex i)).2 x), add_apply]
  rfl

private theorem fderiv_div_const_apply {f : Space → ℝ} {x : Space}
    (hf : DifferentiableAt ℝ f x) (c : ℝ) (u : Space) :
    fderiv ℝ (fun y => f y / c) x u = fderiv ℝ f x u / c := by
  simp only [div_eq_mul_inv, fderiv_mul_const hf, smul_apply, smul_eq_mul]
  ring

theorem position_variation_recurrence (n : ℕ) (x u : Space) (i : Fin 3) :
    fderiv ℝ (fun y => TimeTaylor.coefficient (n + 1) y i) x u =
      velocityVariation n x u i / (n + 1) := by
  simp only [position_recurrence]
  rw [fderiv_div_const_apply (velocityJet_differentiable n i x), ← velocityVariation_eq]

private theorem convolution_fderiv_apply (n : ℕ) (x u : Space) (i : Fin 3)
    (a : ℕ → Space → ℝ) (ha : ∀ k, Differentiable ℝ (a k)) :
    fderiv ℝ (fun y => ∑ k ∈ Finset.range (n + 1),
      a k y * velocityJet (n - k) y i) x u =
        ∑ k ∈ Finset.range (n + 1),
          (fderiv ℝ (a k) x u * velocityJet (n - k) x i +
            a k x * velocityVariation (n - k) x u i) := by
  rw [fderiv_fun_sum (A := fun k y => a k y * velocityJet (n - k) y i)
    (fun k _ => (ha k x).mul (velocityJet_differentiable (n - k) i x)), sum_apply]
  apply Finset.sum_congr rfl
  intro k _
  rw [fderiv_fun_mul (ha k x) (velocityJet_differentiable (n - k) i x), add_apply,
    smul_apply, smul_apply, smul_eq_mul, smul_eq_mul, ← velocityVariation_eq]
  ring

theorem sin_variation_recurrence (n : ℕ) (x u : Space) (i : Fin 3) :
    sinVariation (n + 1) x u i =
      (∑ k ∈ Finset.range (n + 1),
        (cosVariation k x u i * velocityJet (n - k) x i +
          cosJet k x i * velocityVariation (n - k) x u i)) / (n + 1) := by
  unfold sinVariation
  simp only [sin_recurrence]
  rw [fderiv_div_const_apply
    (f := fun y => ∑ k ∈ Finset.range (n + 1), cosJet k y i * velocityJet (n - k) y i)
    (DifferentiableAt.fun_sum fun k _ => ((trigJet_differentiable k i).2 x).mul
      (velocityJet_differentiable (n - k) i x))]
  rw [convolution_fderiv_apply n x u i _ (fun k => (trigJet_differentiable k i).2)]
  rfl

theorem cos_variation_recurrence (n : ℕ) (x u : Space) (i : Fin 3) :
    cosVariation (n + 1) x u i =
      -(∑ k ∈ Finset.range (n + 1),
        (sinVariation k x u i * velocityJet (n - k) x i +
          sinJet k x i * velocityVariation (n - k) x u i)) / (n + 1) := by
  unfold cosVariation
  simp only [cos_recurrence]
  rw [fderiv_div_const_apply
    (f := fun y => -(∑ k ∈ Finset.range (n + 1), sinJet k y i * velocityJet (n - k) y i))
    (DifferentiableAt.fun_sum fun k _ => ((trigJet_differentiable k i).1 x).mul
      (velocityJet_differentiable (n - k) i x)).neg,
    fderiv_fun_neg, neg_apply]
  rw [convolution_fderiv_apply n x u i _ (fun k => (trigJet_differentiable k i).1)]
  rfl

theorem trigVariation_abs_le (n : ℕ) (x u : Space) (i : Fin 3) :
    |sinVariation n x u i| ≤ ((n + 1 : ℝ) * 2 ^ n) * ‖u‖ ∧
      |cosVariation n x u i| ≤ ((n + 1 : ℝ) * 2 ^ n) * ‖u‖ := by
  constructor
  · exact (ContinuousLinearMap.le_opNorm _ u).trans
      (mul_le_mul_of_nonneg_right (trigJet_fderiv_norm_le n x i).1 (norm_nonneg _))
  · exact (ContinuousLinearMap.le_opNorm _ u).trans
      (mul_le_mul_of_nonneg_right (trigJet_fderiv_norm_le n x i).2 (norm_nonneg _))

end ABCFlow.TimeJets
