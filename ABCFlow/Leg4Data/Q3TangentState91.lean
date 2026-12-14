/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-407769341921 : ℚ) / 1152921504606846976, (25485583651 : ℚ) / 72057594037927936⟩, ⟨(-10165421457 : ℚ) / 144115188075855872, (81323371659 : ℚ) / 1152921504606846976⟩, ⟨(-1557425519 : ℚ) / 36028797018963968, (49837616603 : ℚ) / 1152921504606846976⟩], ![⟨(-3494661928017 : ℚ) / 1152921504606846976, (1747330965133 : ℚ) / 576460752303423488⟩, ⟨(-663932811047 : ℚ) / 1152921504606846976, (663932811053 : ℚ) / 1152921504606846976⟩, ⟨(-202994534283 : ℚ) / 576460752303423488, (25374316785 : ℚ) / 72057594037927936⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state91, box91⟩

end ABCFlow.Leg4Tangent.Q3
