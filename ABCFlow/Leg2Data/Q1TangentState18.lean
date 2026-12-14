/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-480693 : ℚ) / 1152921504606846976, (240347 : ℚ) / 576460752303423488⟩, ⟨(-376679 : ℚ) / 1152921504606846976, (376675 : ℚ) / 1152921504606846976⟩, ⟨(-100535 : ℚ) / 1152921504606846976, (100533 : ℚ) / 1152921504606846976⟩], ![⟨(-120524445 : ℚ) / 1152921504606846976, (60262221 : ℚ) / 576460752303423488⟩, ⟨(-11811223 : ℚ) / 144115188075855872, (47244891 : ℚ) / 576460752303423488⟩, ⟨(-24765969 : ℚ) / 1152921504606846976, (12382985 : ℚ) / 576460752303423488⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state18, box18⟩

end ABCFlow.Leg2Tangent.Q1
