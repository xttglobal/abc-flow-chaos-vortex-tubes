/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-101523 : ℚ) / 1152921504606846976, (101523 : ℚ) / 1152921504606846976⟩, ⟨(-125033 : ℚ) / 1152921504606846976, (62515 : ℚ) / 576460752303423488⟩, ⟨(-3231 : ℚ) / 72057594037927936, (51697 : ℚ) / 1152921504606846976⟩], ![⟨(-481245 : ℚ) / 576460752303423488, (481243 : ℚ) / 576460752303423488⟩, ⟨(-592565 : ℚ) / 576460752303423488, (592567 : ℚ) / 576460752303423488⟩, ⟨(-124557 : ℚ) / 288230376151711744, (124557 : ℚ) / 288230376151711744⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state9, box9⟩

end ABCFlow.Leg6Tangent.Q1
