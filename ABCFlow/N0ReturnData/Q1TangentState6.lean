/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-49717 : ℚ) / 1152921504606846976, (49715 : ℚ) / 1152921504606846976⟩, ⟨(-39017 : ℚ) / 1152921504606846976, (39017 : ℚ) / 1152921504606846976⟩, ⟨(-21005 : ℚ) / 576460752303423488, (42013 : ℚ) / 1152921504606846976⟩], ![⟨(-5690733 : ℚ) / 576460752303423488, (2845367 : ℚ) / 288230376151711744⟩, ⟨(-8983001 : ℚ) / 1152921504606846976, (8983001 : ℚ) / 1152921504606846976⟩, ⟨(-9685535 : ℚ) / 1152921504606846976, (9685537 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state6, box6⟩

end ABCFlow.N0ReturnTangent.Q1
