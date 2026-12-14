/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-35885835 : ℚ) / 1152921504606846976, (35885929 : ℚ) / 1152921504606846976⟩, ⟨(-5304525 : ℚ) / 576460752303423488, (5304531 : ℚ) / 576460752303423488⟩, ⟨(-2685591 : ℚ) / 576460752303423488, (5371183 : ℚ) / 1152921504606846976⟩], ![⟨(-2730376467 : ℚ) / 576460752303423488, (5460752929 : ℚ) / 1152921504606846976⟩, ⟨(-280320281 : ℚ) / 288230376151711744, (35040035 : ℚ) / 36028797018963968⟩, ⟨(-338894563 : ℚ) / 1152921504606846976, (84723641 : ℚ) / 288230376151711744⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state39, box39⟩

end ABCFlow.Leg2Tangent.Q2
