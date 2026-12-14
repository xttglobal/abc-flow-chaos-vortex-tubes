/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-386047580295 : ℚ) / 144115188075855872, (1544190321219 : ℚ) / 576460752303423488⟩, ⟨(-581175910647 : ℚ) / 576460752303423488, (1162351821307 : ℚ) / 1152921504606846976⟩, ⟨(-401612564411 : ℚ) / 1152921504606846976, (401612564419 : ℚ) / 1152921504606846976⟩], ![⟨(-18722888114991 : ℚ) / 1152921504606846976, (9361444057819 : ℚ) / 576460752303423488⟩, ⟨(-431783891167 : ℚ) / 72057594037927936, (3454271129345 : ℚ) / 576460752303423488⟩, ⟨(-2349450254197 : ℚ) / 1152921504606846976, (293681281777 : ℚ) / 144115188075855872⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state121, box121⟩

end ABCFlow.Leg8Tangent.Q1
