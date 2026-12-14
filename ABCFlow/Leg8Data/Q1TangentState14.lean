/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-163115 : ℚ) / 576460752303423488, (326231 : ℚ) / 1152921504606846976⟩, ⟨(-113583 : ℚ) / 576460752303423488, (227165 : ℚ) / 1152921504606846976⟩, ⟨(-114943 : ℚ) / 1152921504606846976, (114947 : ℚ) / 1152921504606846976⟩], ![⟨(-71963373 : ℚ) / 1152921504606846976, (35981685 : ℚ) / 576460752303423488⟩, ⟨(-6280421 : ℚ) / 144115188075855872, (6280421 : ℚ) / 144115188075855872⟩, ⟨(-25477381 : ℚ) / 1152921504606846976, (25477381 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state14, box14⟩

end ABCFlow.Leg8Tangent.Q1
