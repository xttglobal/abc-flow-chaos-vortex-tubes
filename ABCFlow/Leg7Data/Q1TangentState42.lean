/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-79104041 : ℚ) / 1152921504606846976, (79103717 : ℚ) / 1152921504606846976⟩, ⟨(-20660573 : ℚ) / 1152921504606846976, (20660539 : ℚ) / 1152921504606846976⟩, ⟨(-6128469 : ℚ) / 576460752303423488, (12256937 : ℚ) / 1152921504606846976⟩], ![⟨(-4840869503 : ℚ) / 576460752303423488, (9681739041 : ℚ) / 1152921504606846976⟩, ⟨(-1548824485 : ℚ) / 1152921504606846976, (1548824487 : ℚ) / 1152921504606846976⟩, ⟨(-553770731 : ℚ) / 1152921504606846976, (553770731 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state42, box42⟩

end ABCFlow.Leg7Tangent.Q1
