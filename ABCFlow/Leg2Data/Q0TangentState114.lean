/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-31053011321 : ℚ) / 72057594037927936, (124212045217 : ℚ) / 288230376151711744⟩, ⟨(-8843288755 : ℚ) / 18014398509481984, (282985240159 : ℚ) / 576460752303423488⟩, ⟨(-357682761309 : ℚ) / 1152921504606846976, (357682761319 : ℚ) / 1152921504606846976⟩], ![⟨(-1841718235667 : ℚ) / 576460752303423488, (1841718235765 : ℚ) / 576460752303423488⟩, ⟨(-1965281980801 : ℚ) / 576460752303423488, (982640990399 : ℚ) / 288230376151711744⟩, ⟨(-2428017831297 : ℚ) / 1152921504606846976, (2428017831327 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state114, box114⟩

end ABCFlow.Leg2Tangent.Q0
