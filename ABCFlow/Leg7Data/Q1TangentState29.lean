/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-3905907 : ℚ) / 1152921504606846976, (3905869 : ℚ) / 1152921504606846976⟩, ⟨(-2865221 : ℚ) / 1152921504606846976, (1432593 : ℚ) / 576460752303423488⟩, ⟨(-83605 : ℚ) / 144115188075855872, (83605 : ℚ) / 144115188075855872⟩], ![⟨(-396861219 : ℚ) / 576460752303423488, (793722443 : ℚ) / 1152921504606846976⟩, ⟨(-565653841 : ℚ) / 1152921504606846976, (282826921 : ℚ) / 576460752303423488⟩, ⟨(-26823285 : ℚ) / 288230376151711744, (107293139 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state29, box29⟩

end ABCFlow.Leg7Tangent.Q1
