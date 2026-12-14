/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-4755399438913 : ℚ) / 1152921504606846976, (4755399439399 : ℚ) / 1152921504606846976⟩, ⟨(-31772937645 : ℚ) / 36028797018963968, (508367002301 : ℚ) / 576460752303423488⟩, ⟨(-161826526111 : ℚ) / 576460752303423488, (323653052201 : ℚ) / 1152921504606846976⟩], ![⟨(-14435938611247 : ℚ) / 576460752303423488, (14435938611469 : ℚ) / 576460752303423488⟩, ⟨(-3028599583559 : ℚ) / 576460752303423488, (3028599583577 : ℚ) / 576460752303423488⟩, ⟨(-1898440688545 : ℚ) / 1152921504606846976, (1898440688559 : ℚ) / 1152921504606846976⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state124, box124⟩

end ABCFlow.Leg8Tangent.Q3
