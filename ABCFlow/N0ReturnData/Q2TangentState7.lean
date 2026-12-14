/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-28837 : ℚ) / 576460752303423488, (28837 : ℚ) / 576460752303423488⟩, ⟨(-27059 : ℚ) / 576460752303423488, (13529 : ℚ) / 288230376151711744⟩, ⟨(-47519 : ℚ) / 1152921504606846976, (47519 : ℚ) / 1152921504606846976⟩], ![⟨(-13287067 : ℚ) / 1152921504606846976, (13287069 : ℚ) / 1152921504606846976⟩, ⟨(-12537723 : ℚ) / 1152921504606846976, (12537725 : ℚ) / 1152921504606846976⟩, ⟨(-11027169 : ℚ) / 1152921504606846976, (344599 : ℚ) / 36028797018963968⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state7, box7⟩

end ABCFlow.N0ReturnTangent.Q2
