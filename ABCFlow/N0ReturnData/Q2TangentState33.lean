/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-9481883 : ℚ) / 1152921504606846976, (9481843 : ℚ) / 1152921504606846976⟩, ⟨(-2509345 : ℚ) / 576460752303423488, (5018669 : ℚ) / 1152921504606846976⟩, ⟨(-778801 : ℚ) / 576460752303423488, (48675 : ℚ) / 36028797018963968⟩], ![⟨(-1721020487 : ℚ) / 1152921504606846976, (1721020503 : ℚ) / 1152921504606846976⟩, ⟨(-405381313 : ℚ) / 576460752303423488, (405381315 : ℚ) / 576460752303423488⟩, ⟨(-43144169 : ℚ) / 288230376151711744, (43144169 : ℚ) / 288230376151711744⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state33, box33⟩

end ABCFlow.N0ReturnTangent.Q2
