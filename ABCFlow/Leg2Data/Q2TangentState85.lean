/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-94778212385 : ℚ) / 576460752303423488, (94778213001 : ℚ) / 576460752303423488⟩, ⟨(-16307305209 : ℚ) / 288230376151711744, (65229220823 : ℚ) / 1152921504606846976⟩, ⟨(-52656274535 : ℚ) / 1152921504606846976, (52656274547 : ℚ) / 1152921504606846976⟩], ![⟨(-835222828447 : ℚ) / 576460752303423488, (835222828415 : ℚ) / 576460752303423488⟩, ⟨(-273725223641 : ℚ) / 576460752303423488, (136862611823 : ℚ) / 288230376151711744⟩, ⟨(-441465828869 : ℚ) / 1152921504606846976, (110366457215 : ℚ) / 288230376151711744⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state85, box85⟩

end ABCFlow.Leg2Tangent.Q2
