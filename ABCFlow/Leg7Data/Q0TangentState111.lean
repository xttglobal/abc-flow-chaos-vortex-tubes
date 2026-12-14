/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-240138614907 : ℚ) / 576460752303423488, (480277228067 : ℚ) / 1152921504606846976⟩, ⟨(-480827987291 : ℚ) / 1152921504606846976, (480827987289 : ℚ) / 1152921504606846976⟩, ⟨(-221049792451 : ℚ) / 576460752303423488, (110524896221 : ℚ) / 288230376151711744⟩], ![⟨(-874137072885 : ℚ) / 288230376151711744, (54633567057 : ℚ) / 18014398509481984⟩, ⟨(-3113335353655 : ℚ) / 1152921504606846976, (3113335353635 : ℚ) / 1152921504606846976⟩, ⟨(-2730948218437 : ℚ) / 1152921504606846976, (2730948218469 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state111, box111⟩

end ABCFlow.Leg7Tangent.Q0
