/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-2032131 : ℚ) / 576460752303423488, (4064261 : ℚ) / 1152921504606846976⟩, ⟨(-1446647 : ℚ) / 576460752303423488, (1446653 : ℚ) / 576460752303423488⟩, ⟨(-672341 : ℚ) / 1152921504606846976, (336171 : ℚ) / 576460752303423488⟩], ![⟨(-393801209 : ℚ) / 576460752303423488, (787602421 : ℚ) / 1152921504606846976⟩, ⟨(-67517961 : ℚ) / 144115188075855872, (270071849 : ℚ) / 576460752303423488⟩, ⟨(-49254917 : ℚ) / 576460752303423488, (98509835 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state29, box29⟩

end ABCFlow.Leg8Tangent.Q3
