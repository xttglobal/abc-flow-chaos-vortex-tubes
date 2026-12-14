/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Disjointness
import Mathlib.Analysis.Normed.Group.AddCircle

/-! Exact Euclidean separation of every pair of frozen rectangles,
including all lattice translates. Rational axes are only proof witnesses;
the inequalities below are checked against Geometry.rectangles itself. -/

set_option autoImplicit false
namespace ABCFlow
open Set

namespace EuclideanSeparation

noncomputable def epsilon : ℝ := 33003 / 10000000000

theorem epsilon_pos : 0 < epsilon := by norm_num [epsilon]

theorem linear_separation_sq (x y a b r : ℝ) (hr : 0 < r)
    (hn : a^2 + b^2 ≤ r^2) (hs : epsilon * r ≤ a*x + b*y) :
    epsilon^2 ≤ x^2 + y^2 := by
  have h1 : (epsilon*r)^2 ≤ (a*x+b*y)^2 :=
    pow_le_pow_left₀ (mul_nonneg epsilon_pos.le hr.le) hs 2
  have h2 : (a*x+b*y)^2 ≤ (a^2+b^2)*(x^2+y^2) := by
    nlinarith [sq_nonneg (a*y-b*x)]
  have h3 := h2.trans (mul_le_mul_of_nonneg_right hn
    (add_nonneg (sq_nonneg x) (sq_nonneg y)))
  have h4 : r^2 * epsilon^2 ≤ r^2*(x^2+y^2) := by nlinarith [h1, h3]
  exact (mul_le_mul_iff_right₀ (sq_pos_of_pos hr)).mp h4

set_option maxHeartbeats 2400000 in
theorem reduced_horizontal_separation {i j : Fin 8} (hij : i < j) {u v : Plane}
    (hu : u ∈ HSet.square) (hv : v ∈ HSet.square) :
    epsilon^2 ≤
      (Disjointness.reducedChart i u 0 - Disjointness.reducedChart j v 0)^2 +
      (Disjointness.reducedChart i u 1 - Disjointness.reducedChart j v 1)^2 := by
  have hu0 : -1 ≤ u 0 ∧ u 0 ≤ 1 := ⟨hu.1 0, hu.2 0⟩
  have hu1 : -1 ≤ u 1 ∧ u 1 ≤ 1 := ⟨hu.1 1, hu.2 1⟩
  have hv0 : -1 ≤ v 0 ∧ v 0 ≤ 1 := ⟨hv.1 0, hv.2 0⟩
  have hv1 : -1 ≤ v 1 ∧ v 1 ≤ 1 := ⟨hv.1 1, hv.2 1⟩
  have hp0 := Real.pi_gt_d20
  have hp1 := Real.pi_lt_d20
  fin_cases i <;> fin_cases j <;> norm_num at hij
  · -- rectangles N0 and M-3
    apply linear_separation_sq _ _ ((24069639 : ℝ) / 50000000) ((1 : ℝ) / 1) ((554918689683 : ℝ) / 500000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles N0 and M-2
    apply linear_separation_sq _ _ ((24070119 : ℝ) / 50000000) ((1 : ℝ) / 1) ((554920771703 : ℝ) / 500000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles N0 and M-1
    apply linear_separation_sq _ _ ((0 : ℝ) / 1) ((1 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles N0 and M0
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles N0 and M1
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles N0 and M2
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles N0 and M3
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-3 and M-2
    apply linear_separation_sq _ _ ((24069639 : ℝ) / 50000000) ((1 : ℝ) / 1) ((554918689683 : ℝ) / 500000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-3 and M-1
    apply linear_separation_sq _ _ ((0 : ℝ) / 1) ((1 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-3 and M0
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-3 and M1
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-3 and M2
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-3 and M3
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-2 and M-1
    apply linear_separation_sq _ _ ((0 : ℝ) / 1) ((1 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-2 and M0
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-2 and M1
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-2 and M2
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-2 and M3
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-1 and M0
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-1 and M1
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-1 and M2
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M-1 and M3
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M0 and M1
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M0 and M2
    apply linear_separation_sq _ _ ((1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M0 and M3
    apply linear_separation_sq _ _ ((0 : ℝ) / 1) ((-1 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M1 and M2
    apply linear_separation_sq _ _ ((-1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M1 and M3
    apply linear_separation_sq _ _ ((-1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith
  · -- rectangles M2 and M3
    apply linear_separation_sq _ _ ((-1 : ℝ) / 1) ((0 : ℝ) / 1) ((1000000000001 : ℝ) / 1000000000000)
    · norm_num
    · norm_num
    · norm_num [epsilon, Disjointness.reducedChart_x, Disjointness.reducedChart_y,
        Clearance.reducedX, Geometry.rectangles, HSet.chart,
        ClearanceData.xWinding, ClearanceData.yWinding]
      linarith

end EuclideanSeparation
end ABCFlow

