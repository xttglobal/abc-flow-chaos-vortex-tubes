/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EventCenter

/-! Subtracting a multiple of the height error from a target coordinate
does not change its value on the section. This preserves cancellation
along the flow direction when enclosing a nominal point and its event. -/

set_option autoImplicit false

namespace ABCFlow.SectionLegWindow

open Set

noncomputable def tiltedRow (e : Fin 9) (i : Fin 2) (a : ℝ) : Space →L[ℝ] ℝ :=
  targetRow e i - a • ContinuousLinearMap.proj 2

theorem tiltedRow_apply (e : Fin 9) (i : Fin 2) (a : ℝ) (x : Space) :
    tiltedRow e i a x = targetRow e i x - a * x 2 := rfl

theorem eventPointDerivative_vertical (t : ℝ) (x u : Space)
    (hF : field (coverFlow t x) 2 ≠ 0) : eventPointDerivative t x u 2 = 0 := by
  rw [eventPointDerivative_apply_flowDerivative]
  simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, div_mul_cancel₀ _ hF, sub_self]

theorem tiltedRow_eventPointDerivative (e : Fin 9) (i : Fin 2) (a t : ℝ) (x u : Space)
    (hF : field (coverFlow t x) 2 ≠ 0) :
    tiltedRow e i a (eventPointDerivative t x u) = targetRow e i (eventPointDerivative t x u) := by
  rw [tiltedRow_apply, eventPointDerivative_vertical t x u hF, mul_zero, sub_zero]

theorem rawMap_mem_of_tilted_nominal {e : Fin 9} (B : SectionLegWindow e)
    (u : HSet.square) (i : Fin 2) (a : ℝ)
    {s : ℝ} (hs : s ∈ Icc B.window.left B.window.right)
    {C J V : RationalInterval}
    (hC : (Geometry.rectangles (Geometry.target e)).coordinates
      (coverFlow s ((Geometry.rectangles (Geometry.source e)).chart u) - deck B.offset) i -
        a * (coverFlow s ((Geometry.rectangles (Geometry.source e)).chart u) 2 - B.window.level) ∈ C)
    (hJ : ∀ t ∈ Icc B.window.left B.window.right,
      tiltedRow e i a (field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u))) ∈ J)
    (hV : B.time u - s ∈ V) : B.rawMap u i ∈ C.add (J.mul V) := by
  let N := Geometry.rectangles (Geometry.source e)
  let M := Geometry.rectangles (Geometry.target e)
  let f : ℝ → ℝ := fun t => M.coordinates (coverFlow t (N.chart u) - deck B.offset) i -
    a * (coverFlow t (N.chart u) 2 - B.window.level)
  let f' : ℝ → ℝ := fun t => tiltedRow e i a (field (coverFlow t (N.chart u)))
  have hf : ∀ t, HasDerivAt f (f' t) t := by
    intro t
    have hp := coverFlow_hasDerivAt (N.chart u) t
    have hm := (M.coordinates_hasFDerivAt _).comp_hasDerivAt t (hp.sub_const (deck B.offset))
    have hx := (hasFDerivAt_apply i _).comp_hasDerivAt t hm
    have hz := (hasFDerivAt_apply 2 _).comp_hasDerivAt t hp
    exact hx.sub ((hz.sub_const B.window.level).const_mul a)
  have hh := RationalInterval.scalar_meanValue_mem (convex_Icc _ _)
    (fun t _ => (hf t).hasDerivWithinAt) hs (B.window.hitTime_mem (B.input u)) hC hJ hV
  have hz : coverFlow (B.time u) (N.chart u) 2 = B.window.level :=
    B.window.hitPoint_level (B.input u)
  change M.coordinates (coverFlow (B.time u) (N.chart u) - deck B.offset) i -
    a * (coverFlow (B.time u) (N.chart u) 2 - B.window.level) ∈ C.add (J.mul V) at hh
  rw [hz, sub_self, mul_zero, sub_zero] at hh
  exact hh

theorem rawMap_mem_of_tilted_height_error {e : Fin 9} (B : SectionLegWindow e)
    (u : HSet.square) (i : Fin 2) (a : ℝ)
    {s : ℝ} (hs : s ∈ Icc B.window.left B.window.right)
    {C J : RationalInterval} {error speed : ℚ}
    (hC : (Geometry.rectangles (Geometry.target e)).coordinates
      (coverFlow s ((Geometry.rectangles (Geometry.source e)).chart u) - deck B.offset) i -
        a * (coverFlow s ((Geometry.rectangles (Geometry.source e)).chart u) 2 - B.window.level) ∈ C)
    (hJ : ∀ t ∈ Icc B.window.left B.window.right,
      tiltedRow e i a (field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u))) ∈ J)
    (herr : |coverFlow s ((Geometry.rectangles (Geometry.source e)).chart u) 2 -
      B.window.level| ≤ (error : ℝ))
    (hspeed : 0 < speed) (hspeed_le : (speed : ℝ) ≤ B.window.speed) :
    B.rawMap u i ∈ C.add (J.mul ((RationalInterval.point 0).pad (error / speed))) :=
  B.rawMap_mem_of_tilted_nominal u i a hs hC hJ (B.time_sub_mem u hs herr hspeed hspeed_le)

end ABCFlow.SectionLegWindow
