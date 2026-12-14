/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-1036053 : ℚ) / 1152921504606846976, (1036047 : ℚ) / 1152921504606846976⟩, ⟨(-209841 : ℚ) / 288230376151711744, (839369 : ℚ) / 1152921504606846976⟩, ⟨(-82807 : ℚ) / 576460752303423488, (165613 : ℚ) / 1152921504606846976⟩], ![⟨(-222089105 : ℚ) / 1152921504606846976, (111044551 : ℚ) / 576460752303423488⟩, ⟨(-180118213 : ℚ) / 1152921504606846976, (180118217 : ℚ) / 1152921504606846976⟩, ⟨(-33241675 : ℚ) / 1152921504606846976, (33241675 : ℚ) / 1152921504606846976⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state22, box22⟩

end ABCFlow.Leg8Tangent.Q3
