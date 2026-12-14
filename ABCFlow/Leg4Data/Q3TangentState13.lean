/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-103355 : ℚ) / 576460752303423488, (103357 : ℚ) / 576460752303423488⟩, ⟨(-73463 : ℚ) / 576460752303423488, (146919 : ℚ) / 1152921504606846976⟩, ⟨(-86663 : ℚ) / 1152921504606846976, (43331 : ℚ) / 576460752303423488⟩], ![⟨(-29759171 : ℚ) / 576460752303423488, (59518345 : ℚ) / 1152921504606846976⟩, ⟨(-10608047 : ℚ) / 288230376151711744, (42432189 : ℚ) / 1152921504606846976⟩, ⟨(-25094793 : ℚ) / 1152921504606846976, (25094795 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state13, box13⟩

end ABCFlow.Leg4Tangent.Q3
