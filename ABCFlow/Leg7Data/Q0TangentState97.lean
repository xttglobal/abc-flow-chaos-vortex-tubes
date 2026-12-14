/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-254274664269 : ℚ) / 288230376151711744, (254274662855 : ℚ) / 288230376151711744⟩, ⟨(-29845671509 : ℚ) / 288230376151711744, (59691343017 : ℚ) / 576460752303423488⟩, ⟨(-21869927353 : ℚ) / 288230376151711744, (2733740919 : ℚ) / 36028797018963968⟩], ![⟨(-8003190978765 : ℚ) / 1152921504606846976, (8003190979113 : ℚ) / 1152921504606846976⟩, ⟨(-438808339577 : ℚ) / 576460752303423488, (219404169785 : ℚ) / 288230376151711744⟩, ⟨(-315586342789 : ℚ) / 576460752303423488, (631172685589 : ℚ) / 1152921504606846976⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state97, box97⟩

end ABCFlow.Leg7Tangent.Q0
