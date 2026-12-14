/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-99736069713 : ℚ) / 1152921504606846976, (99736070469 : ℚ) / 1152921504606846976⟩, ⟨(-43447524415 : ℚ) / 1152921504606846976, (43447524409 : ℚ) / 1152921504606846976⟩, ⟨(-14752605989 : ℚ) / 288230376151711744, (1844075749 : ℚ) / 36028797018963968⟩], ![⟨(-886400041119 : ℚ) / 1152921504606846976, (886400041083 : ℚ) / 1152921504606846976⟩, ⟨(-91349323183 : ℚ) / 288230376151711744, (182698646369 : ℚ) / 576460752303423488⟩, ⟨(-495326792133 : ℚ) / 1152921504606846976, (247663396061 : ℚ) / 576460752303423488⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state81, box81⟩

end ABCFlow.Leg2Tangent.Q2
