/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-2960907 : ℚ) / 576460752303423488, (5921843 : ℚ) / 1152921504606846976⟩, ⟨(-126801 : ℚ) / 36028797018963968, (4057661 : ℚ) / 1152921504606846976⟩, ⟨(-1063897 : ℚ) / 1152921504606846976, (1063895 : ℚ) / 1152921504606846976⟩], ![⟨(-285240447 : ℚ) / 288230376151711744, (1140961821 : ℚ) / 1152921504606846976⟩, ⟨(-737860877 : ℚ) / 1152921504606846976, (737860903 : ℚ) / 1152921504606846976⟩, ⟨(-73758155 : ℚ) / 576460752303423488, (36879077 : ℚ) / 288230376151711744⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state31, box31⟩

end ABCFlow.Leg7Tangent.Q2
