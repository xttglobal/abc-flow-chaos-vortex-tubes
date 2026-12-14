/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-844374539293 : ℚ) / 1152921504606846976, (422187270333 : ℚ) / 576460752303423488⟩, ⟨(-179879792363 : ℚ) / 288230376151711744, (719519169467 : ℚ) / 1152921504606846976⟩, ⟨(-195173955803 : ℚ) / 576460752303423488, (6099186119 : ℚ) / 18014398509481984⟩], ![⟨(-5950611601455 : ℚ) / 1152921504606846976, (2975305799855 : ℚ) / 576460752303423488⟩, ⟨(-4818358001547 : ℚ) / 1152921504606846976, (602294750193 : ℚ) / 144115188075855872⟩, ⟨(-2561041729279 : ℚ) / 1152921504606846976, (2561041729283 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state117, box117⟩

end ABCFlow.Leg4Tangent.Q1
