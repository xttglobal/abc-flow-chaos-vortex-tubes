/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-3317021 : ℚ) / 1152921504606846976, (414627 : ℚ) / 144115188075855872⟩, ⟨(-1219063 : ℚ) / 576460752303423488, (304765 : ℚ) / 144115188075855872⟩, ⟨(-534545 : ℚ) / 1152921504606846976, (267273 : ℚ) / 576460752303423488⟩], ![⟨(-328822933 : ℚ) / 576460752303423488, (82205737 : ℚ) / 144115188075855872⟩, ⟨(-471538875 : ℚ) / 1152921504606846976, (235769447 : ℚ) / 576460752303423488⟩, ⟨(-83915623 : ℚ) / 1152921504606846976, (83915623 : ℚ) / 1152921504606846976⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state28, box28⟩

end ABCFlow.Leg8Tangent.Q0
