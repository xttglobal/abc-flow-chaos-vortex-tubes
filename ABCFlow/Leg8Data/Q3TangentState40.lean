/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-3226073 : ℚ) / 72057594037927936, (6452149 : ℚ) / 144115188075855872⟩, ⟨(-14290793 : ℚ) / 1152921504606846976, (14290807 : ℚ) / 1152921504606846976⟩, ⟨(-3890527 : ℚ) / 576460752303423488, (3890527 : ℚ) / 576460752303423488⟩], ![⟨(-3282537145 : ℚ) / 576460752303423488, (3282537165 : ℚ) / 576460752303423488⟩, ⟨(-1194147409 : ℚ) / 1152921504606846976, (1194147417 : ℚ) / 1152921504606846976⟩, ⟨(-24118971 : ℚ) / 72057594037927936, (24118971 : ℚ) / 72057594037927936⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state40, box40⟩

end ABCFlow.Leg8Tangent.Q3
