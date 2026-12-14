/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-58197269 : ℚ) / 1152921504606846976, (14549313 : ℚ) / 288230376151711744⟩, ⟨(-24642013 : ℚ) / 576460752303423488, (24642007 : ℚ) / 576460752303423488⟩, ⟨(-8133935 : ℚ) / 288230376151711744, (32535741 : ℚ) / 1152921504606846976⟩], ![⟨(-1538072651 : ℚ) / 1152921504606846976, (48064771 : ℚ) / 36028797018963968⟩, ⟨(-1401317049 : ℚ) / 1152921504606846976, (350329273 : ℚ) / 288230376151711744⟩, ⟨(-981286249 : ℚ) / 1152921504606846976, (490643125 : ℚ) / 576460752303423488⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state35, box35⟩

end ABCFlow.Leg6Tangent.Q1
