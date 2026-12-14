/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-6602388217 : ℚ) / 576460752303423488, (6602387913 : ℚ) / 576460752303423488⟩, ⟨(-12616188621 : ℚ) / 1152921504606846976, (3154047155 : ℚ) / 288230376151711744⟩, ⟨(-11104077325 : ℚ) / 1152921504606846976, (5552038661 : ℚ) / 576460752303423488⟩], ![⟨(-26726936045 : ℚ) / 144115188075855872, (53453872961 : ℚ) / 288230376151711744⟩, ⟨(-95282202499 : ℚ) / 1152921504606846976, (95282202507 : ℚ) / 1152921504606846976⟩, ⟨(-83441248075 : ℚ) / 1152921504606846976, (83441248075 : ℚ) / 1152921504606846976⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state65, box65⟩

end ABCFlow.Leg8Tangent.Q0
