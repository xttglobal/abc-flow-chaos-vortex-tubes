/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-268840817909 : ℚ) / 576460752303423488, (268840818029 : ℚ) / 576460752303423488⟩, ⟨(-22488980313 : ℚ) / 288230376151711744, (22488980313 : ℚ) / 288230376151711744⟩, ⟨(-52415977401 : ℚ) / 1152921504606846976, (52415977405 : ℚ) / 1152921504606846976⟩], ![⟨(-4043015365611 : ℚ) / 1152921504606846976, (4043015367205 : ℚ) / 1152921504606846976⟩, ⟨(-647231316757 : ℚ) / 1152921504606846976, (323615658369 : ℚ) / 576460752303423488⟩, ⟨(-375606256675 : ℚ) / 1152921504606846976, (375606256685 : ℚ) / 1152921504606846976⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state91, box91⟩

end ABCFlow.Leg8Tangent.Q1
