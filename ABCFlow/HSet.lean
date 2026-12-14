/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TorusFlow
import Mathlib.Topology.Order.Compact
import Mathlib.Tactic

/-! # Exact affine section rectangles -/

namespace ABCFlow

abbrev Plane := Fin 2 → ℝ

structure HSet where
  center : Plane
  exit : Plane
  entry : Plane

namespace HSet

noncomputable def determinant (N : HSet) : ℝ :=
  N.exit 0 * N.entry 1 - N.exit 1 * N.entry 0

/-- The actual section plane is `z = π`, not a rounded approximation. -/
noncomputable def chart (N : HSet) (u : Plane) : Space :=
  ![N.center 0 + u 0 * N.exit 0 + u 1 * N.entry 0,
    N.center 1 + u 0 * N.exit 1 + u 1 * N.entry 1,
    Real.pi]

def square : Set Plane := Set.Icc (-1) 1

noncomputable def carrier (N : HSet) : Set Torus := (project ∘ N.chart) '' square

theorem chart_continuous (N : HSet) : Continuous N.chart := by
  unfold chart
  fun_prop

@[simp] theorem chart_z (N : HSet) (u : Plane) : N.chart u 2 = Real.pi := rfl

theorem chart_injective (N : HSet) (hN : N.determinant ≠ 0) :
    Function.Injective N.chart := by
  intro u v h
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  change N.center 0 + u 0 * N.exit 0 + u 1 * N.entry 0 =
    N.center 0 + v 0 * N.exit 0 + v 1 * N.entry 0 at h0
  change N.center 1 + u 0 * N.exit 1 + u 1 * N.entry 1 =
    N.center 1 + v 0 * N.exit 1 + v 1 * N.entry 1 at h1
  have he : N.determinant * (u 0 - v 0) = 0 := by
    unfold determinant
    linear_combination N.entry 1 * h0 - N.entry 0 * h1
  have hn : N.determinant * (u 1 - v 1) = 0 := by
    unfold determinant
    linear_combination N.exit 0 * h1 - N.exit 1 * h0
  have he' := sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left hN)
  have hn' := sub_eq_zero.mp ((mul_eq_zero.mp hn).resolve_left hN)
  ext i
  fin_cases i
  · exact he'
  · exact hn'

theorem carrier_compact (N : HSet) : IsCompact N.carrier :=
  isCompact_Icc.image (project_continuous.comp N.chart_continuous)

theorem carrier_nonempty (N : HSet) : N.carrier.Nonempty := by
  refine ⟨project (N.chart 0), 0, ?_, rfl⟩
  constructor <;> intro i <;> norm_num

theorem carrier_section (N : HSet) {x : Torus} (hx : x ∈ N.carrier) :
    x 2 = (Real.pi : AddCircle (2 * Real.pi)) := by
  obtain ⟨u, _, rfl⟩ := hx
  rfl

end HSet
end ABCFlow
