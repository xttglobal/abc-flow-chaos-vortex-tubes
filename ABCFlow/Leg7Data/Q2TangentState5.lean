/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-42361 : ℚ) / 1152921504606846976, (42363 : ℚ) / 1152921504606846976⟩, ⟨(-33347 : ℚ) / 1152921504606846976, (16673 : ℚ) / 576460752303423488⟩, ⟨(-35057 : ℚ) / 1152921504606846976, (2191 : ℚ) / 72057594037927936⟩], ![⟨(-9406393 : ℚ) / 1152921504606846976, (4703197 : ℚ) / 576460752303423488⟩, ⟨(-7438883 : ℚ) / 1152921504606846976, (3719443 : ℚ) / 576460752303423488⟩, ⟨(-3913539 : ℚ) / 576460752303423488, (7827081 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state5, box5⟩

end ABCFlow.Leg7Tangent.Q2
