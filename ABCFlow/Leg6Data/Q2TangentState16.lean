/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-542849 : ℚ) / 1152921504606846976, (271425 : ℚ) / 576460752303423488⟩, ⟨(-193931 : ℚ) / 288230376151711744, (775721 : ℚ) / 1152921504606846976⟩, ⟨(-213245 : ℚ) / 1152921504606846976, (213245 : ℚ) / 1152921504606846976⟩], ![⟨(-5707417 : ℚ) / 1152921504606846976, (2853711 : ℚ) / 576460752303423488⟩, ⟨(-4030089 : ℚ) / 576460752303423488, (503761 : ℚ) / 72057594037927936⟩, ⟨(-150331 : ℚ) / 72057594037927936, (2405297 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state16, box16⟩

end ABCFlow.Leg6Tangent.Q2
