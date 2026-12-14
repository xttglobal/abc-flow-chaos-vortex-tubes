/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-20046869 : ℚ) / 1152921504606846976, (20046855 : ℚ) / 1152921504606846976⟩, ⟨(-4379947 : ℚ) / 576460752303423488, (4379943 : ℚ) / 576460752303423488⟩, ⟨(-823591 : ℚ) / 288230376151711744, (3294365 : ℚ) / 1152921504606846976⟩], ![⟨(-1603680179 : ℚ) / 576460752303423488, (3207360415 : ℚ) / 1152921504606846976⟩, ⟨(-1169036623 : ℚ) / 1152921504606846976, (1169036639 : ℚ) / 1152921504606846976⟩, ⟨(-291455965 : ℚ) / 1152921504606846976, (145727983 : ℚ) / 576460752303423488⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state36, box36⟩

end ABCFlow.Leg7Tangent.Q3
