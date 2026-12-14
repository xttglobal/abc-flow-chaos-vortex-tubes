/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-20697767093 : ℚ) / 1152921504606846976, (5174441315 : ℚ) / 288230376151711744⟩, ⟨(-29935105731 : ℚ) / 1152921504606846976, (29935105713 : ℚ) / 1152921504606846976⟩, ⟨(-25680027029 : ℚ) / 1152921504606846976, (25680027029 : ℚ) / 1152921504606846976⟩], ![⟨(-253308691091 : ℚ) / 1152921504606846976, (63327172791 : ℚ) / 288230376151711744⟩, ⟨(-231383780285 : ℚ) / 1152921504606846976, (231383780291 : ℚ) / 1152921504606846976⟩, ⟨(-197248870489 : ℚ) / 1152921504606846976, (49312217623 : ℚ) / 288230376151711744⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state70, box70⟩

end ABCFlow.Leg7Tangent.Q0
