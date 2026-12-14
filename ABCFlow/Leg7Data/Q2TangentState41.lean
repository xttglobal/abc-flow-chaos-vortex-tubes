/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-31713247 : ℚ) / 576460752303423488, (63426675 : ℚ) / 1152921504606846976⟩, ⟨(-2226163 : ℚ) / 144115188075855872, (8904667 : ℚ) / 576460752303423488⟩, ⟨(-9833885 : ℚ) / 1152921504606846976, (2458471 : ℚ) / 288230376151711744⟩], ![⟨(-2032182695 : ℚ) / 288230376151711744, (4064365483 : ℚ) / 576460752303423488⟩, ⟨(-747446449 : ℚ) / 576460752303423488, (747446463 : ℚ) / 576460752303423488⟩, ⟨(-501170461 : ℚ) / 1152921504606846976, (501170461 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state41, box41⟩

end ABCFlow.Leg7Tangent.Q2
