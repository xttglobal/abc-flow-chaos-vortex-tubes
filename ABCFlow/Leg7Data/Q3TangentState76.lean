/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-55906936563 : ℚ) / 1152921504606846976, (55906936351 : ℚ) / 1152921504606846976⟩, ⟨(-53703413371 : ℚ) / 1152921504606846976, (26851706687 : ℚ) / 576460752303423488⟩, ⟨(-51204067591 : ℚ) / 1152921504606846976, (51204067589 : ℚ) / 1152921504606846976⟩], ![⟨(-481556536691 : ℚ) / 1152921504606846976, (481556537449 : ℚ) / 1152921504606846976⟩, ⟨(-206734774747 : ℚ) / 576460752303423488, (413469549503 : ℚ) / 1152921504606846976⟩, ⟨(-98012434517 : ℚ) / 288230376151711744, (392049738077 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state76, box76⟩

end ABCFlow.Leg7Tangent.Q3
