/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-3231347 : ℚ) / 288230376151711744, (201959 : ℚ) / 18014398509481984⟩, ⟨(-6211797 : ℚ) / 1152921504606846976, (6211789 : ℚ) / 1152921504606846976⟩, ⟨(-2085559 : ℚ) / 1152921504606846976, (2085561 : ℚ) / 1152921504606846976⟩], ![⟨(-1061800359 : ℚ) / 576460752303423488, (1061800399 : ℚ) / 576460752303423488⟩, ⟨(-884478535 : ℚ) / 1152921504606846976, (884478559 : ℚ) / 1152921504606846976⟩, ⟨(-198601387 : ℚ) / 1152921504606846976, (198601387 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state34, box34⟩

end ABCFlow.Leg8Tangent.Q0
