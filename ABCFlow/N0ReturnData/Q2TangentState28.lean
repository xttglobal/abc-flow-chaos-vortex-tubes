/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-3115197 : ℚ) / 1152921504606846976, (778795 : ℚ) / 288230376151711744⟩, ⟨(-2284377 : ℚ) / 1152921504606846976, (2284361 : ℚ) / 1152921504606846976⟩, ⟨(-500325 : ℚ) / 1152921504606846976, (500325 : ℚ) / 1152921504606846976⟩], ![⟨(-656921497 : ℚ) / 1152921504606846976, (20528797 : ℚ) / 36028797018963968⟩, ⟨(-29352881 : ℚ) / 72057594037927936, (469646097 : ℚ) / 1152921504606846976⟩, ⟨(-41636153 : ℚ) / 576460752303423488, (20818077 : ℚ) / 288230376151711744⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state28, box28⟩

end ABCFlow.N0ReturnTangent.Q2
