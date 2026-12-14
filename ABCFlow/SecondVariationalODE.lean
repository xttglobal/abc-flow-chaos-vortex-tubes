/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FlowHessian
import ABCFlow.HigherVariationalTaylor

/-!
# The second variational equation for the actual flow Hessian
-/

set_option autoImplicit false

namespace ABCFlow

private theorem polynomial_one_second_coordinate (t : ℝ) (x u v : Space) (i : Fin 3) :
    iteratedFDeriv ℝ 2 (fun y => TimeTaylor.polynomial 1 y t i) x ![u, v] =
      t * hessian x u v i := by
  let F : Space → Space := fun y => y + t • field y
  have hf : ContDiff ℝ 2 F := contDiff_id.add ((field_contDiff 2).const_smul t)
  have hdf : fderiv ℝ F = fun y => ContinuousLinearMap.id ℝ Space + t • jacobian y := by
    funext y
    change fderiv ℝ (fun z => z + t • field z) y = _
    rw [fderiv_fun_add (f := fun z : Space => z) (g := fun z => t • field z)
      differentiableAt_id ((field_hasFDerivAt y).differentiableAt.const_smul t)]
    change fderiv ℝ (id : Space → Space) y + fderiv ℝ (fun z => t • field z) y = _
    rw [fderiv_id, fderiv_fun_const_smul (field_hasFDerivAt y).differentiableAt, field_fderiv]
  have hD2 : iteratedFDeriv ℝ 2 F x ![u, v] = t • hessian x u v := by
    rw [iteratedFDeriv_two_apply, hdf, fderiv_const_add,
      fderiv_fun_const_smul ((jacobian_contDiff 1).differentiable (by simp) x)]
    simp only [smul_apply, Matrix.cons_val_zero, Matrix.cons_val_one, jacobian_fderiv_apply]
  have he : (fun y => TimeTaylor.polynomial 1 y t i) =
      (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ) ∘ F := by
    funext y
    simp [TimeTaylor.polynomial, Finset.sum_range_succ, F, mul_comm]
  rw [he]
  have hh := (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).iteratedFDeriv_comp_left
    hf.contDiffAt (x := x) (i := 2) le_rfl
  rw [hh]
  change (iteratedFDeriv ℝ 2 F x ![u, v]) i = _
  rw [hD2]
  rfl

theorem flowHessian_linear_error (x u v : Space) {t : ℝ} (ht : |t| < 1 / 4) :
    ‖flowHessian t x u v - t • hessian x u v‖ ≤ 24 * |t| ^ 2 * (‖u‖ * ‖v‖) := by
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  have hp : ContDiff ℝ 2 (fun y => TimeTaylor.polynomial 1 y t i) := by
    unfold TimeTaylor.polynomial
    exact ContDiff.sum fun k _ => (position_coefficient_contDiff k i 2).mul contDiff_const
  have hf : ContDiff ℝ 2 (fun y => coverFlow t y i) :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp (coverFlow_contDiff_spatial t 2)
  have he := (iteratedFDeriv ℝ 2 (fun y => coverFlow t y i - TimeTaylor.polynomial 1 y t i) x).le_opNorm
    ![u, v]
  have hb := mul_le_mul_of_nonneg_right
    (TimeTaylor.remainder_one_second_derivative_bound x i ht)
    (show 0 ≤ ∏ j : Fin 2, ‖(![u, v] j)‖ from Finset.prod_nonneg fun _ _ => norm_nonneg _)
  have h := he.trans hb
  rw [fun_iteratedFDeriv_sub_apply hf.contDiffAt hp.contDiffAt, sub_apply,
    ← flowHessian_coordinate, polynomial_one_second_coordinate] at h
  simpa only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Fin.prod_univ_succ,
    Matrix.cons_val_zero, Matrix.cons_val_succ, Fin.prod_univ_zero, mul_one] using h

theorem flowHessian_hasDerivAt_zero (x u v : Space) :
    HasDerivAt (fun t => flowHessian t x u v) (hessian x u v) 0 := by
  apply hasDerivAt_zero_of_quadratic_remainder (C := 24 * (‖u‖ * ‖v‖))
    (R := 1 / 4) (by norm_num)
  intro t ht
  simpa only [flowHessian_zero, zero_apply, sub_zero, mul_assoc, mul_left_comm, mul_comm] using
    flowHessian_linear_error x u v ht

/-- Both the transported curvature and Hessian forcing are included in
the actual second variational equation. -/
theorem flowHessian_hasDerivAt (x u v : Space) (t : ℝ) :
    HasDerivAt (fun s => flowHessian s x u v)
      (jacobian (coverFlow t x) (flowHessian t x u v) +
        hessian (coverFlow t x) (flowDerivative t x u) (flowDerivative t x v)) t := by
  have h₁ := flowHessian_hasDerivAt_zero (coverFlow t x) (flowDerivative t x u) (flowDerivative t x v)
  have h₂ := (flowDerivative_hasDerivAt_zero (coverFlow t x)).clm_apply
    (hasDerivAt_const (0 : ℝ) (flowHessian t x u v))
  have h₀ : HasDerivAt (fun s => flowHessian (s + t) x u v)
      (hessian (coverFlow t x) (flowDerivative t x u) (flowDerivative t x v) +
        jacobian (coverFlow t x) (flowHessian t x u v)) 0 := by
    simp_rw [flowHessian_add]
    simpa only [Pi.add_apply, map_zero, add_zero] using! h₁.add h₂
  have h : HasDerivAt (fun s => flowHessian (s + t) x u v)
      (jacobian (coverFlow t x) (flowHessian t x u v) +
        hessian (coverFlow t x) (flowDerivative t x u) (flowDerivative t x v)) (t - t) := by
    simpa only [sub_self, add_comm (hessian (coverFlow t x) (flowDerivative t x u) (flowDerivative t x v))
      (jacobian (coverFlow t x) (flowHessian t x u v))] using h₀
  have h' := h.comp_sub_const t t
  simpa only [sub_add_cancel] using h'

end ABCFlow
