/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-117205 : ℚ) / 1152921504606846976, (117209 : ℚ) / 1152921504606846976⟩, ⟨(-100193 : ℚ) / 1152921504606846976, (100191 : ℚ) / 1152921504606846976⟩, ⟨(-4669 : ℚ) / 72057594037927936, (74703 : ℚ) / 1152921504606846976⟩], ![⟨(-919541 : ℚ) / 36028797018963968, (14712657 : ℚ) / 576460752303423488⟩, ⟨(-25265711 : ℚ) / 1152921504606846976, (1579107 : ℚ) / 72057594037927936⟩, ⟨(-9445439 : ℚ) / 576460752303423488, (18890877 : ℚ) / 1152921504606846976⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state10, box10⟩

end ABCFlow.Leg2Tangent.Q0
