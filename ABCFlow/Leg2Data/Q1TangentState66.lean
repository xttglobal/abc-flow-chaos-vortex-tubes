/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-11125597077 : ℚ) / 1152921504606846976, (11125596061 : ℚ) / 1152921504606846976⟩, ⟨(-5875230179 : ℚ) / 576460752303423488, (11750460355 : ℚ) / 1152921504606846976⟩, ⟨(-9928930165 : ℚ) / 1152921504606846976, (4964465083 : ℚ) / 576460752303423488⟩], ![⟨(-197293170905 : ℚ) / 1152921504606846976, (98646585091 : ℚ) / 576460752303423488⟩, ⟨(-12722511063 : ℚ) / 144115188075855872, (25445022125 : ℚ) / 288230376151711744⟩, ⟨(-5346223553 : ℚ) / 72057594037927936, (42769788425 : ℚ) / 576460752303423488⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state66, box66⟩

end ABCFlow.Leg2Tangent.Q1
