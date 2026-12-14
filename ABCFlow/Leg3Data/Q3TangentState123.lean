/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-1416553117947 : ℚ) / 576460752303423488, (2833106236595 : ℚ) / 1152921504606846976⟩, ⟨(-23023635283 : ℚ) / 36028797018963968, (368378164509 : ℚ) / 576460752303423488⟩, ⟨(-240547864825 : ℚ) / 1152921504606846976, (240547864801 : ℚ) / 1152921504606846976⟩], ![⟨(-21330470475161 : ℚ) / 1152921504606846976, (21330470473855 : ℚ) / 1152921504606846976⟩, ⟨(-2718786364891 : ℚ) / 576460752303423488, (5437572729723 : ℚ) / 1152921504606846976⟩, ⟨(-1747322552207 : ℚ) / 1152921504606846976, (1747322552167 : ℚ) / 1152921504606846976⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state123, box123⟩

end ABCFlow.Leg3Tangent.Q3
