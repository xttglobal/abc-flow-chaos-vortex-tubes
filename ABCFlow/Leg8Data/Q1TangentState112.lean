/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-443345595155 : ℚ) / 1152921504606846976, (443345595247 : ℚ) / 1152921504606846976⟩, ⟨(-552593464759 : ℚ) / 1152921504606846976, (552593464757 : ℚ) / 1152921504606846976⟩, ⟨(-229255561759 : ℚ) / 576460752303423488, (458511123529 : ℚ) / 1152921504606846976⟩], ![⟨(-2956015810441 : ℚ) / 1152921504606846976, (2956015811051 : ℚ) / 1152921504606846976⟩, ⟨(-3343871463825 : ℚ) / 1152921504606846976, (3343871463809 : ℚ) / 1152921504606846976⟩, ⟨(-2687214010225 : ℚ) / 1152921504606846976, (2687214010247 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state112, box112⟩

end ABCFlow.Leg8Tangent.Q1
