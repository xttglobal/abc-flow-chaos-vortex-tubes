/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EventMapDerivative
import ABCFlow.IntervalMeanValue

/-!
Enclose exact event coordinates from a fixed-time center enclosure and a
validated crossing-time correction. The target row is applied before
boxing the field, avoiding a world-coordinate hull of the event segment.
-/

set_option autoImplicit false

namespace ABCFlow.SectionLegWindow

open Set

variable {e : Fin 9}

theorem rawMap_mem_of_nominal (B : SectionLegWindow e) (u : HSet.square) (i : Fin 2)
    {s : ℝ} (hs : s ∈ Icc B.window.left B.window.right)
    {C J V : RationalInterval}
    (hC : (Geometry.rectangles (Geometry.target e)).coordinates
      (coverFlow s ((Geometry.rectangles (Geometry.source e)).chart u) - deck B.offset) i ∈ C)
    (hJ : ∀ t ∈ Icc B.window.left B.window.right,
      targetRow e i (field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u))) ∈ J)
    (hV : B.time u - s ∈ V) : B.rawMap u i ∈ C.add (J.mul V) := by
  let N := Geometry.rectangles (Geometry.source e)
  let M := Geometry.rectangles (Geometry.target e)
  let f : ℝ → ℝ := fun t => M.coordinates (coverFlow t (N.chart u) - deck B.offset) i
  let f' : ℝ → ℝ := fun t => targetRow e i (field (coverFlow t (N.chart u)))
  have hf : ∀ t, HasDerivAt f (f' t) t := by
    intro t
    have hp := (coverFlow_hasDerivAt (N.chart u) t).sub_const (deck B.offset)
    have hm := (M.coordinates_hasFDerivAt _).comp_hasDerivAt t hp
    exact (hasFDerivAt_apply i _).comp_hasDerivAt t hm
  exact RationalInterval.scalar_meanValue_mem (convex_Icc _ _)
    (fun t _ => (hf t).hasDerivWithinAt) hs (B.window.hitTime_mem (B.input u)) hC hJ hV

/-- Rational height-error and speed bounds supply the time-correction
interval. The nominal time may lie on either side of the event. -/
theorem time_sub_mem (B : SectionLegWindow e) (u : HSet.square)
    {s : ℝ} (hs : s ∈ Icc B.window.left B.window.right)
    {error speed : ℚ} (herr : |coverFlow s ((Geometry.rectangles (Geometry.source e)).chart u) 2 -
      B.window.level| ≤ (error : ℝ))
    (hspeed : 0 < speed) (hspeed_le : (speed : ℝ) ≤ B.window.speed) :
    B.time u - s ∈ (RationalInterval.point 0).pad (error / speed) := by
  have hspeed' : (0 : ℝ) < speed := by exact_mod_cast hspeed
  have herror : (0 : ℝ) ≤ error := (abs_nonneg _).trans herr
  have hb := (B.window.hitTime_distance_le (B.input u) hs).trans
    ((div_le_div_of_nonneg_right herr B.window.speed_pos.le).trans
      (div_le_div_of_nonneg_left herror hspeed' hspeed_le))
  apply RationalInterval.pad_mem (RationalInterval.mem_point 0)
  simpa only [Rat.cast_zero, sub_zero, Rat.cast_div] using! hb

theorem rawMap_mem_of_height_error (B : SectionLegWindow e) (u : HSet.square) (i : Fin 2)
    {s : ℝ} (hs : s ∈ Icc B.window.left B.window.right)
    {C J : RationalInterval} {error speed : ℚ}
    (hC : (Geometry.rectangles (Geometry.target e)).coordinates
      (coverFlow s ((Geometry.rectangles (Geometry.source e)).chart u) - deck B.offset) i ∈ C)
    (hJ : ∀ t ∈ Icc B.window.left B.window.right,
      targetRow e i (field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u))) ∈ J)
    (herr : |coverFlow s ((Geometry.rectangles (Geometry.source e)).chart u) 2 -
      B.window.level| ≤ (error : ℝ))
    (hspeed : 0 < speed) (hspeed_le : (speed : ℝ) ≤ B.window.speed) :
    B.rawMap u i ∈ C.add (J.mul ((RationalInterval.point 0).pad (error / speed))) :=
  B.rawMap_mem_of_nominal u i hs hC hJ (B.time_sub_mem u hs herr hspeed hspeed_le)

end ABCFlow.SectionLegWindow
