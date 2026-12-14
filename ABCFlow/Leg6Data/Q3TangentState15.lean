/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-12661 : ℚ) / 36028797018963968, (405149 : ℚ) / 1152921504606846976⟩, ⟨(-301885 : ℚ) / 576460752303423488, (603779 : ℚ) / 1152921504606846976⟩, ⟨(-169543 : ℚ) / 1152921504606846976, (84771 : ℚ) / 576460752303423488⟩], ![⟨(-1040189 : ℚ) / 288230376151711744, (2080379 : ℚ) / 576460752303423488⟩, ⟨(-6138537 : ℚ) / 1152921504606846976, (6138539 : ℚ) / 1152921504606846976⟩, ⟨(-1845141 : ℚ) / 1152921504606846976, (1845141 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state15, box15⟩

end ABCFlow.Leg6Tangent.Q3
