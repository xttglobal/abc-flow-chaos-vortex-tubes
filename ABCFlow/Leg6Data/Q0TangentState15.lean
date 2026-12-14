/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-202519 : ℚ) / 576460752303423488, (405037 : ℚ) / 1152921504606846976⟩, ⟨(-301905 : ℚ) / 576460752303423488, (603809 : ℚ) / 1152921504606846976⟩, ⟨(-10597 : ℚ) / 72057594037927936, (10597 : ℚ) / 72057594037927936⟩], ![⟨(-4159449 : ℚ) / 1152921504606846976, (519931 : ℚ) / 144115188075855872⟩, ⟨(-3069299 : ℚ) / 576460752303423488, (3069295 : ℚ) / 576460752303423488⟩, ⟨(-115319 : ℚ) / 72057594037927936, (115319 : ℚ) / 72057594037927936⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state15, box15⟩

end ABCFlow.Leg6Tangent.Q0
