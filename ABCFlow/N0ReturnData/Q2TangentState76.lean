/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-24122532811 : ℚ) / 576460752303423488, (12061266223 : ℚ) / 288230376151711744⟩, ⟨(-18584038725 : ℚ) / 576460752303423488, (290375605 : ℚ) / 9007199254740992⟩, ⟨(-42060387191 : ℚ) / 1152921504606846976, (42060387191 : ℚ) / 1152921504606846976⟩], ![⟨(-12948275903 : ℚ) / 36028797018963968, (207172414583 : ℚ) / 576460752303423488⟩, ⟨(-289865537131 : ℚ) / 1152921504606846976, (144932768567 : ℚ) / 576460752303423488⟩, ⟨(-163172712805 : ℚ) / 576460752303423488, (326345425615 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state76, box76⟩

end ABCFlow.N0ReturnTangent.Q2
