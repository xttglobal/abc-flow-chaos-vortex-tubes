/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-330229 : ℚ) / 1152921504606846976, (82557 : ℚ) / 288230376151711744⟩, ⟨(-59471 : ℚ) / 288230376151711744, (237891 : ℚ) / 1152921504606846976⟩, ⟨(-21413 : ℚ) / 288230376151711744, (85655 : ℚ) / 1152921504606846976⟩], ![⟨(-94975437 : ℚ) / 1152921504606846976, (94975437 : ℚ) / 1152921504606846976⟩, ⟨(-68503137 : ℚ) / 1152921504606846976, (34251565 : ℚ) / 576460752303423488⟩, ⟨(-24577231 : ℚ) / 1152921504606846976, (6144307 : ℚ) / 288230376151711744⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state16, box16⟩

end ABCFlow.Leg4Tangent.Q1
