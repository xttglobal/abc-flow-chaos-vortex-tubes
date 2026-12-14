/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-815 : ℚ) / 36028797018963968, (26079 : ℚ) / 1152921504606846976⟩, ⟨(-25881 : ℚ) / 1152921504606846976, (25881 : ℚ) / 1152921504606846976⟩, ⟨(-19079 : ℚ) / 1152921504606846976, (9539 : ℚ) / 576460752303423488⟩], ![⟨(-235647 : ℚ) / 1152921504606846976, (58911 : ℚ) / 288230376151711744⟩, ⟨(-234469 : ℚ) / 1152921504606846976, (117235 : ℚ) / 576460752303423488⟩, ⟨(-174587 : ℚ) / 1152921504606846976, (174591 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state4, box4⟩

end ABCFlow.Leg6Tangent.Q1
