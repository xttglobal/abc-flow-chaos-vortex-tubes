/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-1172392383 : ℚ) / 576460752303423488, (1172393115 : ℚ) / 576460752303423488⟩, ⟨(-500741093 : ℚ) / 576460752303423488, (1001482187 : ℚ) / 1152921504606846976⟩, ⟨(-840432989 : ℚ) / 1152921504606846976, (420216495 : ℚ) / 576460752303423488⟩], ![⟨(-112078768291 : ℚ) / 1152921504606846976, (56039384111 : ℚ) / 576460752303423488⟩, ⟨(-11321421243 : ℚ) / 1152921504606846976, (5660710621 : ℚ) / 576460752303423488⟩, ⟨(-9058663891 : ℚ) / 1152921504606846976, (4529331945 : ℚ) / 576460752303423488⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state57, box57⟩

end ABCFlow.Leg2Tangent.Q2
