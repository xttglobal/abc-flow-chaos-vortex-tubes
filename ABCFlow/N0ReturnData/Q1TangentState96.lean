/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-714725047817 : ℚ) / 1152921504606846976, (714725049645 : ℚ) / 1152921504606846976⟩, ⟨(-20777083939 : ℚ) / 288230376151711744, (83108335769 : ℚ) / 1152921504606846976⟩, ⟨(-30972335317 : ℚ) / 576460752303423488, (1935770957 : ℚ) / 36028797018963968⟩], ![⟨(-717099184079 : ℚ) / 144115188075855872, (5736793475121 : ℚ) / 1152921504606846976⟩, ⟨(-310140884987 : ℚ) / 576460752303423488, (155070442491 : ℚ) / 288230376151711744⟩, ⟨(-454049729625 : ℚ) / 1152921504606846976, (454049729635 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state96, box96⟩

end ABCFlow.N0ReturnTangent.Q1
