/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-1355259587 : ℚ) / 576460752303423488, (2710515875 : ℚ) / 1152921504606846976⟩, ⟨(-538701779 : ℚ) / 576460752303423488, (1077403541 : ℚ) / 1152921504606846976⟩, ⟨(-875154793 : ℚ) / 1152921504606846976, (875154791 : ℚ) / 1152921504606846976⟩], ![⟨(-61719130799 : ℚ) / 576460752303423488, (61719130969 : ℚ) / 576460752303423488⟩, ⟨(-2961006643 : ℚ) / 288230376151711744, (5922013287 : ℚ) / 576460752303423488⟩, ⟨(-9027338643 : ℚ) / 1152921504606846976, (9027338641 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state57, box57⟩

end ABCFlow.Leg7Tangent.Q1
