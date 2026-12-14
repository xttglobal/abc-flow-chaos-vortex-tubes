/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-29305183131 : ℚ) / 1152921504606846976, (1831573957 : ℚ) / 72057594037927936⟩, ⟨(-39833431895 : ℚ) / 1152921504606846976, (1244794747 : ℚ) / 36028797018963968⟩, ⟨(-7609196515 : ℚ) / 288230376151711744, (15218393029 : ℚ) / 576460752303423488⟩], ![⟨(-130688405119 : ℚ) / 576460752303423488, (130688405259 : ℚ) / 576460752303423488⟩, ⟨(-290962527221 : ℚ) / 1152921504606846976, (145481263615 : ℚ) / 576460752303423488⟩, ⟨(-27619567537 : ℚ) / 144115188075855872, (110478270151 : ℚ) / 576460752303423488⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state73, box73⟩

end ABCFlow.Leg8Tangent.Q3
