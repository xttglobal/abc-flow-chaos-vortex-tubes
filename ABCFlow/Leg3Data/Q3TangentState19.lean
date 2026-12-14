/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-257411 : ℚ) / 576460752303423488, (257409 : ℚ) / 576460752303423488⟩, ⟨(-206379 : ℚ) / 576460752303423488, (412761 : ℚ) / 1152921504606846976⟩, ⟨(-49151 : ℚ) / 576460752303423488, (98303 : ℚ) / 1152921504606846976⟩], ![⟨(-138037825 : ℚ) / 1152921504606846976, (69018913 : ℚ) / 576460752303423488⟩, ⟨(-110719465 : ℚ) / 1152921504606846976, (3459983 : ℚ) / 36028797018963968⟩, ⟨(-25613049 : ℚ) / 1152921504606846976, (25613047 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state19, box19⟩

end ABCFlow.Leg3Tangent.Q3
