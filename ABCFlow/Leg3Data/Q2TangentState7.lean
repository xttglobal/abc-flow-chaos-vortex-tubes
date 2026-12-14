/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-24915 : ℚ) / 576460752303423488, (6229 : ℚ) / 144115188075855872⟩, ⟨(-46751 : ℚ) / 1152921504606846976, (23375 : ℚ) / 576460752303423488⟩, ⟨(-41057 : ℚ) / 1152921504606846976, (1283 : ℚ) / 36028797018963968⟩], ![⟨(-6628643 : ℚ) / 576460752303423488, (13257285 : ℚ) / 1152921504606846976⟩, ⟨(-12509141 : ℚ) / 1152921504606846976, (6254569 : ℚ) / 576460752303423488⟩, ⟨(-2750785 : ℚ) / 288230376151711744, (2750785 : ℚ) / 288230376151711744⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state7, box7⟩

end ABCFlow.Leg3Tangent.Q2
