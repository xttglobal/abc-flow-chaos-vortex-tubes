/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-591031661003 : ℚ) / 1152921504606846976, (295515830213 : ℚ) / 576460752303423488⟩, ⟨(-391778335877 : ℚ) / 1152921504606846976, (97944583971 : ℚ) / 288230376151711744⟩, ⟨(-103889146753 : ℚ) / 576460752303423488, (51944573377 : ℚ) / 288230376151711744⟩], ![⟨(-1124473044913 : ℚ) / 288230376151711744, (1124473045429 : ℚ) / 288230376151711744⟩, ⟨(-2587316037963 : ℚ) / 1152921504606846976, (2587316037933 : ℚ) / 1152921504606846976⟩, ⟨(-1296438014317 : ℚ) / 1152921504606846976, (1296438014335 : ℚ) / 1152921504606846976⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state107, box107⟩

end ABCFlow.Leg7Tangent.Q3
