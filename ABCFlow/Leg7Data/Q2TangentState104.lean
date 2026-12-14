/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-387779348533 : ℚ) / 576460752303423488, (387779350629 : ℚ) / 576460752303423488⟩, ⟨(-300962079767 : ℚ) / 1152921504606846976, (300962079767 : ℚ) / 1152921504606846976⟩, ⟨(-126275924269 : ℚ) / 1152921504606846976, (63137962135 : ℚ) / 576460752303423488⟩], ![⟨(-2991560276533 : ℚ) / 576460752303423488, (5983120557515 : ℚ) / 1152921504606846976⟩, ⟨(-2016032243321 : ℚ) / 1152921504606846976, (2016032243293 : ℚ) / 1152921504606846976⟩, ⟨(-797294921809 : ℚ) / 1152921504606846976, (398647460911 : ℚ) / 576460752303423488⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state104, box104⟩

end ABCFlow.Leg7Tangent.Q2
