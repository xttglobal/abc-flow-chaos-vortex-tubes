/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-16087 : ℚ) / 36028797018963968, (257399 : ℚ) / 576460752303423488⟩, ⟨(-206419 : ℚ) / 576460752303423488, (412837 : ℚ) / 1152921504606846976⟩, ⟨(-49151 : ℚ) / 576460752303423488, (98303 : ℚ) / 1152921504606846976⟩], ![⟨(-138036699 : ℚ) / 1152921504606846976, (4313647 : ℚ) / 36028797018963968⟩, ⟨(-55372549 : ℚ) / 576460752303423488, (55372551 : ℚ) / 576460752303423488⟩, ⟨(-25612183 : ℚ) / 1152921504606846976, (25612183 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state19, box19⟩

end ABCFlow.Leg3Tangent.Q1
