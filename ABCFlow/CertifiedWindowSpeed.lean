/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ABCGoal

/-! Quantitative vertical speed over the full actual certified event windows.
These are the installed Lean crossing windows, not an identification of every
different time slab used internally by the numerical producer. -/

set_option autoImplicit false
namespace ABCFlow

theorem legWindows_speed_gt_109 (e : Fin 9) :
    (109 : ℝ) / 100 < (legWindows e).window.speed := by
  fin_cases e
  · change (109 : ℝ) / 100 < ((N0Return.event.fieldBox 2).lo : ℝ)
    norm_num [N0Return.event, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  · change (109 : ℝ) / 100 < ((N0Return.event.fieldBox 2).lo : ℝ)
    norm_num [N0Return.event, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  · change (109 : ℝ) / 100 < ((Leg2.event.fieldBox 2).lo : ℝ)
    norm_num [Leg2.event, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  · change (109 : ℝ) / 100 < ((Leg3.event.fieldBox 2).lo : ℝ)
    norm_num [Leg3.event, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  · change (109 : ℝ) / 100 < ((Leg4.event.fieldBox 2).lo : ℝ)
    norm_num [Leg4.event, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  · change (109 : ℝ) / 100 < ((M0QuadraticWindow.event.fieldBox 2).lo : ℝ)
    norm_num [M0QuadraticWindow.event, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  · change (109 : ℝ) / 100 < ((Leg6.event.fieldBox 2).lo : ℝ)
    norm_num [Leg6.event, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  · change (109 : ℝ) / 100 < ((Leg7.event.fieldBox 2).lo : ℝ)
    norm_num [Leg7.event, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  · change (109 : ℝ) / 100 < ((Leg8.event.fieldBox 2).lo : ℝ)
    norm_num [Leg8.event, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]

/-- Every initial point of every closed source square, and every real time
throughout that leg's installed crossing window, has the stated speed. -/
theorem certified_window_field_speed_gt_109 (e : Fin 9) (u : HSet.square)
    {t : ℝ} (ht : t ∈ Set.Icc (legWindows e).window.left (legWindows e).window.right) :
    (109 : ℝ) / 100 <
      field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u)) 2 :=
  (legWindows_speed_gt_109 e).trans_le
    ((legWindows e).window.speed_le _ ((legWindows e).source_mem u) t ht)

theorem certified_return_field_speed_gt_109 (e : Fin 9) (u : HSet.square) :
    (109 : ℝ) / 100 <
      field (coverFlow ((legWindows e).time u)
        ((Geometry.rectangles (Geometry.source e)).chart u)) 2 :=
  certified_window_field_speed_gt_109 e u ((legWindows e).window.hitTime_mem
    ((legWindows e).input u))

end ABCFlow

