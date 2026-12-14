/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-85908283 : ℚ) / 1152921504606846976, (85908281 : ℚ) / 1152921504606846976⟩, ⟨(-2412269 : ℚ) / 144115188075855872, (9649077 : ℚ) / 576460752303423488⟩, ⟨(-13019691 : ℚ) / 1152921504606846976, (13019691 : ℚ) / 1152921504606846976⟩], ![⟨(-341516729 : ℚ) / 36028797018963968, (1366066899 : ℚ) / 144115188075855872⟩, ⟨(-319898359 : ℚ) / 288230376151711744, (639796713 : ℚ) / 576460752303423488⟩, ⟨(-505276597 : ℚ) / 1152921504606846976, (252638299 : ℚ) / 576460752303423488⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state43, box43⟩

end ABCFlow.Leg2Tangent.Q3
