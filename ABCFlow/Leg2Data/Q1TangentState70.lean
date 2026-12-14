/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-7106747315 : ℚ) / 576460752303423488, (444171687 : ℚ) / 36028797018963968⟩, ⟨(-11135362501 : ℚ) / 576460752303423488, (5567681249 : ℚ) / 288230376151711744⟩, ⟨(-4531787851 : ℚ) / 288230376151711744, (18127151409 : ℚ) / 1152921504606846976⟩], ![⟨(-92094482621 : ℚ) / 576460752303423488, (184188964781 : ℚ) / 1152921504606846976⟩, ⟨(-188987994021 : ℚ) / 1152921504606846976, (5905874813 : ℚ) / 36028797018963968⟩, ⟨(-152800014749 : ℚ) / 1152921504606846976, (152800014751 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state70, box70⟩

end ABCFlow.Leg2Tangent.Q1
