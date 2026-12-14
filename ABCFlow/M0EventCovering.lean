/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0EventNumerics
import ABCFlow.M0QuadraticReturnTrace
import ABCFlow.M0QuadraticWindow

/-! The frozen M0-to-M1 leg: actual first section return in its original
time bracket, with all signed covering bounds checked on a closed grid. -/

set_option autoImplicit false

namespace ABCFlow.M0EventCovering

open Set M0EventSource

def before : List QuadraticTangentStepCertificate := M0QuadraticReturnTrace.trace.take 74

theorem before_accepted :
    QuadraticTangentTrace.check M0QuadraticTangentTrace.state0 before = true :=
  QuadraticTangentTrace.check_take _ _ M0QuadraticReturnTrace.accepted 74

theorem before_elapsed : QuadraticTangentTrace.elapsed before = left := by decide +kernel

theorem source_encloses {v : Plane} (hv : v ∈ HSet.square) : state.MemAt v
    (coverFlow (left : ℝ) ((Geometry.rectangles 4).chart v)) := by
  have hh := (RectangleTrace.tangent 4 before before_accepted hv 0).1
  simpa only [before_elapsed] using! hh

theorem tangent_encloses {v : Plane} (hv : v ∈ HSet.square) {t : ℝ}
    (ht : t ∈ Icc (left : ℝ) (right : ℝ)) (j : Fin 2) :
    ∀ i, flowDerivative t ((Geometry.rectangles 4).chart v)
      ((Geometry.rectangles 4).chartDerivative (HSet.coordinateDirection j)) i ∈ tangentTube j i := by
  apply QuadraticTangentTrace.tube_sound M0QuadraticTangentTrace.state0 before []
    M0QuadraticTangentTrace.step74 M0QuadraticReturnTrace.accepted
    (M0QuadraticTangentTrace.initial_represents hv j)
  have hh : QuadraticTangentTrace.elapsed before +
      M0QuadraticTangentTrace.step74.position.base.position.time = right := by decide +kernel
  have hr : (QuadraticTangentTrace.elapsed before : ℝ) +
      M0QuadraticTangentTrace.step74.position.base.position.time = (right : ℝ) := by exact_mod_cast hh
  rw [hr, before_elapsed]
  exact ht

theorem field_tangent {v : Plane} (hv : v ∈ HSet.square) {t : ℝ}
    (ht : t ∈ Icc (left : ℝ) (right : ℝ)) :
    (∀ i, field (coverFlow t ((Geometry.rectangles 4).chart v)) i ∈ fieldBox i) ∧
    ∀ j i, flowDerivative t ((Geometry.rectangles 4).chart v)
      ((Geometry.rectangles 4).chartDerivative (HSet.coordinateDirection j)) i ∈ tangentTube j i := by
  refine ⟨?_, tangent_encloses hv ht⟩
  exact M0QuadraticWindow.event.field_mem M0QuadraticWindow.event_accepted
    (M0QuadraticWindow.encloses.tube _ ⟨v, hv, rfl⟩ t ht)

theorem cells_enclose (k : SourceGrid.Index grid) :
    (M0EventCells.certificates k).Encloses M0QuadraticWindow.legWindow grid k := by
  have hh := (M0EventCells.verified (k 0) (k 1)).encloses M0QuadraticWindow.legWindow
    rfl rfl rfl rfl (fun _ hv => source_encloses hv) (fun _ hv _ ht => field_tangent hv ht)
  have hk : M0EventCells.index (k 0) (k 1) = k := by ext j; fin_cases j <;> rfl
  simpa only [hk] using! hh

theorem covering_bounds : M0QuadraticWindow.legWindow.CoveringBounds := by
  apply EventImage.coveringBounds M0QuadraticWindow.legWindow grid_pos
    (fun k => (M0EventCells.certificates k).result)
  · exact fun k => (M0EventCells.certificates k).result_check (M0EventCells.accepted k)
  · exact fun k => (M0EventCells.certificates k).result_encloses grid_pos
      (M0EventCells.accepted k) M0QuadraticWindow.legWindow k (cells_enclose k)
  · exact M0EventCells.covering_accepted

theorem covers : PlanarCrossing.Covers M0QuadraticWindow.legWindow.map :=
  M0QuadraticWindow.legWindow.covers covering_bounds

end ABCFlow.M0EventCovering
