/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-1337156013901 : ℚ) / 288230376151711744, (2674312027545 : ℚ) / 576460752303423488⟩, ⟨(-944743634679 : ℚ) / 1152921504606846976, (118092954333 : ℚ) / 144115188075855872⟩, ⟨(-71550491865 : ℚ) / 288230376151711744, (71550491863 : ℚ) / 288230376151711744⟩], ![⟨(-16151955714907 : ℚ) / 576460752303423488, (32303911432919 : ℚ) / 1152921504606846976⟩, ⟨(-5597125891997 : ℚ) / 1152921504606846976, (2798562946005 : ℚ) / 576460752303423488⟩, ⟨(-417270014137 : ℚ) / 288230376151711744, (208635007069 : ℚ) / 144115188075855872⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state125, box125⟩

end ABCFlow.Leg8Tangent.Q0
