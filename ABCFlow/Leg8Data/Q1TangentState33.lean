/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-10084511 : ℚ) / 1152921504606846976, (5042257 : ℚ) / 576460752303423488⟩, ⟨(-2695333 : ℚ) / 576460752303423488, (5390661 : ℚ) / 1152921504606846976⟩, ⟨(-1668813 : ℚ) / 1152921504606846976, (417203 : ℚ) / 288230376151711744⟩], ![⟨(-107608777 : ℚ) / 72057594037927936, (430435113 : ℚ) / 288230376151711744⟩, ⟨(-410278703 : ℚ) / 576460752303423488, (410278707 : ℚ) / 576460752303423488⟩, ⟨(-87460613 : ℚ) / 576460752303423488, (87460613 : ℚ) / 576460752303423488⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state33, box33⟩

end ABCFlow.Leg8Tangent.Q1
