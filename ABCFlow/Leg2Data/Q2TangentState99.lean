/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-632017263759 : ℚ) / 1152921504606846976, (316008633611 : ℚ) / 576460752303423488⟩, ⟨(-89342376301 : ℚ) / 1152921504606846976, (44671188145 : ℚ) / 576460752303423488⟩, ⟨(-60122444059 : ℚ) / 1152921504606846976, (1878826377 : ℚ) / 36028797018963968⟩], ![⟨(-85377002179 : ℚ) / 18014398509481984, (5464128139267 : ℚ) / 1152921504606846976⟩, ⟨(-688681917467 : ℚ) / 1152921504606846976, (21521309921 : ℚ) / 36028797018963968⟩, ⟨(-444244155861 : ℚ) / 1152921504606846976, (444244155859 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state99, box99⟩

end ABCFlow.Leg2Tangent.Q2
