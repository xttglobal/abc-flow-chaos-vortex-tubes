/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-666327616129 : ℚ) / 1152921504606846976, (333163808211 : ℚ) / 576460752303423488⟩, ⟨(-90791205771 : ℚ) / 1152921504606846976, (90791205771 : ℚ) / 1152921504606846976⟩, ⟨(-57438241967 : ℚ) / 1152921504606846976, (28719120985 : ℚ) / 576460752303423488⟩], ![⟨(-5003545334973 : ℚ) / 1152921504606846976, (5003545336919 : ℚ) / 1152921504606846976⟩, ⟨(-649682909211 : ℚ) / 1152921504606846976, (324841454597 : ℚ) / 576460752303423488⟩, ⟨(-407825198683 : ℚ) / 1152921504606846976, (407825198691 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state93, box93⟩

end ABCFlow.Leg8Tangent.Q1
