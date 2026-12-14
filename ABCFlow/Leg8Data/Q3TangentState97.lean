/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-848645035807 : ℚ) / 1152921504606846976, (424322518341 : ℚ) / 576460752303423488⟩, ⟨(-51784468465 : ℚ) / 576460752303423488, (12946117117 : ℚ) / 144115188075855872⟩, ⟨(-75264892701 : ℚ) / 1152921504606846976, (37632446347 : ℚ) / 576460752303423488⟩], ![⟨(-198411699105 : ℚ) / 36028797018963968, (6349174372797 : ℚ) / 1152921504606846976⟩, ⟨(-356711745555 : ℚ) / 576460752303423488, (356711745553 : ℚ) / 576460752303423488⟩, ⟨(-506310774273 : ℚ) / 1152921504606846976, (506310774279 : ℚ) / 1152921504606846976⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state97, box97⟩

end ABCFlow.Leg8Tangent.Q3
