/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-2796897 : ℚ) / 72057594037927936, (44750351 : ℚ) / 1152921504606846976⟩, ⟨(-12227429 : ℚ) / 1152921504606846976, (12227431 : ℚ) / 1152921504606846976⟩, ⟨(-6679533 : ℚ) / 1152921504606846976, (6679533 : ℚ) / 1152921504606846976⟩], ![⟨(-6516252423 : ℚ) / 1152921504606846976, (3258126169 : ℚ) / 576460752303423488⟩, ⟨(-1162968793 : ℚ) / 1152921504606846976, (1162968783 : ℚ) / 1152921504606846976⟩, ⟨(-374795463 : ℚ) / 1152921504606846976, (374795463 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state40, box40⟩

end ABCFlow.Leg2Tangent.Q3
