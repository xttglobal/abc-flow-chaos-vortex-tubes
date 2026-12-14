/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-131631451787 : ℚ) / 288230376151711744, (263262905209 : ℚ) / 576460752303423488⟩, ⟨(-55667566403 : ℚ) / 576460752303423488, (111335132809 : ℚ) / 1152921504606846976⟩, ⟨(-65197479879 : ℚ) / 1152921504606846976, (65197479879 : ℚ) / 1152921504606846976⟩], ![⟨(-4180446948731 : ℚ) / 1152921504606846976, (2090223476101 : ℚ) / 576460752303423488⟩, ⟨(-848830842089 : ℚ) / 1152921504606846976, (424415421033 : ℚ) / 576460752303423488⟩, ⟨(-15502049877 : ℚ) / 36028797018963968, (248032798041 : ℚ) / 576460752303423488⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state90, box90⟩

end ABCFlow.Leg7Tangent.Q2
