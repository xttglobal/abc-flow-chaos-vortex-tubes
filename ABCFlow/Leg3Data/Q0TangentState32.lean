/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-6359191 : ℚ) / 1152921504606846976, (1589797 : ℚ) / 288230376151711744⟩, ⟨(-3737783 : ℚ) / 1152921504606846976, (1868885 : ℚ) / 576460752303423488⟩, ⟨(-1071773 : ℚ) / 1152921504606846976, (1071773 : ℚ) / 1152921504606846976⟩], ![⟨(-1381855007 : ℚ) / 1152921504606846976, (1381855033 : ℚ) / 1152921504606846976⟩, ⟨(-370335023 : ℚ) / 576460752303423488, (740670065 : ℚ) / 1152921504606846976⟩, ⟨(-150092223 : ℚ) / 1152921504606846976, (2345191 : ℚ) / 18014398509481984⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state32, box32⟩

end ABCFlow.Leg3Tangent.Q0
