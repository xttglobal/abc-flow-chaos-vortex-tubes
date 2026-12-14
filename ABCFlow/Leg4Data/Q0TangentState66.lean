/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-2915754233 : ℚ) / 288230376151711744, (5831507583 : ℚ) / 576460752303423488⟩, ⟨(-11035788417 : ℚ) / 1152921504606846976, (5517894205 : ℚ) / 576460752303423488⟩, ⟨(-4823822681 : ℚ) / 576460752303423488, (9647645365 : ℚ) / 1152921504606846976⟩], ![⟨(-59120428381 : ℚ) / 288230376151711744, (118240856357 : ℚ) / 576460752303423488⟩, ⟨(-23670480399 : ℚ) / 288230376151711744, (94681921593 : ℚ) / 1152921504606846976⟩, ⟨(-41208520373 : ℚ) / 576460752303423488, (82417040741 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state66, box66⟩

end ABCFlow.Leg4Tangent.Q0
