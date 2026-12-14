/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-632298215985 : ℚ) / 1152921504606846976, (632298220439 : ℚ) / 1152921504606846976⟩, ⟨(-25895502111 : ℚ) / 1152921504606846976, (12947751131 : ℚ) / 576460752303423488⟩, ⟨(-1869633363 : ℚ) / 288230376151711744, (7478533451 : ℚ) / 1152921504606846976⟩], ![⟨(-5086240681043 : ℚ) / 576460752303423488, (10172481357683 : ℚ) / 1152921504606846976⟩, ⟨(-334817361127 : ℚ) / 1152921504606846976, (334817361025 : ℚ) / 1152921504606846976⟩, ⟨(-50701009857 : ℚ) / 1152921504606846976, (25350504927 : ℚ) / 576460752303423488⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state119, box119⟩

end ABCFlow.Leg6Tangent.Q1
