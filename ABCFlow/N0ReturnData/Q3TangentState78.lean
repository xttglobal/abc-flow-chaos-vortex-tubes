/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-2145437769 : ℚ) / 36028797018963968, (68654008795 : ℚ) / 1152921504606846976⟩, ⟨(-37629778689 : ℚ) / 1152921504606846976, (9407444675 : ℚ) / 288230376151711744⟩, ⟨(-27245278583 : ℚ) / 576460752303423488, (13622639291 : ℚ) / 288230376151711744⟩], ![⟨(-71671755747 : ℚ) / 144115188075855872, (573374045387 : ℚ) / 1152921504606846976⟩, ⟨(-293317983291 : ℚ) / 1152921504606846976, (293317983277 : ℚ) / 1152921504606846976⟩, ⟨(-105790472287 : ℚ) / 288230376151711744, (211580944575 : ℚ) / 576460752303423488⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state78, box78⟩

end ABCFlow.N0ReturnTangent.Q3
