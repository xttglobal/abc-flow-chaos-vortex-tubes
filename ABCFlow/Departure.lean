/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SectionCharts
import ABCFlow.FirstReturn

/-!
# A proved initial departure corridor

Every point of every exact rectangle leaves the lifted section upwards
and cannot meet any section translate for the first quarter unit of
physical time. The argument combines the whole-rectangle clearance with
the global speed and Lipschitz estimates; it covers every intermediate
time and every torus lattice translate.
-/

namespace ABCFlow

open Set Geometry

theorem rectangle_departure_speed (i : Fin 8) {u : Plane} (hu : u ∈ HSet.square)
    {t : ℝ} (ht : t ∈ Icc 0 ((1 : ℝ) / 4)) :
    (483 : ℝ) / 5000 ≤ field (coverFlow t ((rectangles i).chart u)) 2 := by
  have hd := coverFlow_time_dist_le ((rectangles i).chart u) t 0
  simp only [Flow.map_zero, id_eq, sub_zero, abs_of_nonneg ht.1] at hd
  have hs := field_speed_near_rectangle i hu hd
  linarith [ht.2]

theorem rectangle_departure_height (i : Fin 8) {u : Plane} (hu : u ∈ HSet.square)
    {t : ℝ} (ht : t ∈ Ioc 0 ((1 : ℝ) / 4)) :
    Real.pi < coverFlow t ((rectangles i).chart u) 2 ∧
      coverFlow t ((rectangles i).chart u) 2 < Real.pi + 2 * Real.pi := by
  have hl := coverFlow_vertical_increase ((rectangles i).chart u)
    (fun _ hr => rectangle_departure_speed i hu hr)
    (show (0 : ℝ) ∈ Icc 0 (1 / 4) by constructor <;> norm_num)
    ⟨ht.1.le, ht.2⟩ ht.1.le
  simp only [Flow.map_zero, id_eq, HSet.chart_z, sub_zero] at hl
  have hd := (dist_le_pi_dist (coverFlow t ((rectangles i).chart u))
    (coverFlow 0 ((rectangles i).chart u)) 2).trans
      (coverFlow_time_dist_le ((rectangles i).chart u) t 0)
  simp only [Real.dist_eq, Flow.map_zero, id_eq, HSet.chart_z,
    sub_zero, abs_of_nonneg ht.1.le] at hd
  constructor
  · nlinarith [ht.1]
  · linarith [(abs_le.mp hd).2, ht.2, Real.pi_gt_three]

theorem rectangle_no_section_return (i : Fin 8) {x : Torus} (hx : x ∈ (rectangles i).carrier)
    {t : ℝ} (ht : t ∈ Ioc 0 ((1 : ℝ) / 4)) :
    torusFlow t x 2 ≠ (Real.pi : AddCircle (2 * Real.pi)) := by
  obtain ⟨u, hu, rfl⟩ := hx
  simp only [Function.comp_apply, torusFlow_project]
  have hz := rectangle_departure_height i hu ht
  intro he
  have h := (AddCircle.coe_eq_coe_iff_of_mem_Ico (p := 2 * Real.pi) (a := Real.pi)
    ⟨hz.1.le, hz.2⟩
    (show Real.pi ∈ Ico Real.pi (Real.pi + 2 * Real.pi) by
      constructor; exact le_rfl; linarith [Real.pi_pos])).mp he
  exact hz.1.ne' h

/-- A positive physical first return starting in any rectangle must occur
strictly after the proved departure corridor. -/
theorem IsFirstReturn.time_gt_quarter {N : Set Torus}
    (hN : ∀ x ∈ N, x 2 = (Real.pi : AddCircle (2 * Real.pi)))
    {i : Fin 8} {x : Torus} (hx : x ∈ (rectangles i).carrier) {t : ℝ}
    (ht : IsFirstReturn N x t) : (1 : ℝ) / 4 < t := by
  apply lt_of_not_ge
  intro h
  exact rectangle_no_section_return i hx ⟨ht.1, h⟩ (hN _ ht.2.1)

end ABCFlow
