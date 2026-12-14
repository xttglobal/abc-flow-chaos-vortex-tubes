/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-189742225 : ℚ) / 1152921504606846976, (94871067 : ℚ) / 576460752303423488⟩, ⟨(-38702403 : ℚ) / 1152921504606846976, (19351197 : ℚ) / 576460752303423488⟩, ⟨(-31496449 : ℚ) / 1152921504606846976, (7874113 : ℚ) / 288230376151711744⟩], ![⟨(-21434294473 : ℚ) / 1152921504606846976, (5358573699 : ℚ) / 288230376151711744⟩, ⟨(-387133053 : ℚ) / 288230376151711744, (387133057 : ℚ) / 288230376151711744⟩, ⟨(-792760757 : ℚ) / 1152921504606846976, (792760759 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state47, box47⟩

end ABCFlow.Leg3Tangent.Q0
