/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-2109876253 : ℚ) / 576460752303423488, (4219750423 : ℚ) / 1152921504606846976⟩, ⟨(-1043614383 : ℚ) / 576460752303423488, (1043614379 : ℚ) / 576460752303423488⟩, ⟨(-983390153 : ℚ) / 576460752303423488, (983390153 : ℚ) / 576460752303423488⟩], ![⟨(-147667093651 : ℚ) / 1152921504606846976, (147667094409 : ℚ) / 1152921504606846976⟩, ⟨(-20390671059 : ℚ) / 1152921504606846976, (20390671063 : ℚ) / 1152921504606846976⟩, ⟨(-18780028881 : ℚ) / 1152921504606846976, (18780028883 : ℚ) / 1152921504606846976⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state59, box59⟩

end ABCFlow.N0ReturnTangent.Q2
