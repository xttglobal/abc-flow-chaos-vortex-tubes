/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-15098777021 : ℚ) / 1152921504606846976, (3774695061 : ℚ) / 288230376151711744⟩, ⟨(-3148892361 : ℚ) / 288230376151711744, (6297784727 : ℚ) / 576460752303423488⟩, ⟨(-12091267139 : ℚ) / 1152921504606846976, (12091267141 : ℚ) / 1152921504606846976⟩], ![⟨(-137601359089 : ℚ) / 576460752303423488, (137601360759 : ℚ) / 576460752303423488⟩, ⟨(-102714772793 : ℚ) / 1152921504606846976, (51357386401 : ℚ) / 576460752303423488⟩, ⟨(-98023221221 : ℚ) / 1152921504606846976, (98023221223 : ℚ) / 1152921504606846976⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state65, box65⟩

end ABCFlow.Leg7Tangent.Q2
