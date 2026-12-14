/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-769217681 : ℚ) / 1152921504606846976, (384608925 : ℚ) / 576460752303423488⟩, ⟨(-205077291 : ℚ) / 1152921504606846976, (205077299 : ℚ) / 1152921504606846976⟩, ⟨(-89558205 : ℚ) / 576460752303423488, (22389551 : ℚ) / 144115188075855872⟩], ![⟨(-50829633563 : ℚ) / 1152921504606846976, (12707408457 : ℚ) / 288230376151711744⟩, ⟨(-1578999911 : ℚ) / 576460752303423488, (3157999829 : ℚ) / 1152921504606846976⟩, ⟨(-1107312583 : ℚ) / 576460752303423488, (2214625167 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state52, box52⟩

end ABCFlow.Leg8Tangent.Q3
