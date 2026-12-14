/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-42333 : ℚ) / 1152921504606846976, (10583 : ℚ) / 288230376151711744⟩, ⟨(-8235 : ℚ) / 288230376151711744, (32939 : ℚ) / 1152921504606846976⟩, ⟨(-34687 : ℚ) / 1152921504606846976, (34687 : ℚ) / 1152921504606846976⟩], ![⟨(-300581 : ℚ) / 36028797018963968, (9618595 : ℚ) / 1152921504606846976⟩, ⟨(-7524357 : ℚ) / 1152921504606846976, (7524357 : ℚ) / 1152921504606846976⟩, ⟨(-7931647 : ℚ) / 1152921504606846976, (3965823 : ℚ) / 576460752303423488⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state5, box5⟩

end ABCFlow.N0ReturnTangent.Q2
