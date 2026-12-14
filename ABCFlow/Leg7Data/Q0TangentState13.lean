/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-259155 : ℚ) / 1152921504606846976, (32395 : ℚ) / 144115188075855872⟩, ⟨(-182455 : ℚ) / 1152921504606846976, (182447 : ℚ) / 1152921504606846976⟩, ⟨(-107851 : ℚ) / 1152921504606846976, (107851 : ℚ) / 1152921504606846976⟩], ![⟨(-7386097 : ℚ) / 144115188075855872, (59088771 : ℚ) / 1152921504606846976⟩, ⟨(-41705651 : ℚ) / 1152921504606846976, (20852827 : ℚ) / 576460752303423488⟩, ⟨(-24711277 : ℚ) / 1152921504606846976, (24711277 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state13, box13⟩

end ABCFlow.Leg7Tangent.Q0
