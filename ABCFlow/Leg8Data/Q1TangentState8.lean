/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-37707 : ℚ) / 576460752303423488, (75413 : ℚ) / 1152921504606846976⟩, ⟨(-37625 : ℚ) / 576460752303423488, (75249 : ℚ) / 1152921504606846976⟩, ⟨(-54145 : ℚ) / 1152921504606846976, (54145 : ℚ) / 1152921504606846976⟩], ![⟨(-4102281 : ℚ) / 288230376151711744, (16409123 : ℚ) / 1152921504606846976⟩, ⟨(-8229683 : ℚ) / 576460752303423488, (2057421 : ℚ) / 144115188075855872⟩, ⟨(-11866363 : ℚ) / 1152921504606846976, (11866363 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state8, box8⟩

end ABCFlow.Leg8Tangent.Q1
