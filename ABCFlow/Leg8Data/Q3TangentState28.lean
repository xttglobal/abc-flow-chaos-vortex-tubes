/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-829329 : ℚ) / 288230376151711744, (1658657 : ℚ) / 576460752303423488⟩, ⟨(-2440007 : ℚ) / 1152921504606846976, (2440019 : ℚ) / 1152921504606846976⟩, ⟨(-535045 : ℚ) / 1152921504606846976, (267523 : ℚ) / 576460752303423488⟩], ![⟨(-657823055 : ℚ) / 1152921504606846976, (657823057 : ℚ) / 1152921504606846976⟩, ⟨(-472069475 : ℚ) / 1152921504606846976, (118017371 : ℚ) / 288230376151711744⟩, ⟨(-42045027 : ℚ) / 576460752303423488, (42045027 : ℚ) / 576460752303423488⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state28, box28⟩

end ABCFlow.Leg8Tangent.Q3
