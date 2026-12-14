/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-615658534217 : ℚ) / 1152921504606846976, (615658538279 : ℚ) / 1152921504606846976⟩, ⟨(-34036911609 : ℚ) / 576460752303423488, (68073823351 : ℚ) / 1152921504606846976⟩, ⟨(-3054558877 : ℚ) / 72057594037927936, (24436471017 : ℚ) / 576460752303423488⟩], ![⟨(-4770700107451 : ℚ) / 576460752303423488, (9541400210889 : ℚ) / 1152921504606846976⟩, ⟨(-576071959915 : ℚ) / 1152921504606846976, (144017989957 : ℚ) / 288230376151711744⟩, ⟨(-309696751887 : ℚ) / 1152921504606846976, (309696751885 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state128, box128⟩

end ABCFlow.Leg6Tangent.Q1
