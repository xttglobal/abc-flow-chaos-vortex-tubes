/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-5219 : ℚ) / 288230376151711744, (5219 : ℚ) / 288230376151711744⟩, ⟨(-18889 : ℚ) / 1152921504606846976, (9445 : ℚ) / 576460752303423488⟩, ⟨(-17063 : ℚ) / 1152921504606846976, (8531 : ℚ) / 576460752303423488⟩], ![⟨(-2499125 : ℚ) / 576460752303423488, (4998249 : ℚ) / 1152921504606846976⟩, ⟨(-2268855 : ℚ) / 576460752303423488, (1134427 : ℚ) / 288230376151711744⟩, ⟨(-4100195 : ℚ) / 1152921504606846976, (1025049 : ℚ) / 288230376151711744⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state3, box3⟩

end ABCFlow.Leg2Tangent.Q1
