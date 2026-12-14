/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HistoricalTraceHeight
import ABCFlow.HistoricalCrossingSpeed
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 16000000
namespace ABCFlow.HistoricalLeg5Heights
open Set HistoricalTraceHeight
def lower : ℚ := TrigInterval.piBounds.hi+14076005680455416/1000000000000000000
def upper : ℚ := 3*TrigInterval.piBounds.lo-29245901127303852/10000000000000000000
def before : Fin 4 → List QuadraticStepCertificate := ![M0QuadraticWindow.before,M0QuadraticWindow.before,M0QuadraticWindow.before,M0QuadraticWindow.before]
def initial (q : Fin 4) : QuadraticDoubleton := RectangleSources.initial 4
def endpoint : Fin 4 → QuadraticDoubleton := ![M0QuadraticTrace.state74,M0QuadraticTrace.state74,M0QuadraticTrace.state74,M0QuadraticTrace.state74]
def prefixCount : Fin 4 → ℕ := ![69,69,69,69]
def prefixTime : Fin 4 → ℚ := ![(16925133013:ℚ)/2000000000,(16925133013:ℚ)/2000000000,(16925133013:ℚ)/2000000000,(16925133013:ℚ)/2000000000]
def endpointUpper : Fin 4 → ℚ := ![(782979364304617246366183666215424765:ℚ)/83076749736557242056487941267521536,(782979364304617246366183666215424765:ℚ)/83076749736557242056487941267521536,(782979364304617246366183666215424765:ℚ)/83076749736557242056487941267521536,(782979364304617246366183666215424765:ℚ)/83076749736557242056487941267521536]
theorem trace_ok (q : Fin 4) : QuadraticTrace.check (initial q) (before q)=true := by
  fin_cases q
  · exact M0QuadraticWindow.before_accepted
  · exact M0QuadraticWindow.before_accepted
  · exact M0QuadraticWindow.before_accepted
  · exact M0QuadraticWindow.before_accepted
theorem trace_time (q : Fin 4) : QuadraticTrace.elapsed (before q)=(HistoricalCrossingSpeed.event 5).left := by
  fin_cases q
  · exact M0QuadraticWindow.before_elapsed
  · exact M0QuadraticWindow.before_elapsed
  · exact M0QuadraticWindow.before_elapsed
  · exact M0QuadraticWindow.before_elapsed
theorem finite (q : Fin 4) :
    firstTime (before q)=1/8 ∧ lowerCheck (before q).tail lower=true ∧
    upperCheck ((before q).take (prefixCount q)) upper=true ∧
    QuadraticTrace.elapsed ((before q).take (prefixCount q))=prefixTime q ∧
    (before q).take (prefixCount q) ≠ [] ∧
    (coordinateBox (endpoint q) 2).hi ≤ endpointUpper q := by
  fin_cases q <;> decide +kernel
theorem initial_mem (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q)) :
    ∃ ξ, (initial q).MemAt ξ ((Geometry.rectangles 4).chart u) := by
  exact ⟨u,RectangleSources.initial_mem _ (SourceGrid.cell_subset_square
    (by intro j; fin_cases j <;> decide) _ hu)⟩
theorem middle_lower (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q))
    {t : ℝ} (ht : t ∈ Ioc (1/8) ((HistoricalCrossingSpeed.event 5).left:ℝ)) :
    (lower:ℝ) ≤ coverFlow t ((Geometry.rectangles 4).chart u) 2 := by
  obtain ⟨ξ,hx⟩ := initial_mem q hu
  apply tail_lower_list (initial q) (before q) (trace_ok q) (finite q).2.1 hx
  rw [(finite q).1,trace_time q]
  simpa using ht
theorem prefix_upper (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q))
    {t : ℝ} (ht : t ∈ Icc 0 (prefixTime q:ℝ)) :
    coverFlow t ((Geometry.rectangles 4).chart u) 2 ≤ (upper:ℝ) := by
  obtain ⟨ξ,hx⟩ := initial_mem q hu
  apply trace_upper (initial q) ((before q).take (prefixCount q))
    (QuadraticTrace.check_take _ _ (trace_ok q) _) (finite q).2.2.2.2.1
    (finite q).2.2.1 hx
  rw [(finite q).2.2.2.1]; exact ht
theorem endpoint_upper (q : Fin 4) {u : Plane}
    (hu : u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q)) :
    coverFlow ((HistoricalCrossingSpeed.event 5).left:ℝ)
      ((Geometry.rectangles 4).chart u) 2 ≤ (endpointUpper q:ℝ) := by
  have hm : coverFlow ((HistoricalCrossingSpeed.event 5).left:ℝ)
      ((Geometry.rectangles 4).chart u) 2 ∈ coordinateBox (endpoint q) 2 := by
    have hx := RectangleSources.initial_mem 4 (SourceGrid.cell_subset_square
      (by intro j; fin_cases j <;> decide) _ hu)
    have hm := endpoint_mem _ M0QuadraticWindow.before M0QuadraticWindow.before_accepted hx
    rw [M0QuadraticWindow.before_elapsed] at hm
    fin_cases q <;> exact hm
  exact hm.2.trans (Rat.cast_le.mpr (finite q).2.2.2.2.2)
end ABCFlow.HistoricalLeg5Heights
