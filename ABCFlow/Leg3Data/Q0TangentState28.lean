/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-2691239 : ℚ) / 1152921504606846976, (1345621 : ℚ) / 576460752303423488⟩, ⟨(-1972349 : ℚ) / 1152921504606846976, (1972337 : ℚ) / 1152921504606846976⟩, ⟨(-431849 : ℚ) / 1152921504606846976, (431849 : ℚ) / 1152921504606846976⟩], ![⟨(-655289307 : ℚ) / 1152921504606846976, (655289319 : ℚ) / 1152921504606846976⟩, ⟨(-468162943 : ℚ) / 1152921504606846976, (468162957 : ℚ) / 1152921504606846976⟩, ⟨(-41482695 : ℚ) / 576460752303423488, (41482695 : ℚ) / 576460752303423488⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state28, box28⟩

end ABCFlow.Leg3Tangent.Q0
