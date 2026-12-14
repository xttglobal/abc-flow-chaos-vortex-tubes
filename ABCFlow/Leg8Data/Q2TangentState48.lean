/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-149436255 : ℚ) / 576460752303423488, (298872211 : ℚ) / 1152921504606846976⟩, ⟨(-31764257 : ℚ) / 576460752303423488, (63528503 : ℚ) / 1152921504606846976⟩, ⟨(-13308369 : ℚ) / 288230376151711744, (26616737 : ℚ) / 576460752303423488⟩], ![⟨(-25765405535 : ℚ) / 1152921504606846976, (25765405439 : ℚ) / 1152921504606846976⟩, ⟨(-444477361 : ℚ) / 288230376151711744, (888954715 : ℚ) / 576460752303423488⟩, ⟨(-984006923 : ℚ) / 1152921504606846976, (246001731 : ℚ) / 288230376151711744⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state48, box48⟩

end ABCFlow.Leg8Tangent.Q2
