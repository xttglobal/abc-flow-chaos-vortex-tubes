/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-14591217947 : ℚ) / 1152921504606846976, (7295609187 : ℚ) / 576460752303423488⟩, ⟨(-1447372309 : ℚ) / 72057594037927936, (11578978475 : ℚ) / 576460752303423488⟩, ⟨(-9155520869 : ℚ) / 576460752303423488, (18311041733 : ℚ) / 1152921504606846976⟩], ![⟨(-95144099761 : ℚ) / 576460752303423488, (190288198497 : ℚ) / 1152921504606846976⟩, ⟨(-13116669359 : ℚ) / 72057594037927936, (209866709725 : ℚ) / 1152921504606846976⟩, ⟨(-10301515901 : ℚ) / 72057594037927936, (164824254409 : ℚ) / 1152921504606846976⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state71, box71⟩

end ABCFlow.Leg3Tangent.Q3
