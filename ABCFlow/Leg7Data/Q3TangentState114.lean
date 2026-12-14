/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-646492749311 : ℚ) / 1152921504606846976, (161623187255 : ℚ) / 288230376151711744⟩, ⟨(-802091509917 : ℚ) / 1152921504606846976, (802091509929 : ℚ) / 1152921504606846976⟩, ⟨(-160411721979 : ℚ) / 288230376151711744, (641646887921 : ℚ) / 1152921504606846976⟩], ![⟨(-69801416835 : ℚ) / 18014398509481984, (4467290678453 : ℚ) / 1152921504606846976⟩, ⟨(-2559881168597 : ℚ) / 576460752303423488, (5119762337203 : ℚ) / 1152921504606846976⟩, ⟨(-3983714383897 : ℚ) / 1152921504606846976, (3983714383955 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state114, box114⟩

end ABCFlow.Leg7Tangent.Q3
