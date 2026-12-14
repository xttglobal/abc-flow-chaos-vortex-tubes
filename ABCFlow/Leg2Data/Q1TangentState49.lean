/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-321666177 : ℚ) / 1152921504606846976, (321665895 : ℚ) / 1152921504606846976⟩, ⟨(-69740549 : ℚ) / 1152921504606846976, (69740543 : ℚ) / 1152921504606846976⟩, ⟨(-1863025 : ℚ) / 36028797018963968, (59616803 : ℚ) / 1152921504606846976⟩], ![⟨(-30157676523 : ℚ) / 1152921504606846976, (7539419081 : ℚ) / 288230376151711744⟩, ⟨(-944024769 : ℚ) / 576460752303423488, (1888049533 : ℚ) / 1152921504606846976⟩, ⟨(-1105585923 : ℚ) / 1152921504606846976, (552792961 : ℚ) / 576460752303423488⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state49, box49⟩

end ABCFlow.Leg2Tangent.Q1
