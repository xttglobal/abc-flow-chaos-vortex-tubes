/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-14840297 : ℚ) / 72057594037927936, (118722331 : ℚ) / 576460752303423488⟩, ⟨(-50057307 : ℚ) / 1152921504606846976, (50057301 : ℚ) / 1152921504606846976⟩, ⟨(-19873495 : ℚ) / 576460752303423488, (2484187 : ℚ) / 72057594037927936⟩], ![⟨(-22842565067 : ℚ) / 1152921504606846976, (22842565383 : ℚ) / 1152921504606846976⟩, ⟨(-967859885 : ℚ) / 576460752303423488, (1935719779 : ℚ) / 1152921504606846976⟩, ⟨(-970485889 : ℚ) / 1152921504606846976, (970485889 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state47, box47⟩

end ABCFlow.Leg7Tangent.Q3
