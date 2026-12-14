/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-4985145 : ℚ) / 1152921504606846976, (4985145 : ℚ) / 1152921504606846976⟩, ⟨(-1705815 : ℚ) / 576460752303423488, (3411643 : ℚ) / 1152921504606846976⟩, ⟨(-845409 : ℚ) / 1152921504606846976, (422705 : ℚ) / 576460752303423488⟩], ![⟨(-940565909 : ℚ) / 1152921504606846976, (470282957 : ℚ) / 576460752303423488⟩, ⟨(-305452123 : ℚ) / 576460752303423488, (610904257 : ℚ) / 1152921504606846976⟩, ⟨(-114819969 : ℚ) / 1152921504606846976, (57409985 : ℚ) / 576460752303423488⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state30, box30⟩

end ABCFlow.Leg8Tangent.Q3
