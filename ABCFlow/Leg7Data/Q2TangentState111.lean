/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-243081829969 : ℚ) / 576460752303423488, (243081830903 : ℚ) / 576460752303423488⟩, ⟨(-485846971569 : ℚ) / 1152921504606846976, (30365435723 : ℚ) / 72057594037927936⟩, ⟨(-223271447051 : ℚ) / 576460752303423488, (446542894099 : ℚ) / 1152921504606846976⟩], ![⟨(-3550354563679 : ℚ) / 1152921504606846976, (1775177282831 : ℚ) / 576460752303423488⟩, ⟨(-3157536820533 : ℚ) / 1152921504606846976, (3157536820503 : ℚ) / 1152921504606846976⟩, ⟨(-2769133986215 : ℚ) / 1152921504606846976, (173070874141 : ℚ) / 72057594037927936⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state111, box111⟩

end ABCFlow.Leg7Tangent.Q2
