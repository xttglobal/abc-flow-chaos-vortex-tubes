/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HistoricalTraceHeight
import ABCFlow.HistoricalCrossingSpeed
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 16000000
namespace ABCFlow.HistoricalLeg0Heights
open Set HistoricalTraceHeight
def lower : ℚ := TrigInterval.piBounds.hi+14076005680455416/1000000000000000000
def upper : ℚ := 3*TrigInterval.piBounds.lo-29245901127303852/10000000000000000000
def before : Fin 4 → List QuadraticStepCertificate := ![N0ReturnQuarter0.before,N0ReturnQuarter1.before,N0ReturnQuarter2.before,N0ReturnQuarter3.before]
def initial (q : Fin 4) : QuadraticDoubleton := (RectangleSources.cellInitial 0 ![1,4] (SourceGrid.quarterIndex 4 q)).position
def endpoint : Fin 4 → QuadraticDoubleton := ![N0ReturnQuarter0.state,N0ReturnQuarter1.state,N0ReturnQuarter2.state,N0ReturnQuarter3.state]
def prefixCount : Fin 4 → ℕ := ![126,126,126,126]
def prefixTime : Fin 4 → ℚ := ![(63:ℚ)/4,(63:ℚ)/4,(63:ℚ)/4,(63:ℚ)/4]
def endpointUpper : Fin 4 → ℚ := ![(3131915743833810845615074272605966261:ℚ)/332306998946228968225951765070086144,(12525940237582289826784236851856055603:ℚ)/1329227995784915872903807060280344576,(6262106193379131319522058517587434581:ℚ)/664613997892457936451903530140172288,(12522479420854948209643803376049734633:ℚ)/1329227995784915872903807060280344576]
theorem trace_ok (q : Fin 4) : QuadraticTrace.check (initial q) (before q)=true := by
  fin_cases q
  · exact N0ReturnQuarter0.before_ok
  · exact N0ReturnQuarter1.before_ok
  · exact N0ReturnQuarter2.before_ok
  · exact N0ReturnQuarter3.before_ok
theorem trace_time (q : Fin 4) : QuadraticTrace.elapsed (before q)=(HistoricalCrossingSpeed.event 0).left := by
  fin_cases q
  · exact N0ReturnQuarter0.before_elapsed
  · exact N0ReturnQuarter1.before_elapsed
  · exact N0ReturnQuarter2.before_elapsed
  · exact N0ReturnQuarter3.before_elapsed
theorem finite (q : Fin 4) :
    firstTime (before q)=1/8 ∧ lowerCheck (before q).tail lower=true ∧
    upperCheck ((before q).take (prefixCount q)) upper=true ∧
    QuadraticTrace.elapsed ((before q).take (prefixCount q))=prefixTime q ∧
    (before q).take (prefixCount q) ≠ [] ∧
    (coordinateBox (endpoint q) 2).hi ≤ endpointUpper q := by
  fin_cases q <;> decide +kernel
theorem initial_mem (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q)) :
    ∃ ξ, (initial q).MemAt ξ ((Geometry.rectangles 0).chart u) := by
  exact ⟨_,(RectangleSources.cellInitial_represents _
    (by intro j; fin_cases j <;> decide) hu 0).1⟩
theorem middle_lower (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q))
    {t : ℝ} (ht : t ∈ Ioc (1/8) ((HistoricalCrossingSpeed.event 0).left:ℝ)) :
    (lower:ℝ) ≤ coverFlow t ((Geometry.rectangles 0).chart u) 2 := by
  obtain ⟨ξ,hx⟩ := initial_mem q hu
  apply tail_lower_list (initial q) (before q) (trace_ok q) (finite q).2.1 hx
  rw [(finite q).1,trace_time q]
  simpa using ht
theorem prefix_upper (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q))
    {t : ℝ} (ht : t ∈ Icc 0 (prefixTime q:ℝ)) :
    coverFlow t ((Geometry.rectangles 0).chart u) 2 ≤ (upper:ℝ) := by
  obtain ⟨ξ,hx⟩ := initial_mem q hu
  apply trace_upper (initial q) ((before q).take (prefixCount q))
    (QuadraticTrace.check_take _ _ (trace_ok q) _) (finite q).2.2.2.2.1
    (finite q).2.2.1 hx
  rw [(finite q).2.2.2.1]; exact ht
theorem endpoint_upper (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q)) :
    coverFlow ((HistoricalCrossingSpeed.event 0).left:ℝ)
      ((Geometry.rectangles 0).chart u) 2 ≤ (endpointUpper q:ℝ) := by
  have hm : coverFlow ((HistoricalCrossingSpeed.event 0).left:ℝ)
      ((Geometry.rectangles 0).chart u) 2 ∈ coordinateBox (endpoint q) 2 := by
    fin_cases q
    · exact coordinateBox_mem (N0ReturnQuarter0.source_encloses hu) 2
    · exact coordinateBox_mem (N0ReturnQuarter1.source_encloses hu) 2
    · exact coordinateBox_mem (N0ReturnQuarter2.source_encloses hu) 2
    · exact coordinateBox_mem (N0ReturnQuarter3.source_encloses hu) 2
  exact hm.2.trans (Rat.cast_le.mpr (finite q).2.2.2.2.2)
end ABCFlow.HistoricalLeg0Heights
