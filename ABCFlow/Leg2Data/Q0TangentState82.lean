/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-29694869101 : ℚ) / 288230376151711744, (29694869029 : ℚ) / 288230376151711744⟩, ⟨(-24930200097 : ℚ) / 576460752303423488, (49860400185 : ℚ) / 1152921504606846976⟩, ⟨(-3683744901 : ℚ) / 72057594037927936, (58939918427 : ℚ) / 1152921504606846976⟩], ![⟨(-1050385562495 : ℚ) / 1152921504606846976, (1050385562689 : ℚ) / 1152921504606846976⟩, ⟨(-418032001667 : ℚ) / 1152921504606846976, (209016000825 : ℚ) / 576460752303423488⟩, ⟨(-493397320325 : ℚ) / 1152921504606846976, (123349330085 : ℚ) / 288230376151711744⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state82, box82⟩

end ABCFlow.Leg2Tangent.Q0
