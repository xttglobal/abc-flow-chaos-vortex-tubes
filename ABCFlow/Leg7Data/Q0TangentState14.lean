/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-311139 : ℚ) / 1152921504606846976, (311145 : ℚ) / 1152921504606846976⟩, ⟨(-107221 : ℚ) / 576460752303423488, (107217 : ℚ) / 576460752303423488⟩, ⟨(-108611 : ℚ) / 1152921504606846976, (54305 : ℚ) / 576460752303423488⟩], ![⟨(-35489681 : ℚ) / 576460752303423488, (70979357 : ℚ) / 1152921504606846976⟩, ⟨(-49029479 : ℚ) / 1152921504606846976, (49029483 : ℚ) / 1152921504606846976⟩, ⟨(-24883257 : ℚ) / 1152921504606846976, (24883257 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state14, box14⟩

end ABCFlow.Leg7Tangent.Q0
