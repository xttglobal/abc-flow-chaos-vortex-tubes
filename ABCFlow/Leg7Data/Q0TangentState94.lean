/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-51755746425 : ℚ) / 72057594037927936, (828091938105 : ℚ) / 1152921504606846976⟩, ⟨(-28374675327 : ℚ) / 288230376151711744, (56749350653 : ℚ) / 576460752303423488⟩, ⟨(-69782480653 : ℚ) / 1152921504606846976, (69782480649 : ℚ) / 1152921504606846976⟩], ![⟨(-3270416563603 : ℚ) / 576460752303423488, (3270416563747 : ℚ) / 576460752303423488⟩, ⟨(-855724024825 : ℚ) / 1152921504606846976, (855724024809 : ℚ) / 1152921504606846976⟩, ⟨(-521635911627 : ℚ) / 1152921504606846976, (521635911637 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state94, box94⟩

end ABCFlow.Leg7Tangent.Q0
