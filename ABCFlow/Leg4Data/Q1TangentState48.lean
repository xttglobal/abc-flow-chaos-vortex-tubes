/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-220335725 : ℚ) / 1152921504606846976, (220336241 : ℚ) / 1152921504606846976⟩, ⟨(-44033445 : ℚ) / 1152921504606846976, (44033463 : ℚ) / 1152921504606846976⟩, ⟨(-37212523 : ℚ) / 1152921504606846976, (9303131 : ℚ) / 288230376151711744⟩], ![⟨(-25261863827 : ℚ) / 1152921504606846976, (25261863165 : ℚ) / 1152921504606846976⟩, ⟨(-1604634519 : ℚ) / 1152921504606846976, (1604634501 : ℚ) / 1152921504606846976⟩, ⟨(-27124055 : ℚ) / 36028797018963968, (27124055 : ℚ) / 36028797018963968⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state48, box48⟩

end ABCFlow.Leg4Tangent.Q1
