/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Geometry
import ABCFlow.ClearanceData
import ABCFlow.TrigTaylor
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Section transversality on every exact rectangle

All real coordinates, including the multiples of π in range reduction, are
enclosed by proved rational inequalities. No stored trigonometric enclosure
or external verdict is used.
-/

namespace ABCFlow

namespace Clearance

open ClearanceData Geometry

noncomputable def reducedX (i : Fin 8) (u : Plane) : ℝ :=
  (rectangles i).chart u 0 - (xWinding i : ℝ) * (2 * Real.pi)

noncomputable def reducedY (i : Fin 8) (u : Plane) : ℝ :=
  if reflected i then Real.pi - ((rectangles i).chart u 1 - (yWinding i : ℝ) * (2 * Real.pi))
  else (rectangles i).chart u 1 - (yWinding i : ℝ) * (2 * Real.pi)

theorem reducedX_mem (i : Fin 8) {u : Plane} (hu : u ∈ HSet.square) :
    reducedX i u ∈ Set.Icc (xLower i) (xUpper i) := by
  have h0 : -1 ≤ u 0 ∧ u 0 ≤ 1 := ⟨hu.1 0, hu.2 0⟩
  have h1 : -1 ≤ u 1 ∧ u 1 ≤ 1 := ⟨hu.1 1, hu.2 1⟩
  have hp0 := Real.pi_gt_d20
  have hp1 := Real.pi_lt_d20
  fin_cases i <;>
    norm_num [reducedX, rectangles, HSet.chart, xWinding, xLower, xUpper] <;>
    constructor <;> linarith

theorem reducedY_mem (i : Fin 8) {u : Plane} (hu : u ∈ HSet.square) :
    reducedY i u ∈ Set.Icc (yLower i) (yUpper i) := by
  have h0 : -1 ≤ u 0 ∧ u 0 ≤ 1 := ⟨hu.1 0, hu.2 0⟩
  have h1 : -1 ≤ u 1 ∧ u 1 ≤ 1 := ⟨hu.1 1, hu.2 1⟩
  have hp0 := Real.pi_gt_d20
  have hp1 := Real.pi_lt_d20
  fin_cases i <;>
    norm_num [reducedY, rectangles, HSet.chart, reflected, yWinding, yLower, yUpper] <;>
    constructor <;> linarith

theorem reducedX_cos (i : Fin 8) (u : Plane) :
    Real.cos (reducedX i u) = Real.cos ((rectangles i).chart u 0) :=
  Real.cos_sub_int_mul_two_pi _ _

theorem reducedY_sin (i : Fin 8) (u : Plane) :
    Real.sin (reducedY i u) = Real.sin ((rectangles i).chart u 1) := by
  unfold reducedY
  split <;> simp [Real.sin_sub_int_mul_two_pi]

theorem data_range (i : Fin 8) :
    0 ≤ xLower i ∧ xUpper i ≤ 1 ∧ 0 ≤ yLower i ∧ yUpper i ≤ 1 := by
  fin_cases i <;> norm_num [xLower, xUpper, yLower, yUpper]

theorem polynomial_clearance (i : Fin 8) : speedLower i ≤
    TrigTaylor.sinPoly (yLower i) - yLower i ^ 9 / 362880 +
      (TrigTaylor.cosPoly (xUpper i) - xUpper i ^ 9 / 362880) := by
  fin_cases i <;> norm_num [speedLower, TrigTaylor.sinPoly, TrigTaylor.cosPoly, yLower, xUpper]

/-- The stated positive lower speed on the entire parallelogram, rather
than only its centre or a sampled set. -/
theorem field_speed_lower (i : Fin 8) {u : Plane} (hu : u ∈ HSet.square) :
    speedLower i ≤ field ((rectangles i).chart u) 2 := by
  have hx := reducedX_mem i hu
  have hy := reducedY_mem i hu
  have hd := data_range i
  have hs := TrigTaylor.sin_lower_of_le hd.2.2.1 hy.1
    (show reducedY i u ≤ Real.pi / 2 by linarith [hy.2, Real.pi_gt_three])
  have hc := TrigTaylor.cos_lower_of_le (hd.1.trans hx.1) hx.2
    (show xUpper i ≤ Real.pi by linarith [Real.pi_gt_three])
  have ht := (polynomial_clearance i).trans (add_le_add hs hc)
  simpa only [reducedY_sin, reducedX_cos, field_two] using ht

theorem field_speed_uniform (i : Fin 8) {u : Plane} (hu : u ∈ HSet.square) :
    (10966 : ℝ) / 10000 ≤ field ((rectangles i).chart u) 2 := by
  have h : (10966 : ℝ) / 10000 ≤ speedLower i := by
    fin_cases i <;> norm_num [speedLower]
  exact h.trans (field_speed_lower i hu)

theorem N0_field_speed {u : Plane} (hu : u ∈ HSet.square) :
    (11023890 : ℝ) / 10000000 ≤ field ((rectangles 0).chart u) 2 := by
  convert field_speed_lower 0 hu using 1
  norm_num [speedLower]

end Clearance

/-- Section speed on the torus, independent of the chosen lift. -/
noncomputable def sectionSpeed (x : Torus) : ℝ := field (representative x) 2

@[simp] theorem sectionSpeed_project (x : Space) : sectionSpeed (project x) = field x 2 := by
  obtain ⟨k, hk⟩ := (project_eq_iff (representative (project x)) x).mp
    (project_representative _)
  unfold sectionSpeed
  conv_rhs => rw [hk, field_deck]

theorem sectionSpeed_continuous : Continuous sectionSpeed := by
  apply project_openQuotient.continuous_comp_iff.mp
  simpa only [Function.comp_def, sectionSpeed_project] using
    (continuous_apply 2).comp field_continuous

/-- The positive-orientation Poincaré section for the actual ABC flow. -/
noncomputable def positiveSection : Set Torus :=
  {x | x 2 = (Real.pi : AddCircle (2 * Real.pi)) ∧ 0 < sectionSpeed x}

theorem rectangles_subset_positiveSection (i : Fin 8) :
    (Geometry.rectangles i).carrier ⊆ positiveSection := by
  intro x hx
  refine ⟨(Geometry.rectangles i).carrier_section hx, ?_⟩
  obtain ⟨u, hu, rfl⟩ := hx
  simp only [Function.comp_apply, sectionSpeed_project]
  exact lt_of_lt_of_le (by norm_num) (Clearance.field_speed_uniform i hu)

end ABCFlow
