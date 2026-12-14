/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-103351 : ℚ) / 576460752303423488, (103351 : ℚ) / 576460752303423488⟩, ⟨(-146935 : ℚ) / 1152921504606846976, (146933 : ℚ) / 1152921504606846976⟩, ⟨(-43335 : ℚ) / 576460752303423488, (21667 : ℚ) / 288230376151711744⟩], ![⟨(-59519559 : ℚ) / 1152921504606846976, (29759781 : ℚ) / 576460752303423488⟩, ⟨(-42436727 : ℚ) / 1152921504606846976, (42436727 : ℚ) / 1152921504606846976⟩, ⟨(-25097201 : ℚ) / 1152921504606846976, (12548601 : ℚ) / 576460752303423488⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state13, box13⟩

end ABCFlow.Leg4Tangent.Q2
