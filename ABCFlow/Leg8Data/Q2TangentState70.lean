/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-18267909733 : ℚ) / 1152921504606846976, (18267908909 : ℚ) / 1152921504606846976⟩, ⟨(-28642665681 : ℚ) / 1152921504606846976, (14321332835 : ℚ) / 576460752303423488⟩, ⟨(-11710161485 : ℚ) / 576460752303423488, (11710161483 : ℚ) / 576460752303423488⟩], ![⟨(-25038040781 : ℚ) / 144115188075855872, (50076081495 : ℚ) / 288230376151711744⟩, ⟨(-104877337937 : ℚ) / 576460752303423488, (209754675865 : ℚ) / 1152921504606846976⟩, ⟨(-85205339157 : ℚ) / 576460752303423488, (85205339155 : ℚ) / 576460752303423488⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state70, box70⟩

end ABCFlow.Leg8Tangent.Q2
