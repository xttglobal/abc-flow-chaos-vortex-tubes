/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-275427 : ℚ) / 576460752303423488, (275427 : ℚ) / 576460752303423488⟩, ⟨(-430863 : ℚ) / 1152921504606846976, (430863 : ℚ) / 1152921504606846976⟩, ⟨(-57537 : ℚ) / 576460752303423488, (28769 : ℚ) / 288230376151711744⟩], ![⟨(-60345169 : ℚ) / 576460752303423488, (60345169 : ℚ) / 576460752303423488⟩, ⟨(-5903097 : ℚ) / 72057594037927936, (94449555 : ℚ) / 1152921504606846976⟩, ⟨(-24787269 : ℚ) / 1152921504606846976, (24787269 : ℚ) / 1152921504606846976⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state18, box18⟩

end ABCFlow.Leg8Tangent.Q1
