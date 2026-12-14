/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-178853 : ℚ) / 576460752303423488, (357705 : ℚ) / 1152921504606846976⟩, ⟨(-250583 : ℚ) / 1152921504606846976, (125289 : ℚ) / 576460752303423488⟩, ⟨(-107111 : ℚ) / 1152921504606846976, (53555 : ℚ) / 576460752303423488⟩], ![⟨(-20999017 : ℚ) / 288230376151711744, (83996067 : ℚ) / 1152921504606846976⟩, ⟨(-58963101 : ℚ) / 1152921504606846976, (58963103 : ℚ) / 1152921504606846976⟩, ⟨(-6303885 : ℚ) / 288230376151711744, (25215541 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state15, box15⟩

end ABCFlow.N0ReturnTangent.Q2
