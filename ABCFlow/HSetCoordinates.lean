/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FirstReturnWindow

/-!
The exact affine inverse coordinates of a section rectangle, including
projection from any specified periodic copy of the section plane.
-/

set_option autoImplicit false

namespace ABCFlow.HSet

noncomputable def coordinates (N : HSet) (x : Space) : Plane := ![
  ((x 0 - N.center 0) * N.entry 1 - (x 1 - N.center 1) * N.entry 0) / N.determinant,
  (N.exit 0 * (x 1 - N.center 1) - N.exit 1 * (x 0 - N.center 0)) / N.determinant]

theorem coordinates_continuous (N : HSet) : Continuous N.coordinates := by
  unfold coordinates
  fun_prop

theorem coordinates_chart (N : HSet) (hN : N.determinant ≠ 0) (u : Plane) :
    N.coordinates (N.chart u) = u := by
  ext i
  fin_cases i <;> dsimp [coordinates, chart]
  all_goals
    field_simp [hN]
    simp only [determinant]
    ring

theorem chart_coordinates_of_level (N : HSet) (hN : N.determinant ≠ 0)
    (x : Space) (hx : x 2 = Real.pi) : N.chart (N.coordinates x) = x := by
  ext i
  fin_cases i
  · dsimp [coordinates, chart]
    field_simp [hN]
    simp only [determinant]
    ring
  · dsimp [coordinates, chart]
    field_simp [hN]
    simp only [determinant]
    ring
  · exact hx.symm

/-- Deck offsets are applied before taking the exact target coordinates.
The resulting rectangle chart projects to the original physical event. -/
theorem project_chart_coordinates (N : HSet) (hN : N.determinant ≠ 0)
    (k : Fin 3 → ℤ) (x : Space) (hx : x 2 = sectionLevel (k 2)) :
    project (N.chart (N.coordinates (x - deck k))) = project x := by
  have hy : (x - deck k) 2 = Real.pi := by
    change x 2 - (k 2 : ℝ) * (2 * Real.pi) = Real.pi
    rw [hx, sectionLevel]
    ring
  rw [N.chart_coordinates_of_level hN _ hy]
  have h := project_deck (x - deck k) k
  simpa only [sub_add_cancel] using h.symm

end ABCFlow.HSet
