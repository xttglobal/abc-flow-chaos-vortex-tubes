/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-1424719487489 : ℚ) / 1152921504606846976, (1424719487717 : ℚ) / 1152921504606846976⟩, ⟨(-1007968911687 : ℚ) / 1152921504606846976, (1007968911657 : ℚ) / 1152921504606846976⟩, ⟨(-107373456505 : ℚ) / 288230376151711744, (214746912995 : ℚ) / 576460752303423488⟩], ![⟨(-8785297781047 : ℚ) / 1152921504606846976, (4392648890667 : ℚ) / 576460752303423488⟩, ⟨(-6025719285425 : ℚ) / 1152921504606846976, (3012859642727 : ℚ) / 576460752303423488⟩, ⟨(-2523082295365 : ℚ) / 1152921504606846976, (2523082295385 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state117, box117⟩

end ABCFlow.Leg8Tangent.Q3
