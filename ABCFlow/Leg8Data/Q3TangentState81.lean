/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-63870699833 : ℚ) / 576460752303423488, (63870699925 : ℚ) / 576460752303423488⟩, ⟨(-56015370111 : ℚ) / 1152921504606846976, (28007685059 : ℚ) / 576460752303423488⟩, ⟨(-76839345469 : ℚ) / 1152921504606846976, (38419672731 : ℚ) / 576460752303423488⟩], ![⟨(-487928861747 : ℚ) / 576460752303423488, (487928861893 : ℚ) / 576460752303423488⟩, ⟨(-25413971355 : ℚ) / 72057594037927936, (25413971355 : ℚ) / 72057594037927936⟩, ⟨(-556733566859 : ℚ) / 1152921504606846976, (556733566869 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state81, box81⟩

end ABCFlow.Leg8Tangent.Q3
