/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-2046637638075 : ℚ) / 576460752303423488, (4093275275743 : ℚ) / 1152921504606846976⟩, ⟨(-526054220943 : ℚ) / 576460752303423488, (1052108441869 : ℚ) / 1152921504606846976⟩, ⟨(-172928815111 : ℚ) / 576460752303423488, (345857630213 : ℚ) / 1152921504606846976⟩], ![⟨(-24738076651887 : ℚ) / 1152921504606846976, (24738076654335 : ℚ) / 1152921504606846976⟩, ⟨(-3118964279899 : ℚ) / 576460752303423488, (1559482139953 : ℚ) / 288230376151711744⟩, ⟨(-1009316297117 : ℚ) / 576460752303423488, (2018632594239 : ℚ) / 1152921504606846976⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state123, box123⟩

end ABCFlow.Leg8Tangent.Q0
