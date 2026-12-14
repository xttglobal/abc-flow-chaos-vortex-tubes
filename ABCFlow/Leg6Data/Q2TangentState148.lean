/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State148
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box148 : Fin 2 → JetChecker.Box := ![![⟨(-1809678201457 : ℚ) / 1152921504606846976, (1809678207409 : ℚ) / 1152921504606846976⟩, ⟨(-71025988313 : ℚ) / 288230376151711744, (284103953335 : ℚ) / 1152921504606846976⟩, ⟨(-144956494195 : ℚ) / 1152921504606846976, (144956494191 : ℚ) / 1152921504606846976⟩], ![⟨(-4755480199721 : ℚ) / 288230376151711744, (9510960401243 : ℚ) / 576460752303423488⟩, ⟨(-231306062947 : ℚ) / 144115188075855872, (925224251813 : ℚ) / 576460752303423488⟩, ⟨(-56549376593 : ℚ) / 72057594037927936, (56549376593 : ℚ) / 72057594037927936⟩]]

def state148 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state148, box148⟩

end ABCFlow.Leg6Tangent.Q2
