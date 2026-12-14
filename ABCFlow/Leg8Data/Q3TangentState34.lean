/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-403859 : ℚ) / 36028797018963968, (12923495 : ℚ) / 1152921504606846976⟩, ⟨(-3113699 : ℚ) / 576460752303423488, (1556853 : ℚ) / 288230376151711744⟩, ⟨(-2088545 : ℚ) / 1152921504606846976, (2088545 : ℚ) / 1152921504606846976⟩], ![⟨(-1061993699 : ℚ) / 576460752303423488, (1061993707 : ℚ) / 576460752303423488⟩, ⟨(-887499351 : ℚ) / 1152921504606846976, (887499361 : ℚ) / 1152921504606846976⟩, ⟨(-199263887 : ℚ) / 1152921504606846976, (199263887 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state34, box34⟩

end ABCFlow.Leg8Tangent.Q3
