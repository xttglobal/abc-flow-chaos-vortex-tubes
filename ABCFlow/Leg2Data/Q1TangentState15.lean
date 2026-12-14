/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-83097 : ℚ) / 288230376151711744, (83097 : ℚ) / 288230376151711744⟩, ⟨(-58221 : ℚ) / 288230376151711744, (232881 : ℚ) / 1152921504606846976⟩, ⟨(-99543 : ℚ) / 1152921504606846976, (99541 : ℚ) / 1152921504606846976⟩], ![⟨(-41954809 : ℚ) / 576460752303423488, (41954807 : ℚ) / 576460752303423488⟩, ⟨(-29455607 : ℚ) / 576460752303423488, (14727803 : ℚ) / 288230376151711744⟩, ⟨(-25190357 : ℚ) / 1152921504606846976, (25190357 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state15, box15⟩

end ABCFlow.Leg2Tangent.Q1
