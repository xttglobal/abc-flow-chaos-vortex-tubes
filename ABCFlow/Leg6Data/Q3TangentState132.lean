/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State132
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box132 : Fin 2 → JetChecker.Box := ![![⟨(-27585215655 : ℚ) / 72057594037927936, (441363449489 : ℚ) / 1152921504606846976⟩, ⟨(-7892232925 : ℚ) / 72057594037927936, (63137863399 : ℚ) / 576460752303423488⟩, ⟨(-39584539651 : ℚ) / 576460752303423488, (79169079303 : ℚ) / 1152921504606846976⟩], ![⟨(-6473994470761 : ℚ) / 1152921504606846976, (1618498617627 : ℚ) / 288230376151711744⟩, ⟨(-1020054854431 : ℚ) / 1152921504606846976, (1020054854395 : ℚ) / 1152921504606846976⟩, ⟨(-249651816771 : ℚ) / 576460752303423488, (249651816769 : ℚ) / 576460752303423488⟩]]

def state132 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state132, box132⟩

end ABCFlow.Leg6Tangent.Q3
