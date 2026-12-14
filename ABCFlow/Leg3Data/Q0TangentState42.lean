/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-64110689 : ℚ) / 1152921504606846976, (64110649 : ℚ) / 1152921504606846976⟩, ⟨(-7585833 : ℚ) / 576460752303423488, (15171655 : ℚ) / 1152921504606846976⟩, ⟨(-9568279 : ℚ) / 1152921504606846976, (9568281 : ℚ) / 1152921504606846976⟩], ![⟨(-286904905 : ℚ) / 36028797018963968, (9180957107 : ℚ) / 1152921504606846976⟩, ⟨(-613732773 : ℚ) / 576460752303423488, (613732781 : ℚ) / 576460752303423488⟩, ⟨(-225281077 : ℚ) / 576460752303423488, (450562155 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state42, box42⟩

end ABCFlow.Leg3Tangent.Q0
