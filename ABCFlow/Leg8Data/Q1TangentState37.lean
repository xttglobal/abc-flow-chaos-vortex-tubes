/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-6577507 : ℚ) / 288230376151711744, (6577509 : ℚ) / 288230376151711744⟩, ⟨(-9390751 : ℚ) / 1152921504606846976, (4695373 : ℚ) / 576460752303423488⟩, ⟨(-4037623 : ℚ) / 1152921504606846976, (4037623 : ℚ) / 1152921504606846976⟩], ![⟨(-1908937253 : ℚ) / 576460752303423488, (954468637 : ℚ) / 288230376151711744⟩, ⟨(-1054754785 : ℚ) / 1152921504606846976, (1054754793 : ℚ) / 1152921504606846976⟩, ⟨(-281901187 : ℚ) / 1152921504606846976, (140950593 : ℚ) / 576460752303423488⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state37, box37⟩

end ABCFlow.Leg8Tangent.Q1
