/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-324023835593 : ℚ) / 1152921504606846976, (324023835967 : ℚ) / 1152921504606846976⟩, ⟨(-22387773149 : ℚ) / 288230376151711744, (89551092605 : ℚ) / 1152921504606846976⟩, ⟨(-30088631253 : ℚ) / 576460752303423488, (60177262503 : ℚ) / 1152921504606846976⟩], ![⟨(-2449689576453 : ℚ) / 1152921504606846976, (1224844788531 : ℚ) / 576460752303423488⟩, ⟨(-162116502467 : ℚ) / 288230376151711744, (648466009861 : ℚ) / 1152921504606846976⟩, ⟨(-217666935681 : ℚ) / 576460752303423488, (435333871369 : ℚ) / 1152921504606846976⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state87, box87⟩

end ABCFlow.Leg8Tangent.Q3
