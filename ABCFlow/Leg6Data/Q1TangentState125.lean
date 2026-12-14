/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-766384909515 : ℚ) / 1152921504606846976, (766384914735 : ℚ) / 1152921504606846976⟩, ⟨(-24387729171 : ℚ) / 576460752303423488, (24387729235 : ℚ) / 576460752303423488⟩, ⟨(-33359245435 : ℚ) / 1152921504606846976, (8339811359 : ℚ) / 288230376151711744⟩], ![⟨(-12080563838499 : ℚ) / 1152921504606846976, (6040281916673 : ℚ) / 576460752303423488⟩, ⟨(-451288055195 : ℚ) / 1152921504606846976, (451288055111 : ℚ) / 1152921504606846976⟩, ⟨(-214977424265 : ℚ) / 1152921504606846976, (26872178033 : ℚ) / 144115188075855872⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state125, box125⟩

end ABCFlow.Leg6Tangent.Q1
