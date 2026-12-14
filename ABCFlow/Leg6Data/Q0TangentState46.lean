/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-30392665 : ℚ) / 144115188075855872, (243141311 : ℚ) / 1152921504606846976⟩, ⟨(-52161661 : ℚ) / 1152921504606846976, (52161663 : ℚ) / 1152921504606846976⟩, ⟨(-123765877 : ℚ) / 1152921504606846976, (30941467 : ℚ) / 288230376151711744⟩], ![⟨(-7276540459 : ℚ) / 1152921504606846976, (7276540449 : ℚ) / 1152921504606846976⟩, ⟨(-785564545 : ℚ) / 576460752303423488, (785564541 : ℚ) / 576460752303423488⟩, ⟨(-120173865 : ℚ) / 36028797018963968, (3845563669 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state46, box46⟩

end ABCFlow.Leg6Tangent.Q0
