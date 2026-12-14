/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-698216651 : ℚ) / 576460752303423488, (1396432937 : ℚ) / 1152921504606846976⟩, ⟨(-245101373 : ℚ) / 576460752303423488, (490202739 : ℚ) / 1152921504606846976⟩, ⟨(-198452257 : ℚ) / 576460752303423488, (396904515 : ℚ) / 1152921504606846976⟩], ![⟨(-82207268191 : ℚ) / 1152921504606846976, (82207268455 : ℚ) / 1152921504606846976⟩, ⟨(-6266088593 : ℚ) / 1152921504606846976, (3133044295 : ℚ) / 576460752303423488⟩, ⟨(-4607328335 : ℚ) / 1152921504606846976, (4607328335 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state55, box55⟩

end ABCFlow.Leg2Tangent.Q0
