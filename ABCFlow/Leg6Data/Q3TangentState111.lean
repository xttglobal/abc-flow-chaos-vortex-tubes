/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-200087656459 : ℚ) / 1152921504606846976, (200087655905 : ℚ) / 1152921504606846976⟩, ⟨(-29441303727 : ℚ) / 1152921504606846976, (7360325929 : ℚ) / 288230376151711744⟩, ⟨(-9957139 : ℚ) / 18014398509481984, (637256893 : ℚ) / 1152921504606846976⟩], ![⟨(-3255310749055 : ℚ) / 1152921504606846976, (1627655374457 : ℚ) / 576460752303423488⟩, ⟨(-116421987655 : ℚ) / 288230376151711744, (232843975289 : ℚ) / 576460752303423488⟩, ⟨(-189834239 : ℚ) / 36028797018963968, (6074695647 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state111, box111⟩

end ABCFlow.Leg6Tangent.Q3
