/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-209843 : ℚ) / 1152921504606846976, (209847 : ℚ) / 1152921504606846976⟩, ⟨(-154469 : ℚ) / 1152921504606846976, (154461 : ℚ) / 1152921504606846976⟩, ⟨(-51677 : ℚ) / 576460752303423488, (103355 : ℚ) / 1152921504606846976⟩], ![⟨(-11948083 : ℚ) / 288230376151711744, (5974041 : ℚ) / 144115188075855872⟩, ⟨(-35276409 : ℚ) / 1152921504606846976, (8819103 : ℚ) / 288230376151711744⟩, ⟨(-23659401 : ℚ) / 1152921504606846976, (11829701 : ℚ) / 576460752303423488⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state12, box12⟩

end ABCFlow.Leg7Tangent.Q0
