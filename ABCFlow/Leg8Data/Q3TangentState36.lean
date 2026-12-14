/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-20868759 : ℚ) / 1152921504606846976, (10434385 : ℚ) / 576460752303423488⟩, ⟨(-2052645 : ℚ) / 288230376151711744, (8210593 : ℚ) / 1152921504606846976⟩, ⟨(-811985 : ℚ) / 288230376151711744, (811985 : ℚ) / 288230376151711744⟩], ![⟨(-790207817 : ℚ) / 288230376151711744, (1580415645 : ℚ) / 576460752303423488⟩, ⟨(-1005381785 : ℚ) / 1152921504606846976, (502690897 : ℚ) / 576460752303423488⟩, ⟨(-252894401 : ℚ) / 1152921504606846976, (3951475 : ℚ) / 18014398509481984⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state36, box36⟩

end ABCFlow.Leg8Tangent.Q3
