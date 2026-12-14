/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-24127933337 : ℚ) / 1152921504606846976, (24127932601 : ℚ) / 1152921504606846976⟩, ⟨(-34239825449 : ℚ) / 1152921504606846976, (34239825433 : ℚ) / 1152921504606846976⟩, ⟨(-26674113321 : ℚ) / 1152921504606846976, (13337056663 : ℚ) / 576460752303423488⟩], ![⟨(-253953256595 : ℚ) / 1152921504606846976, (126976628129 : ℚ) / 576460752303423488⟩, ⟨(-1098870255 : ℚ) / 4503599627370496, (281310785273 : ℚ) / 1152921504606846976⟩, ⟨(-217739625741 : ℚ) / 1152921504606846976, (217739625727 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state74, box74⟩

end ABCFlow.Leg4Tangent.Q0
