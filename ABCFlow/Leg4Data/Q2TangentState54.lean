/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-911532827 : ℚ) / 1152921504606846976, (227883221 : ℚ) / 288230376151711744⟩, ⟨(-262795105 : ℚ) / 1152921504606846976, (131397551 : ℚ) / 576460752303423488⟩, ⟨(-14407949 : ℚ) / 72057594037927936, (14407949 : ℚ) / 72057594037927936⟩], ![⟨(-69724264739 : ℚ) / 1152921504606846976, (69724264881 : ℚ) / 1152921504606846976⟩, ⟨(-125766283 : ℚ) / 36028797018963968, (2012260527 : ℚ) / 576460752303423488⟩, ⟨(-3022326561 : ℚ) / 1152921504606846976, (94447705 : ℚ) / 36028797018963968⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state54, box54⟩

end ABCFlow.Leg4Tangent.Q2
