/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-2671759781 : ℚ) / 576460752303423488, (2671760049 : ℚ) / 576460752303423488⟩, ⟨(-2775400345 : ℚ) / 1152921504606846976, (2775400349 : ℚ) / 1152921504606846976⟩, ⟨(-2904955133 : ℚ) / 1152921504606846976, (2904955133 : ℚ) / 1152921504606846976⟩], ![⟨(-165377734373 : ℚ) / 1152921504606846976, (165377732609 : ℚ) / 1152921504606846976⟩, ⟨(-26123731957 : ℚ) / 1152921504606846976, (26123731947 : ℚ) / 1152921504606846976⟩, ⟨(-26842204237 : ℚ) / 1152921504606846976, (13421102119 : ℚ) / 576460752303423488⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state60, box60⟩

end ABCFlow.N0ReturnTangent.Q3
