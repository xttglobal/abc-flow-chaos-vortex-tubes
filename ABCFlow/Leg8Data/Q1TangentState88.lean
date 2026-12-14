/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-184018916859 : ℚ) / 576460752303423488, (368037833889 : ℚ) / 1152921504606846976⟩, ⟨(-44491917083 : ℚ) / 576460752303423488, (22245958541 : ℚ) / 288230376151711744⟩, ⟨(-55961164231 : ℚ) / 1152921504606846976, (55961164235 : ℚ) / 1152921504606846976⟩], ![⟨(-2773615613059 : ℚ) / 1152921504606846976, (2773615614195 : ℚ) / 1152921504606846976⟩, ⟨(-642379945553 : ℚ) / 1152921504606846976, (642379945535 : ℚ) / 1152921504606846976⟩, ⟨(-25217335197 : ℚ) / 72057594037927936, (201738681581 : ℚ) / 576460752303423488⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state88, box88⟩

end ABCFlow.Leg8Tangent.Q1
