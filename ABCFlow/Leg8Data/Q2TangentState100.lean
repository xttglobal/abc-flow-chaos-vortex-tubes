/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-787062768921 : ℚ) / 1152921504606846976, (787062766269 : ℚ) / 1152921504606846976⟩, ⟨(-69809309835 : ℚ) / 576460752303423488, (139618619677 : ℚ) / 1152921504606846976⟩, ⟨(-81178110663 : ℚ) / 1152921504606846976, (81178110661 : ℚ) / 1152921504606846976⟩], ![⟨(-2914166040995 : ℚ) / 576460752303423488, (2914166040513 : ℚ) / 576460752303423488⟩, ⟨(-457263269699 : ℚ) / 576460752303423488, (914526539405 : ℚ) / 1152921504606846976⟩, ⟨(-506177653455 : ℚ) / 1152921504606846976, (506177653449 : ℚ) / 1152921504606846976⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state100, box100⟩

end ABCFlow.Leg8Tangent.Q2
