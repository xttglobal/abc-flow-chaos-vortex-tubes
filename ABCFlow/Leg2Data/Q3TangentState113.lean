/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-404363998821 : ℚ) / 1152921504606846976, (404363998821 : ℚ) / 1152921504606846976⟩, ⟨(-506184569147 : ℚ) / 1152921504606846976, (506184569157 : ℚ) / 1152921504606846976⟩, ⟨(-183967186227 : ℚ) / 576460752303423488, (367934372469 : ℚ) / 1152921504606846976⟩], ![⟨(-3074485285295 : ℚ) / 1152921504606846976, (3074485284615 : ℚ) / 1152921504606846976⟩, ⟨(-3546852168739 : ℚ) / 1152921504606846976, (110839130273 : ℚ) / 36028797018963968⟩, ⟨(-2510837739551 : ℚ) / 1152921504606846976, (2510837739521 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state113, box113⟩

end ABCFlow.Leg2Tangent.Q3
