/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State147
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box147 : Fin 2 → JetChecker.Box := ![![⟨(-794519476349 : ℚ) / 576460752303423488, (794519478275 : ℚ) / 576460752303423488⟩, ⟨(-35279712049 : ℚ) / 144115188075855872, (141118848237 : ℚ) / 576460752303423488⟩, ⟨(-1211122397 : ℚ) / 9007199254740992, (155023666825 : ℚ) / 1152921504606846976⟩], ![⟨(-2098550743945 : ℚ) / 144115188075855872, (16788405947565 : ℚ) / 1152921504606846976⟩, ⟨(-1844186409191 : ℚ) / 1152921504606846976, (1844186409137 : ℚ) / 1152921504606846976⟩, ⟨(-484587682911 : ℚ) / 576460752303423488, (969175365817 : ℚ) / 1152921504606846976⟩]]

def state147 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state147, box147⟩

end ABCFlow.Leg6Tangent.Q1
