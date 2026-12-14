/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-1661179463 : ℚ) / 1152921504606846976, (1661179567 : ℚ) / 1152921504606846976⟩, ⟨(-594205549 : ℚ) / 1152921504606846976, (297102773 : ℚ) / 576460752303423488⟩, ⟨(-484207049 : ℚ) / 1152921504606846976, (242103525 : ℚ) / 576460752303423488⟩], ![⟨(-83777600705 : ℚ) / 1152921504606846976, (83777601415 : ℚ) / 1152921504606846976⟩, ⟨(-6675415553 : ℚ) / 1152921504606846976, (6675415557 : ℚ) / 1152921504606846976⟩, ⟨(-2474958213 : ℚ) / 576460752303423488, (4949916429 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state55, box55⟩

end ABCFlow.Leg8Tangent.Q1
