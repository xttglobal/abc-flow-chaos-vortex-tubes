/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-150482029 : ℚ) / 288230376151711744, (150481831 : ℚ) / 288230376151711744⟩, ⟨(-607451 : ℚ) / 4503599627370496, (77753723 : ℚ) / 576460752303423488⟩, ⟨(-135572809 : ℚ) / 1152921504606846976, (135572809 : ℚ) / 1152921504606846976⟩], ![⟨(-24957830853 : ℚ) / 576460752303423488, (49915661801 : ℚ) / 1152921504606846976⟩, ⟨(-2919464675 : ℚ) / 1152921504606846976, (2919464669 : ℚ) / 1152921504606846976⟩, ⟨(-1012081463 : ℚ) / 576460752303423488, (126510183 : ℚ) / 72057594037927936⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state52, box52⟩

end ABCFlow.Leg3Tangent.Q2
