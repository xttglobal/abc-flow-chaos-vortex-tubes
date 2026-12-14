/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RectangleSources
import ABCFlow.EventTrace
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Departure

/-! Actual rectangle and closed-cell traces, crossing windows and earlier corridors. -/

set_option autoImplicit false

namespace ABCFlow.RectangleTrace

open Set

theorem position (r : Fin 8) (cs : List QuadraticStepCertificate)
    (hc : QuadraticTrace.check (RectangleSources.initial r) cs = true)
    {v : Plane} (hv : v ∈ HSet.square) :
    (QuadraticTrace.finish (RectangleSources.initial r) cs).MemAt v
      (coverFlow (QuadraticTrace.elapsed cs : ℝ) ((Geometry.rectangles r).chart v)) :=
  QuadraticTrace.sound _ _ hc (RectangleSources.initial_mem r hv)

theorem tangent (r : Fin 8) (cs : List QuadraticTangentStepCertificate)
    (hc : QuadraticTangentTrace.check (RectangleSources.tangentInitial r) cs = true)
    {v : Plane} (hv : v ∈ HSet.square) (j : Fin 2) :
    (QuadraticTangentTrace.finish (RectangleSources.tangentInitial r) cs).Represents v
      (coverFlow (QuadraticTangentTrace.elapsed cs : ℝ) ((Geometry.rectangles r).chart v)) j
      (fderiv ℝ (fun w => coverFlow (QuadraticTangentTrace.elapsed cs : ℝ)
        ((Geometry.rectangles r).chart w)) v (HSet.coordinateDirection j)) := by
  rw [HSet.flow_chart_fderiv_coordinate]
  exact QuadraticTangentTrace.sound _ _ hc (RectangleSources.initial_represents r hv j)

theorem cell_tangent (r : Fin 8) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    (k : SourceGrid.Index n) (cs : List QuadraticTangentStepCertificate)
    (hc : QuadraticTangentTrace.check (RectangleSources.cellInitial r n k) cs = true)
    {v : Plane} (hv : v ∈ SourceGrid.cell n k) (j : Fin 2) :
    (QuadraticTangentTrace.finish (RectangleSources.cellInitial r n k) cs).Represents
      (SourceGrid.offsets n k v)
      (coverFlow (QuadraticTangentTrace.elapsed cs : ℝ) ((Geometry.rectangles r).chart v)) j
      (fderiv ℝ (fun w => coverFlow (QuadraticTangentTrace.elapsed cs : ℝ)
        ((Geometry.rectangles r).chart w)) v (HSet.coordinateDirection j)) := by
  rw [HSet.flow_chart_fderiv_coordinate]
  exact QuadraticTangentTrace.sound _ _ hc (RectangleSources.cellInitial_represents r hn hv j)

theorem eventEncloses (r : Fin 8) (before window : List QuadraticStepCertificate)
    (hp : QuadraticTrace.check (RectangleSources.initial r) before = true)
    (c : EventWindowCertificate) (ht : QuadraticTrace.elapsed before = c.left)
    (hw : c.traceCheck (QuadraticTrace.finish (RectangleSources.initial r) before) window = true) :
    c.Encloses ((Geometry.rectangles r).chart '' HSet.square) := by
  apply c.traceEncloses _ _ hw
  rintro _ ⟨v, hv, rfl⟩
  refine ⟨v, ?_⟩
  simpa only [ht] using position r before hp hv

theorem no_section_return (r : Fin 8) (departure corridor : List QuadraticStepCertificate)
    (hd : QuadraticTrace.check (RectangleSources.initial r) departure = true)
    (hc : QuadraticTrace.check (QuadraticTrace.finish (RectangleSources.initial r) departure)
      corridor = true)
    (hne : corridor ≠ [])
    (hquarter : (QuadraticTrace.elapsed departure : ℝ) ≤ 1 / 4)
    (winding : QuadraticStepCertificate → ℤ)
    (hslab : ∀ c ∈ corridor, EventTrace.SlabValid (winding c) c.tubeBox)
    {v : Plane} (hv : v ∈ HSet.square) {t : ℝ}
    (ht : t ∈ Ioc 0 ((QuadraticTrace.elapsed departure : ℝ) + QuadraticTrace.elapsed corridor)) :
    torusFlow t (project ((Geometry.rectangles r).chart v)) ∉ sectionPlane := by
  by_cases hsmall : t ≤ 1 / 4
  · exact rectangle_no_section_return r ⟨v, hv, rfl⟩ ⟨ht.1, hsmall⟩
  · apply EventTrace.no_section_of_trace _ corridor hc hne winding hslab
      (position r departure hd hv)
    exact ⟨hquarter.trans (le_of_not_ge hsmall), ht.2⟩

end ABCFlow.RectangleTrace
