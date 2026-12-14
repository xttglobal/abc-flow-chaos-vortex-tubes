/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-205362409 : ℚ) / 1152921504606846976, (205362737 : ℚ) / 1152921504606846976⟩, ⟨(-42283469 : ℚ) / 1152921504606846976, (42283477 : ℚ) / 1152921504606846976⟩, ⟨(-17216687 : ℚ) / 576460752303423488, (34433375 : ℚ) / 1152921504606846976⟩], ![⟨(-10758352547 : ℚ) / 576460752303423488, (21516705077 : ℚ) / 1152921504606846976⟩, ⟨(-393109769 : ℚ) / 288230376151711744, (49138721 : ℚ) / 36028797018963968⟩, ⟨(-404822691 : ℚ) / 576460752303423488, (809645381 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state47, box47⟩

end ABCFlow.Leg2Tangent.Q2
