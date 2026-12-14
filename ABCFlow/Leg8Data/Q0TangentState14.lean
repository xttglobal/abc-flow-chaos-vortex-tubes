/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-326209 : ℚ) / 1152921504606846976, (5097 : ℚ) / 18014398509481984⟩, ⟨(-227177 : ℚ) / 1152921504606846976, (227175 : ℚ) / 1152921504606846976⟩, ⟨(-114947 : ℚ) / 1152921504606846976, (114945 : ℚ) / 1152921504606846976⟩], ![⟨(-71965099 : ℚ) / 1152921504606846976, (71965105 : ℚ) / 1152921504606846976⟩, ⟨(-50249379 : ℚ) / 1152921504606846976, (25124691 : ℚ) / 576460752303423488⟩, ⟨(-25480141 : ℚ) / 1152921504606846976, (1592509 : ℚ) / 72057594037927936⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state14, box14⟩

end ABCFlow.Leg8Tangent.Q0
