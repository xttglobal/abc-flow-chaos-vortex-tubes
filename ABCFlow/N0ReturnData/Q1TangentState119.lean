/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-484734281161 : ℚ) / 288230376151711744, (1938937125131 : ℚ) / 1152921504606846976⟩, ⟨(-1029094190681 : ℚ) / 1152921504606846976, (514547095329 : ℚ) / 576460752303423488⟩, ⟨(-371253457069 : ℚ) / 1152921504606846976, (185626728523 : ℚ) / 576460752303423488⟩], ![⟨(-12648055255897 : ℚ) / 1152921504606846976, (12648055256473 : ℚ) / 1152921504606846976⟩, ⟨(-6561467545859 : ℚ) / 1152921504606846976, (205045860809 : ℚ) / 36028797018963968⟩, ⟨(-291039623441 : ℚ) / 144115188075855872, (1164158493777 : ℚ) / 576460752303423488⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state119, box119⟩

end ABCFlow.N0ReturnTangent.Q1
