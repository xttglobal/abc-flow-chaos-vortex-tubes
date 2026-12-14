/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-5790375449 : ℚ) / 1152921504606846976, (2895186355 : ℚ) / 576460752303423488⟩, ⟨(-2884331965 : ℚ) / 1152921504606846976, (721082987 : ℚ) / 288230376151711744⟩, ⟨(-2688594971 : ℚ) / 1152921504606846976, (2688594971 : ℚ) / 1152921504606846976⟩], ![⟨(-189778675237 : ℚ) / 1152921504606846976, (189778675347 : ℚ) / 1152921504606846976⟩, ⟨(-27862217743 : ℚ) / 1152921504606846976, (27862217747 : ℚ) / 1152921504606846976⟩, ⟨(-25418198235 : ℚ) / 1152921504606846976, (12709099119 : ℚ) / 576460752303423488⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state60, box60⟩

end ABCFlow.Leg7Tangent.Q0
