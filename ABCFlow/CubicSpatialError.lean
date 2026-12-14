/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourthSpatialBounds
import ABCFlow.FlowThirdDerivative
import Mathlib.Analysis.Calculus.MeanValue

/-! Moving a cubic spatial derivative from a certified center to an actual
source point requires a fourth-derivative bound. These estimates cover the
whole connecting segment using a global actual-flow majorant. -/

set_option autoImplicit false

namespace ABCFlow

theorem coverFlow_second_coordinate_spatial_error (x δ : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1/2) :
    ‖iteratedFDeriv ℝ 2 (fun y => coverFlow t y i) (x+δ) -
      iteratedFDeriv ℝ 2 (fun y => coverFlow t y i) x‖ ≤
      thirdSpatialMajorant (2*|t|) * ‖δ‖ := by
  have hf : ContDiff ℝ 3 (fun y => coverFlow t y i) :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp (coverFlow_contDiff_spatial t 3)
  have hd : Differentiable ℝ (iteratedFDeriv ℝ 2 (fun y => coverFlow t y i)) :=
    hf.differentiable_iteratedFDeriv (by norm_num)
  have h := Convex.norm_image_sub_le_of_norm_fderiv_le
    (s := Set.univ) (fun y _ => hd y)
    (fun y _ => by
      rw [norm_fderiv_iteratedFDeriv]
      exact coverFlow_third_coordinate_norm_le y i ht)
    convex_univ (Set.mem_univ x) (Set.mem_univ (x+δ))
  simpa only [add_sub_cancel_left] using h

theorem flowHessian_spatial_error (x δ u v : Space)
    {t : ℝ} (ht : |t| < 1/2) :
    ‖flowHessian t (x+δ) u v - flowHessian t x u v‖ ≤
      thirdSpatialMajorant (2*|t|) * (‖δ‖ * (‖u‖ * ‖v‖)) := by
  have hB := thirdSpatialMajorant_nonneg (show 0 ≤ 2*|t| by positivity)
    (show 2*|t| < 1 by linarith)
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  have h := (iteratedFDeriv ℝ 2 (fun y => coverFlow t y i) (x+δ) -
    iteratedFDeriv ℝ 2 (fun y => coverFlow t y i) x).le_opNorm ![u,v]
  have hb := mul_le_mul_of_nonneg_right (coverFlow_second_coordinate_spatial_error x δ i ht)
    (show 0 ≤ ∏ j : Fin 2, ‖(![u,v] j)‖ from Finset.prod_nonneg fun _ _ => norm_nonneg _)
  simpa only [sub_apply, ← flowHessian_coordinate, Pi.sub_apply,
    Fin.prod_univ_succ, Matrix.cons_val_zero, Matrix.cons_val_succ,
    Fin.prod_univ_zero, mul_one, mul_assoc] using h.trans hb

theorem coverFlow_third_coordinate_spatial_error (x δ : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1/2) :
    ‖iteratedFDeriv ℝ 3 (fun y => coverFlow t y i) (x+δ) -
      iteratedFDeriv ℝ 3 (fun y => coverFlow t y i) x‖ ≤
      fourthSpatialMajorant (2*|t|) * ‖δ‖ := by
  have hf : ContDiff ℝ 4 (fun y => coverFlow t y i) :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp (coverFlow_contDiff_spatial t 4)
  have hd : Differentiable ℝ (iteratedFDeriv ℝ 3 (fun y => coverFlow t y i)) :=
    hf.differentiable_iteratedFDeriv (by norm_num)
  have h := Convex.norm_image_sub_le_of_norm_fderiv_le
    (s := Set.univ) (fun y _ => hd y)
    (fun y _ => by
      rw [norm_fderiv_iteratedFDeriv]
      exact coverFlow_fourth_coordinate_norm_le y i ht)
    convex_univ (Set.mem_univ x) (Set.mem_univ (x+δ))
  simpa only [add_sub_cancel_left] using h

/-- Actual vector-valued third-derivative displacement, for every source and
ordered triple of real directions. The bound is uniform in the base point. -/
theorem flowThirdDerivative_spatial_error (x δ u v w : Space)
    {t : ℝ} (ht : |t| < 1/2) :
    ‖flowThirdDerivative t (x+δ) u v w - flowThirdDerivative t x u v w‖ ≤
      fourthSpatialMajorant (2*|t|) * (‖δ‖ * (‖u‖ * (‖v‖ * ‖w‖))) := by
  have hB := fourthSpatialMajorant_nonneg (show 0 ≤ 2*|t| by positivity)
    (show 2*|t| < 1 by linarith)
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  have h := (iteratedFDeriv ℝ 3 (fun y => coverFlow t y i) (x+δ) -
    iteratedFDeriv ℝ 3 (fun y => coverFlow t y i) x).le_opNorm ![u,v,w]
  have hb := mul_le_mul_of_nonneg_right (coverFlow_third_coordinate_spatial_error x δ i ht)
    (show 0 ≤ ∏ j : Fin 3, ‖(![u,v,w] j)‖ from Finset.prod_nonneg fun _ _ => norm_nonneg _)
  simpa only [sub_apply, ← flowThirdDerivative_coordinate, Pi.sub_apply,
    Fin.prod_univ_succ, Matrix.cons_val_zero, Matrix.cons_val_succ,
    Fin.prod_univ_zero, mul_one, mul_assoc] using h.trans hb

end ABCFlow

