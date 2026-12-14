/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-2013188187 : ℚ) / 144115188075855872, (8052752143 : ℚ) / 576460752303423488⟩, ⟨(-395299095 : ℚ) / 18014398509481984, (25299142073 : ℚ) / 1152921504606846976⟩, ⟨(-20593432093 : ℚ) / 1152921504606846976, (10296716047 : ℚ) / 576460752303423488⟩], ![⟨(-190321441487 : ℚ) / 1152921504606846976, (190321441929 : ℚ) / 1152921504606846976⟩, ⟨(-49620485211 : ℚ) / 288230376151711744, (99240970423 : ℚ) / 576460752303423488⟩, ⟨(-160510662449 : ℚ) / 1152921504606846976, (40127665613 : ℚ) / 288230376151711744⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state70, box70⟩

end ABCFlow.N0ReturnTangent.Q2
