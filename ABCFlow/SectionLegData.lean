/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.LoopCovering
import ABCFlow.LoopReturn
import ABCFlow.ReturnParameters

/-!
The remaining inputs of the ABC return construction: nine actual section
legs on the frozen rectangles, their continuous physical first-return
times and chart maps, the original covering inequalities and roof bounds.
No instance of these data is asserted by this module.
-/

set_option autoImplicit false

namespace ABCFlow

open Set

noncomputable def rectanglePoint (i : Fin 8) (u : Plane) : Torus :=
  project ((Geometry.rectangles i).chart u)

theorem rectanglePoint_continuous (i : Fin 8) : Continuous (rectanglePoint i) :=
  project_continuous.comp (Geometry.rectangles i).chart_continuous

theorem rectanglePoint_mem (i : Fin 8) {u : Plane} (hu : u ∈ HSet.square) :
    rectanglePoint i u ∈ (Geometry.rectangles i).carrier := ⟨u, hu, rfl⟩

theorem rectanglePoint_injOn (i : Fin 8) : InjOn (rectanglePoint i) HSet.square :=
  rectangle_chart_injOn i

structure SectionLegData where
  map : Fin 9 → Plane → Plane
  covers : ∀ e, PlanarCrossing.Covers (map e)
  time : Fin 9 → HSet.square → ℝ
  continuous_time : ∀ e, Continuous (time e)
  firstReturn : ∀ e (u : HSet.square), IsFirstReturn sectionPlane
    (rectanglePoint (Geometry.source e) u) (time e u)
  map_eq_flow : ∀ e (u : HSet.square), torusFlow (time e u) (rectanglePoint (Geometry.source e) u) =
    rectanglePoint (Geometry.target e) (map e u)
  time_bounds : ∀ e (u : HSet.square), time e u ∈ Icc (Geometry.lowerTime e) (Geometry.upperTime e)

namespace SectionLegData

def vertex (i : ℕ) : Fin 8 := ⟨i % 8, Nat.mod_lt _ (by norm_num)⟩

theorem vertex_eq (i : ℕ) (hi : i < 8) : vertex i = ⟨i, hi⟩ := by
  simp [vertex, Nat.mod_eq_of_lt hi]

theorem source_long (i : ℕ) (hi : i < 8) :
    Geometry.source ⟨i + 1, by omega⟩ = vertex i := by
  interval_cases i <;> rfl

theorem target_long (i : ℕ) (hi : i < 8) :
    Geometry.target ⟨i + 1, by omega⟩ = vertex (i + 1) := by
  interval_cases i <;> rfl

theorem map_continuous (L : SectionLegData) (e : Fin 9) :
    Continuous (fun u : HSet.square => L.map e u) :=
  continuousOn_iff_continuous_restrict.mp (L.covers e).1

end SectionLegData
end ABCFlow
