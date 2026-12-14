/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-761715 : ℚ) / 1152921504606846976, (761721 : ℚ) / 1152921504606846976⟩, ⟨(-618385 : ℚ) / 1152921504606846976, (309195 : ℚ) / 576460752303423488⟩, ⟨(-63575 : ℚ) / 576460752303423488, (127149 : ℚ) / 1152921504606846976⟩], ![⟨(-188020173 : ℚ) / 1152921504606846976, (188020173 : ℚ) / 1152921504606846976⟩, ⟨(-152813977 : ℚ) / 1152921504606846976, (152813975 : ℚ) / 1152921504606846976⟩, ⟨(-7434327 : ℚ) / 288230376151711744, (29737307 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state21, box21⟩

end ABCFlow.Leg2Tangent.Q2
