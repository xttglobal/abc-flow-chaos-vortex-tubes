/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-49765 : ℚ) / 1152921504606846976, (49767 : ℚ) / 1152921504606846976⟩, ⟨(-39747 : ℚ) / 1152921504606846976, (39747 : ℚ) / 1152921504606846976⟩, ⟨(-42407 : ℚ) / 1152921504606846976, (21203 : ℚ) / 576460752303423488⟩], ![⟨(-11120583 : ℚ) / 1152921504606846976, (5560293 : ℚ) / 576460752303423488⟩, ⟨(-8924953 : ℚ) / 1152921504606846976, (8924955 : ℚ) / 1152921504606846976⟩, ⟨(-4766323 : ℚ) / 576460752303423488, (4766323 : ℚ) / 576460752303423488⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state6, box6⟩

end ABCFlow.Leg7Tangent.Q3
