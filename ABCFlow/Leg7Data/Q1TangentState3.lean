/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-22531 : ℚ) / 1152921504606846976, (22529 : ℚ) / 1152921504606846976⟩, ⟨(-5129 : ℚ) / 288230376151711744, (20517 : ℚ) / 1152921504606846976⟩, ⟨(-9279 : ℚ) / 576460752303423488, (18557 : ℚ) / 1152921504606846976⟩], ![⟨(-4916741 : ℚ) / 1152921504606846976, (4916739 : ℚ) / 1152921504606846976⟩, ⟨(-2245239 : ℚ) / 576460752303423488, (4490477 : ℚ) / 1152921504606846976⟩, ⟨(-4063067 : ℚ) / 1152921504606846976, (2031533 : ℚ) / 576460752303423488⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state3, box3⟩

end ABCFlow.Leg7Tangent.Q1
