/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-1346027347053 : ℚ) / 1152921504606846976, (1346027346779 : ℚ) / 1152921504606846976⟩, ⟨(-1031374192931 : ℚ) / 1152921504606846976, (64460887059 : ℚ) / 72057594037927936⟩, ⟨(-586891003555 : ℚ) / 1152921504606846976, (293445501779 : ℚ) / 576460752303423488⟩], ![⟨(-8841009405757 : ℚ) / 1152921504606846976, (8841009406645 : ℚ) / 1152921504606846976⟩, ⟨(-3259259091647 : ℚ) / 576460752303423488, (3259259091667 : ℚ) / 576460752303423488⟩, ⟨(-1820653954091 : ℚ) / 576460752303423488, (3641307908235 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state117, box117⟩

end ABCFlow.Leg7Tangent.Q3
