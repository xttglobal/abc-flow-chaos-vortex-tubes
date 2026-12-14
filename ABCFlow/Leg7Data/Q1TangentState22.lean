/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-982575 : ℚ) / 1152921504606846976, (245641 : ℚ) / 288230376151711744⟩, ⟨(-396375 : ℚ) / 576460752303423488, (792731 : ℚ) / 1152921504606846976⟩, ⟨(-79813 : ℚ) / 576460752303423488, (159625 : ℚ) / 1152921504606846976⟩], ![⟨(-54722229 : ℚ) / 288230376151711744, (54722229 : ℚ) / 288230376151711744⟩, ⟨(-176752727 : ℚ) / 1152921504606846976, (88376363 : ℚ) / 576460752303423488⟩, ⟨(-33747237 : ℚ) / 1152921504606846976, (16873617 : ℚ) / 576460752303423488⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state22, box22⟩

end ABCFlow.Leg7Tangent.Q1
