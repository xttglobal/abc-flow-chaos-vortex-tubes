/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-53597 : ℚ) / 1152921504606846976, (53597 : ℚ) / 1152921504606846976⟩, ⟨(-25143 : ℚ) / 576460752303423488, (50289 : ℚ) / 1152921504606846976⟩, ⟨(-345 : ℚ) / 9007199254740992, (44159 : ℚ) / 1152921504606846976⟩], ![⟨(-13273119 : ℚ) / 1152921504606846976, (6636559 : ℚ) / 576460752303423488⟩, ⟨(-12525271 : ℚ) / 1152921504606846976, (12525269 : ℚ) / 1152921504606846976⟩, ⟨(-11016047 : ℚ) / 1152921504606846976, (688503 : ℚ) / 72057594037927936⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state7, box7⟩

end ABCFlow.Leg2Tangent.Q3
