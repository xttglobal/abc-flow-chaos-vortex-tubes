/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-280783372835 : ℚ) / 576460752303423488, (280783373579 : ℚ) / 576460752303423488⟩, ⟨(-95630567413 : ℚ) / 1152921504606846976, (95630567423 : ℚ) / 1152921504606846976⟩, ⟨(-28108763293 : ℚ) / 576460752303423488, (28108763289 : ℚ) / 576460752303423488⟩], ![⟨(-5178943415935 : ℚ) / 1152921504606846976, (5178943412107 : ℚ) / 1152921504606846976⟩, ⟨(-777811439921 : ℚ) / 1152921504606846976, (12153303749 : ℚ) / 18014398509481984⟩, ⟨(-435577709433 : ℚ) / 1152921504606846976, (435577709419 : ℚ) / 1152921504606846976⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state100, box100⟩

end ABCFlow.Leg3Tangent.Q3
