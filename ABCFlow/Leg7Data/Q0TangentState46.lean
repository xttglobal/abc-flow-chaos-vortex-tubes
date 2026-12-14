/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-190144201 : ℚ) / 1152921504606846976, (95071919 : ℚ) / 576460752303423488⟩, ⟨(-40393097 : ℚ) / 1152921504606846976, (40393067 : ℚ) / 1152921504606846976⟩, ⟨(-30941015 : ℚ) / 1152921504606846976, (30941017 : ℚ) / 1152921504606846976⟩], ![⟨(-2404546371 : ℚ) / 144115188075855872, (19236370983 : ℚ) / 1152921504606846976⟩, ⟨(-900577967 : ℚ) / 576460752303423488, (56286123 : ℚ) / 36028797018963968⟩, ⟨(-53254499 : ℚ) / 72057594037927936, (53254499 : ℚ) / 72057594037927936⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state46, box46⟩

end ABCFlow.Leg7Tangent.Q0
