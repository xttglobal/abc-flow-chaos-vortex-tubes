/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-778763 : ℚ) / 288230376151711744, (1557529 : ℚ) / 576460752303423488⟩, ⟨(-71367 : ℚ) / 36028797018963968, (1141877 : ℚ) / 576460752303423488⟩, ⟨(-62521 : ℚ) / 144115188075855872, (62521 : ℚ) / 144115188075855872⟩], ![⟨(-656861635 : ℚ) / 1152921504606846976, (656861643 : ℚ) / 1152921504606846976⟩, ⟨(-234733809 : ℚ) / 576460752303423488, (469467629 : ℚ) / 1152921504606846976⟩, ⟨(-83214723 : ℚ) / 1152921504606846976, (83214723 : ℚ) / 1152921504606846976⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state28, box28⟩

end ABCFlow.N0ReturnTangent.Q1
