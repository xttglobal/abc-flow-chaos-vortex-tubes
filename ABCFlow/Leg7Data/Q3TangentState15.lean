/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-11351 : ℚ) / 36028797018963968, (11351 : ℚ) / 36028797018963968⟩, ⟨(-251061 : ℚ) / 1152921504606846976, (251059 : ℚ) / 1152921504606846976⟩, ⟨(-107453 : ℚ) / 1152921504606846976, (107451 : ℚ) / 1152921504606846976⟩], ![⟨(-41421529 : ℚ) / 576460752303423488, (20710765 : ℚ) / 288230376151711744⟩, ⟨(-57364887 : ℚ) / 1152921504606846976, (28682445 : ℚ) / 576460752303423488⟩, ⟨(-12285169 : ℚ) / 576460752303423488, (24570341 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state15, box15⟩

end ABCFlow.Leg7Tangent.Q3
