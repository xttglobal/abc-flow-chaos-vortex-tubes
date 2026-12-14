/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State134
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box134 : Fin 2 → JetChecker.Box := ![![⟨(-201035025343 : ℚ) / 576460752303423488, (402070052853 : ℚ) / 1152921504606846976⟩, ⟨(-144686407773 : ℚ) / 1152921504606846976, (72343204011 : ℚ) / 576460752303423488⟩, ⟨(-91135104363 : ℚ) / 1152921504606846976, (91135104369 : ℚ) / 1152921504606846976⟩], ![⟨(-5534461336889 : ℚ) / 1152921504606846976, (2767230668271 : ℚ) / 576460752303423488⟩, ⟨(-1146262691855 : ℚ) / 1152921504606846976, (573131345925 : ℚ) / 576460752303423488⟩, ⟨(-571992863393 : ℚ) / 1152921504606846976, (571992863391 : ℚ) / 1152921504606846976⟩]]

def state134 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state134, box134⟩

end ABCFlow.Leg6Tangent.Q0
