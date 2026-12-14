/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-3012185209 : ℚ) / 1152921504606846976, (753046273 : ℚ) / 288230376151711744⟩, ⟨(-237897305 : ℚ) / 1152921504606846976, (118948651 : ℚ) / 576460752303423488⟩, ⟨(-227322491 : ℚ) / 1152921504606846976, (227322479 : ℚ) / 1152921504606846976⟩], ![⟨(-88000776261 : ℚ) / 1152921504606846976, (5500048515 : ℚ) / 72057594037927936⟩, ⟨(-1124744181 : ℚ) / 288230376151711744, (4498976721 : ℚ) / 1152921504606846976⟩, ⟨(-1084967609 : ℚ) / 288230376151711744, (4339870431 : ℚ) / 1152921504606846976⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state65, box65⟩

end ABCFlow.Leg6Tangent.Q2
