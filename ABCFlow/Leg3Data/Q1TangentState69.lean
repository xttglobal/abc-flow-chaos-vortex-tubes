/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-11819177305 : ℚ) / 1152921504606846976, (11819178211 : ℚ) / 1152921504606846976⟩, ⟨(-531634995 : ℚ) / 36028797018963968, (17012319841 : ℚ) / 1152921504606846976⟩, ⟨(-7307950985 : ℚ) / 576460752303423488, (14615901969 : ℚ) / 1152921504606846976⟩], ![⟨(-90569395235 : ℚ) / 576460752303423488, (181138791399 : ℚ) / 1152921504606846976⟩, ⟨(-154496391273 : ℚ) / 1152921504606846976, (154496391275 : ℚ) / 1152921504606846976⟩, ⟨(-131851730659 : ℚ) / 1152921504606846976, (131851730659 : ℚ) / 1152921504606846976⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state69, box69⟩

end ABCFlow.Leg3Tangent.Q1
