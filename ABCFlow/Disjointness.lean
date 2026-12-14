/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Clearance

/-!
# Pairwise disjointness on the torus

Each rectangle is translated into the same fundamental domain. Projection
is injective on the containing cube, which excludes every lattice translate
at once. The remaining 28 separation checks are exact linear inequalities
in the four rectangle parameters and π.
-/

namespace ABCFlow

open Geometry ClearanceData

/-- The cover-to-torus projection is injective on a cube of side four,
since four is strictly smaller than the period `2π`. -/
theorem project_injOn_cube : Set.InjOn project (Set.Icc (0 : Space) 4) := by
  intro x hx y hy h
  ext i
  apply (AddCircle.coe_eq_coe_iff_of_mem_Ico (p := 2 * Real.pi) (a := 0)
    (show x i ∈ Set.Ico 0 (0 + 2 * Real.pi) from
      ⟨hx.1 i, by have := hx.2 i; change x i ≤ 4 at this; linarith [Real.pi_gt_three]⟩)
    (show y i ∈ Set.Ico 0 (0 + 2 * Real.pi) from
      ⟨hy.1 i, by have := hy.2 i; change y i ≤ 4 at this; linarith [Real.pi_gt_three]⟩)).mp
  exact congrFun h i

namespace Disjointness

def winding (i : Fin 8) : Fin 3 → ℤ := ![xWinding i, yWinding i, 0]

noncomputable def reducedChart (i : Fin 8) (u : Plane) : Space :=
  (rectangles i).chart u + deck (-winding i)

theorem project_reducedChart (i : Fin 8) (u : Plane) :
    project (reducedChart i u) = project ((rectangles i).chart u) :=
  project_deck _ _

@[simp] theorem reducedChart_x (i : Fin 8) (u : Plane) :
    reducedChart i u 0 = Clearance.reducedX i u := by
  simp [reducedChart, deck, winding, Clearance.reducedX, sub_eq_add_neg]

@[simp] theorem reducedChart_y (i : Fin 8) (u : Plane) :
    reducedChart i u 1 = (rectangles i).chart u 1 - (yWinding i : ℝ) * (2 * Real.pi) := by
  simp [reducedChart, deck, winding, sub_eq_add_neg]

@[simp] theorem reducedChart_z (i : Fin 8) (u : Plane) : reducedChart i u 2 = Real.pi := by
  simp [reducedChart, deck, winding]

theorem reducedChart_mem_cube (i : Fin 8) {u : Plane} (hu : u ∈ HSet.square) :
    reducedChart i u ∈ Set.Icc (0 : Space) 4 := by
  have hx := Clearance.reducedX_mem i hu
  have hy := Clearance.reducedY_mem i hu
  have hd := Clearance.data_range i
  have hx0 : 0 ≤ Clearance.reducedX i u := hd.1.trans hx.1
  have hx1 : Clearance.reducedX i u ≤ 1 := hx.2.trans hd.2.1
  have hy0 : 0 ≤ Clearance.reducedY i u := hd.2.2.1.trans hy.1
  have hy1 : Clearance.reducedY i u ≤ 1 := hy.2.trans hd.2.2.2
  have hyb : 0 ≤ reducedChart i u 1 ∧ reducedChart i u 1 ≤ 4 := by
    rw [reducedChart_y]
    by_cases h : reflected i = true <;>
      simp [Clearance.reducedY, h] at hy0 hy1 <;>
      constructor <;> linarith [Real.pi_gt_three, Real.pi_lt_four]
  constructor <;> intro j <;> fin_cases j
  · change 0 ≤ reducedChart i u 0
    rw [reducedChart_x]
    exact hx0
  · exact hyb.1
  · change 0 ≤ reducedChart i u 2
    rw [reducedChart_z]
    exact Real.pi_pos.le
  · change reducedChart i u 0 ≤ 4
    rw [reducedChart_x]
    linarith
  · exact hyb.2
  · change reducedChart i u 2 ≤ 4
    rw [reducedChart_z]
    exact Real.pi_lt_four.le

set_option maxHeartbeats 1600000 in
theorem reducedChart_ne {i j : Fin 8} (hij : i < j) {u v : Plane}
    (hu : u ∈ HSet.square) (hv : v ∈ HSet.square) : reducedChart i u ≠ reducedChart j v := by
  intro he
  have hx := congrFun he 0
  have hy := congrFun he 1
  have hu0 : -1 ≤ u 0 ∧ u 0 ≤ 1 := ⟨hu.1 0, hu.2 0⟩
  have hu1 : -1 ≤ u 1 ∧ u 1 ≤ 1 := ⟨hu.1 1, hu.2 1⟩
  have hv0 : -1 ≤ v 0 ∧ v 0 ≤ 1 := ⟨hv.1 0, hv.2 0⟩
  have hv1 : -1 ≤ v 1 ∧ v 1 ≤ 1 := ⟨hv.1 1, hv.2 1⟩
  have hp0 := Real.pi_gt_d20
  have hp1 := Real.pi_lt_d20
  fin_cases i <;> fin_cases j <;> norm_num at hij <;>
    norm_num [reducedChart_x, reducedChart_y, Clearance.reducedX, rectangles,
      HSet.chart, xWinding, yWinding] at hx hy <;> linarith

end Disjointness

theorem rectangles_disjoint_of_lt {i j : Fin 8} (hij : i < j) :
    Disjoint (rectangles i).carrier (rectangles j).carrier := by
  rw [Set.disjoint_left]
  intro x hx hy
  obtain ⟨u, hu, hux⟩ := hx
  obtain ⟨v, hv, hvx⟩ := hy
  have he : project (Disjointness.reducedChart i u) = project (Disjointness.reducedChart j v) := by
    rw [Disjointness.project_reducedChart, Disjointness.project_reducedChart]
    exact hux.trans hvx.symm
  exact Disjointness.reducedChart_ne hij hu hv
    (project_injOn_cube (Disjointness.reducedChart_mem_cube i hu)
      (Disjointness.reducedChart_mem_cube j hv) he)

theorem rectangles_pairwise_disjoint :
    Pairwise (fun i j : Fin 8 => Disjoint (rectangles i).carrier (rectangles j).carrier) := by
  intro i j hij
  rcases lt_or_gt_of_ne hij with h | h
  · exact rectangles_disjoint_of_lt h
  · exact (rectangles_disjoint_of_lt h).symm

end ABCFlow
