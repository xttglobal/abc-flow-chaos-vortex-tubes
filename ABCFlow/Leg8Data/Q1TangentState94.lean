/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-727346707561 : ℚ) / 1152921504606846976, (727346707879 : ℚ) / 1152921504606846976⟩, ⟨(-44639472247 : ℚ) / 576460752303423488, (89278944493 : ℚ) / 1152921504606846976⟩, ⟨(-61847618509 : ℚ) / 1152921504606846976, (61847618511 : ℚ) / 1152921504606846976⟩], ![⟨(-5456714814349 : ℚ) / 1152921504606846976, (5456714816461 : ℚ) / 1152921504606846976⟩, ⟨(-635414124179 : ℚ) / 1152921504606846976, (635414124163 : ℚ) / 1152921504606846976⟩, ⟨(-435666669795 : ℚ) / 1152921504606846976, (435666669803 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state94, box94⟩

end ABCFlow.Leg8Tangent.Q1
