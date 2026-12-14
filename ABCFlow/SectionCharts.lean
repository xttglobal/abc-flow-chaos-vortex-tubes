/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Disjointness
import ABCFlow.LocalSection
import Mathlib.Logic.Equiv.Set

/-!
# Embedded rectangle charts and genuine local section projections

The exact eight charts give homeomorphisms onto their torus carriers.
Each lifted rectangle also has a proved local projection from its entire
closed sup-norm neighbourhood of radius `1/100`, with crossing time in
`[-1/100,1/100]` and vertical speed at least one throughout the tube.
-/

namespace ABCFlow

open Set Geometry

theorem rectangle_chart_injOn (i : Fin 8) :
    InjOn (project ∘ (rectangles i).chart) HSet.square := by
  intro u hu v hv he
  have he' : project (Disjointness.reducedChart i u) =
      project (Disjointness.reducedChart i v) := by
    simpa only [Disjointness.project_reducedChart, Function.comp_apply] using he
  have h := project_injOn_cube (Disjointness.reducedChart_mem_cube i hu)
    (Disjointness.reducedChart_mem_cube i hv) he'
  exact (rectangles i).chart_injective (rectangles_nondegenerate i) (add_right_cancel h)

/-- The actual torus rectangle has square coordinates with a continuous
inverse, not merely a parameterisation whose injectivity is assumed. -/
noncomputable def rectangleHomeomorph (i : Fin 8) : HSet.square ≃ₜ (rectangles i).carrier := by
  letI : CompactSpace HSet.square := isCompact_iff_compactSpace.mp isCompact_Icc
  apply Continuous.homeoOfEquivCompactToT2
    (f := Equiv.Set.imageOfInjOn (project ∘ (rectangles i).chart) HSet.square
      (rectangle_chart_injOn i))
  exact ((project_continuous.comp (rectangles i).chart_continuous).comp
    continuous_subtype_val).subtype_mk _

@[simp] theorem rectangleHomeomorph_apply (i : Fin 8) (u : HSet.square) :
    (rectangleHomeomorph i u : Torus) = project ((rectangles i).chart u) := rfl

theorem field_speed_near_rectangle (i : Fin 8) {u : Plane} (hu : u ∈ HSet.square)
    {y : Space} {r : ℝ} (hy : dist y ((rectangles i).chart u) ≤ r) :
    (10966 : ℝ) / 10000 - 2 * r ≤ field y 2 := by
  have hd := (dist_le_pi_dist (field y) (field ((rectangles i).chart u)) 2).trans
    (field_lipschitz.dist_le_mul y ((rectangles i).chart u))
  have hd' : |field y 2 - field ((rectangles i).chart u) 2| ≤ 2 * r := by
    calc
      _ ≤ 2 * dist y ((rectangles i).chart u) := by simpa only [Real.dist_eq] using! hd
      _ ≤ 2 * r := mul_le_mul_of_nonneg_left hy (by norm_num)
  have hl := (abs_le.mp hd').1
  linarith [Clearance.field_speed_uniform i hu]

noncomputable def rectangleNeighbourhood (i : Fin 8) : Set Space :=
  {x | ∃ u ∈ HSet.square, dist x ((rectangles i).chart u) ≤ (1 : ℝ) / 100}

/-- An unconditional witness for each of the eight exact rectangles. -/
noncomputable def rectangleLocalSection (i : Fin 8) : LocalSection where
  domain := rectangleNeighbourhood i
  level := Real.pi
  radius := 1 / 100
  speed := 1
  radius_nonneg := by norm_num
  speed_pos := by norm_num
  height_le := by
    rintro x ⟨u, hu, hx⟩
    have h := (dist_le_pi_dist x ((rectangles i).chart u) 2).trans hx
    simpa only [Real.dist_eq, HSet.chart_z, one_mul] using h
  speed_le := by
    rintro x ⟨u, hu, hx⟩ y hy
    have hd : dist y ((rectangles i).chart u) ≤ (3 : ℝ) / 100 :=
      (dist_triangle y x ((rectangles i).chart u)).trans (by linarith)
    have hs := field_speed_near_rectangle i hu hd
    linarith

theorem rectangleLocalSection_hit_positive (i : Fin 8) (x : rectangleNeighbourhood i) :
    project ((rectangleLocalSection i).hitPoint x) ∈ positiveSection := by
  refine ⟨?_, ?_⟩
  · change (((rectangleLocalSection i).hitPoint x 2 : ℝ) : AddCircle (2 * Real.pi)) = _
    rw [(rectangleLocalSection i).hitPoint_level]
    rfl
  · rw [sectionSpeed_project]
    have h := (rectangleLocalSection i).hitPoint_speed x
    exact lt_of_lt_of_le (by norm_num : (0 : ℝ) < 1) h

end ABCFlow
