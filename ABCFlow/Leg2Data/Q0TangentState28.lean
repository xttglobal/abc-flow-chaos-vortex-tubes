/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-2894479 : ℚ) / 1152921504606846976, (2894483 : ℚ) / 1152921504606846976⟩, ⟨(-530293 : ℚ) / 288230376151711744, (1060579 : ℚ) / 576460752303423488⟩, ⟨(-464443 : ℚ) / 1152921504606846976, (464443 : ℚ) / 1152921504606846976⟩], ![⟨(-656095123 : ℚ) / 1152921504606846976, (82011891 : ℚ) / 144115188075855872⟩, ⟨(-117174397 : ℚ) / 288230376151711744, (234348795 : ℚ) / 576460752303423488⟩, ⟨(-5190127 : ℚ) / 72057594037927936, (83042033 : ℚ) / 1152921504606846976⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state28, box28⟩

end ABCFlow.Leg2Tangent.Q0
