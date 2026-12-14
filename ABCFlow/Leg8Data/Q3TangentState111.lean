/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-203662576135 : ℚ) / 576460752303423488, (407325152513 : ℚ) / 1152921504606846976⟩, ⟨(-466155076981 : ℚ) / 1152921504606846976, (233077538495 : ℚ) / 576460752303423488⟩, ⟨(-416802255653 : ℚ) / 1152921504606846976, (416802255623 : ℚ) / 1152921504606846976⟩], ![⟨(-1389336438487 : ℚ) / 576460752303423488, (2778672877373 : ℚ) / 1152921504606846976⟩, ⟨(-2849729884175 : ℚ) / 1152921504606846976, (1424864942087 : ℚ) / 576460752303423488⟩, ⟨(-613004462447 : ℚ) / 288230376151711744, (2452017849807 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state111, box111⟩

end ABCFlow.Leg8Tangent.Q3
