/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-4518900005 : ℚ) / 144115188075855872, (18075599435 : ℚ) / 576460752303423488⟩, ⟨(-24468744339 : ℚ) / 576460752303423488, (24468744327 : ℚ) / 576460752303423488⟩, ⟨(-37267729515 : ℚ) / 1152921504606846976, (37267729513 : ℚ) / 1152921504606846976⟩], ![⟨(-168088822535 : ℚ) / 576460752303423488, (5252775705 : ℚ) / 18014398509481984⟩, ⟨(-187878648767 : ℚ) / 576460752303423488, (375757297543 : ℚ) / 1152921504606846976⟩, ⟨(-284381461563 : ℚ) / 1152921504606846976, (284381461569 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state74, box74⟩

end ABCFlow.Leg7Tangent.Q0
