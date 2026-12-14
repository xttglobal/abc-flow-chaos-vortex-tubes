/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-841477 : ℚ) / 1152921504606846976, (841473 : ℚ) / 1152921504606846976⟩, ⟨(-682071 : ℚ) / 1152921504606846976, (682061 : ℚ) / 1152921504606846976⟩, ⟨(-67133 : ℚ) / 576460752303423488, (134265 : ℚ) / 1152921504606846976⟩], ![⟨(-110808491 : ℚ) / 576460752303423488, (110808495 : ℚ) / 576460752303423488⟩, ⟨(-179820501 : ℚ) / 1152921504606846976, (179820497 : ℚ) / 1152921504606846976⟩, ⟨(-33056467 : ℚ) / 1152921504606846976, (8264117 : ℚ) / 288230376151711744⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state22, box22⟩

end ABCFlow.Leg3Tangent.Q2
