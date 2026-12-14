/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-35312561 : ℚ) / 288230376151711744, (70625121 : ℚ) / 576460752303423488⟩, ⟨(-70565767 : ℚ) / 1152921504606846976, (35282879 : ℚ) / 576460752303423488⟩, ⟨(-37064705 : ℚ) / 576460752303423488, (37064705 : ℚ) / 576460752303423488⟩], ![⟨(-2065427463 : ℚ) / 576460752303423488, (2065427451 : ℚ) / 576460752303423488⟩, ⟨(-1053563259 : ℚ) / 576460752303423488, (2107126553 : ℚ) / 1152921504606846976⟩, ⟨(-2298437825 : ℚ) / 1152921504606846976, (574609457 : ℚ) / 288230376151711744⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state42, box42⟩

end ABCFlow.Leg6Tangent.Q1
