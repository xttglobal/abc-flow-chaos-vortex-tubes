/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HistoricalTraceHeight
import ABCFlow.HistoricalCrossingSpeed
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 16000000
namespace ABCFlow.HistoricalLeg4Heights
open Set HistoricalTraceHeight
def lower : ℚ := TrigInterval.piBounds.hi+14076005680455416/1000000000000000000
def upper : ℚ := 3*TrigInterval.piBounds.lo-29245901127303852/10000000000000000000
def before : Fin 4 → List QuadraticStepCertificate := ![Leg4Quarter0.before,Leg4Quarter1.before,Leg4Quarter2.before,Leg4Quarter3.before]
def initial (q : Fin 4) : QuadraticDoubleton := (RectangleSources.cellInitial 3 ![1,4] (SourceGrid.quarterIndex 4 q)).position
def endpoint : Fin 4 → QuadraticDoubleton := ![Leg4Quarter0.state,Leg4Quarter1.state,Leg4Quarter2.state,Leg4Quarter3.state]
def prefixCount : Fin 4 → ℕ := ![128,128,128,128]
def prefixTime : Fin 4 → ℚ := ![(16:ℚ)/1,(16:ℚ)/1,(16:ℚ)/1,(16:ℚ)/1]
def endpointUpper : Fin 4 → ℚ := ![(12527663712488564561487715230114202931:ℚ)/1329227995784915872903807060280344576,(6262988349381884510795432488716336143:ℚ)/664613997892457936451903530140172288,(3131070731030237368143343748617045155:ℚ)/332306998946228968225951765070086144,(3130645596286901354138925984626615441:ℚ)/332306998946228968225951765070086144]
theorem trace_ok (q : Fin 4) : QuadraticTrace.check (initial q) (before q)=true := by
  fin_cases q
  · exact Leg4Quarter0.before_ok
  · exact Leg4Quarter1.before_ok
  · exact Leg4Quarter2.before_ok
  · exact Leg4Quarter3.before_ok
theorem trace_time (q : Fin 4) : QuadraticTrace.elapsed (before q)=(HistoricalCrossingSpeed.event 4).left := by
  fin_cases q
  · exact Leg4Quarter0.before_elapsed
  · exact Leg4Quarter1.before_elapsed
  · exact Leg4Quarter2.before_elapsed
  · exact Leg4Quarter3.before_elapsed
theorem finite (q : Fin 4) :
    firstTime (before q)=1/8 ∧ lowerCheck (before q).tail lower=true ∧
    upperCheck ((before q).take (prefixCount q)) upper=true ∧
    QuadraticTrace.elapsed ((before q).take (prefixCount q))=prefixTime q ∧
    (before q).take (prefixCount q) ≠ [] ∧
    (coordinateBox (endpoint q) 2).hi ≤ endpointUpper q := by
  fin_cases q <;> decide +kernel
theorem initial_mem (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q)) :
    ∃ ξ, (initial q).MemAt ξ ((Geometry.rectangles 3).chart u) := by
  exact ⟨_,(RectangleSources.cellInitial_represents _
    (by intro j; fin_cases j <;> decide) hu 0).1⟩
theorem middle_lower (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q))
    {t : ℝ} (ht : t ∈ Ioc (1/8) ((HistoricalCrossingSpeed.event 4).left:ℝ)) :
    (lower:ℝ) ≤ coverFlow t ((Geometry.rectangles 3).chart u) 2 := by
  obtain ⟨ξ,hx⟩ := initial_mem q hu
  apply tail_lower_list (initial q) (before q) (trace_ok q) (finite q).2.1 hx
  rw [(finite q).1,trace_time q]
  simpa using ht
theorem prefix_upper (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q))
    {t : ℝ} (ht : t ∈ Icc 0 (prefixTime q:ℝ)) :
    coverFlow t ((Geometry.rectangles 3).chart u) 2 ≤ (upper:ℝ) := by
  obtain ⟨ξ,hx⟩ := initial_mem q hu
  apply trace_upper (initial q) ((before q).take (prefixCount q))
    (QuadraticTrace.check_take _ _ (trace_ok q) _) (finite q).2.2.2.2.1
    (finite q).2.2.1 hx
  rw [(finite q).2.2.2.1]; exact ht
theorem endpoint_upper (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q)) :
    coverFlow ((HistoricalCrossingSpeed.event 4).left:ℝ)
      ((Geometry.rectangles 3).chart u) 2 ≤ (endpointUpper q:ℝ) := by
  have hm : coverFlow ((HistoricalCrossingSpeed.event 4).left:ℝ)
      ((Geometry.rectangles 3).chart u) 2 ∈ coordinateBox (endpoint q) 2 := by
    fin_cases q
    · exact coordinateBox_mem (Leg4Quarter0.source_encloses hu) 2
    · exact coordinateBox_mem (Leg4Quarter1.source_encloses hu) 2
    · exact coordinateBox_mem (Leg4Quarter2.source_encloses hu) 2
    · exact coordinateBox_mem (Leg4Quarter3.source_encloses hu) 2
  exact hm.2.trans (Rat.cast_le.mpr (finite q).2.2.2.2.2)
end ABCFlow.HistoricalLeg4Heights
