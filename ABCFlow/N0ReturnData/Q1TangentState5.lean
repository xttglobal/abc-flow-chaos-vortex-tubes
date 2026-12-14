/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-1323 : ℚ) / 36028797018963968, (42335 : ℚ) / 1152921504606846976⟩, ⟨(-16469 : ℚ) / 576460752303423488, (16469 : ℚ) / 576460752303423488⟩, ⟨(-34683 : ℚ) / 1152921504606846976, (34685 : ℚ) / 1152921504606846976⟩], ![⟨(-4809733 : ℚ) / 576460752303423488, (2404867 : ℚ) / 288230376151711744⟩, ⟨(-7524403 : ℚ) / 1152921504606846976, (3762201 : ℚ) / 576460752303423488⟩, ⟨(-7931797 : ℚ) / 1152921504606846976, (3965899 : ℚ) / 576460752303423488⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state5, box5⟩

end ABCFlow.N0ReturnTangent.Q1
