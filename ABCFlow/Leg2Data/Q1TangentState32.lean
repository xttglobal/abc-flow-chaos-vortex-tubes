/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-213715 : ℚ) / 36028797018963968, (6838863 : ℚ) / 1152921504606846976⟩, ⟨(-2011949 : ℚ) / 576460752303423488, (4023883 : ℚ) / 1152921504606846976⟩, ⟨(-1154057 : ℚ) / 1152921504606846976, (1154057 : ℚ) / 1152921504606846976⟩], ![⟨(-1383455267 : ℚ) / 1152921504606846976, (345863813 : ℚ) / 288230376151711744⟩, ⟨(-742332103 : ℚ) / 1152921504606846976, (185583025 : ℚ) / 288230376151711744⟩, ⟨(-75251947 : ℚ) / 576460752303423488, (75251947 : ℚ) / 576460752303423488⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state32, box32⟩

end ABCFlow.Leg2Tangent.Q1
