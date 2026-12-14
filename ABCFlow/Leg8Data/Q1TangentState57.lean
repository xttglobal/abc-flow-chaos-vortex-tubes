/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-1407541901 : ℚ) / 576460752303423488, (2815083937 : ℚ) / 1152921504606846976⟩, ⟨(-1226112473 : ℚ) / 1152921504606846976, (1226112471 : ℚ) / 1152921504606846976⟩, ⟨(-1027017469 : ℚ) / 1152921504606846976, (1027017471 : ℚ) / 1152921504606846976⟩], ![⟨(-7161463331 : ℚ) / 72057594037927936, (114583414217 : ℚ) / 1152921504606846976⟩, ⟨(-12103835017 : ℚ) / 1152921504606846976, (12103835021 : ℚ) / 1152921504606846976⟩, ⟨(-9676965775 : ℚ) / 1152921504606846976, (9676965777 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state57, box57⟩

end ABCFlow.Leg8Tangent.Q1
