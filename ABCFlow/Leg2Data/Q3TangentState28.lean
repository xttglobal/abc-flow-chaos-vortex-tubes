/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-180923 : ℚ) / 72057594037927936, (2894765 : ℚ) / 1152921504606846976⟩, ⟨(-2122851 : ℚ) / 1152921504606846976, (1061427 : ℚ) / 576460752303423488⟩, ⟨(-29055 : ℚ) / 72057594037927936, (464879 : ℚ) / 1152921504606846976⟩], ![⟨(-656274853 : ℚ) / 1152921504606846976, (656274841 : ℚ) / 1152921504606846976⟩, ⟨(-117308227 : ℚ) / 288230376151711744, (234616449 : ℚ) / 576460752303423488⟩, ⟨(-83214667 : ℚ) / 1152921504606846976, (83214667 : ℚ) / 1152921504606846976⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state28, box28⟩

end ABCFlow.Leg2Tangent.Q3
