/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-205448693 : ℚ) / 1152921504606846976, (205448691 : ℚ) / 1152921504606846976⟩, ⟨(-42308449 : ℚ) / 1152921504606846976, (42308451 : ℚ) / 1152921504606846976⟩, ⟨(-34448563 : ℚ) / 1152921504606846976, (34448561 : ℚ) / 1152921504606846976⟩], ![⟨(-21526421219 : ℚ) / 1152921504606846976, (21526420963 : ℚ) / 1152921504606846976⟩, ⟨(-787467861 : ℚ) / 576460752303423488, (1574935713 : ℚ) / 1152921504606846976⟩, ⟨(-405404249 : ℚ) / 576460752303423488, (810808497 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state47, box47⟩

end ABCFlow.Leg2Tangent.Q3
