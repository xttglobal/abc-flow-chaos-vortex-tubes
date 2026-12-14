/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State132
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box132 : Fin 2 → JetChecker.Box := ![![⟨(-439550862695 : ℚ) / 1152921504606846976, (27471929139 : ℚ) / 72057594037927936⟩, ⟨(-125987718131 : ℚ) / 1152921504606846976, (125987718419 : ℚ) / 1152921504606846976⟩, ⟨(-78979341017 : ℚ) / 1152921504606846976, (78979341015 : ℚ) / 1152921504606846976⟩], ![⟨(-50352992327 : ℚ) / 9007199254740992, (6445183019965 : ℚ) / 1152921504606846976⟩, ⟨(-1016664185515 : ℚ) / 1152921504606846976, (1016664185673 : ℚ) / 1152921504606846976⟩, ⟨(-248729104279 : ℚ) / 576460752303423488, (497458208555 : ℚ) / 1152921504606846976⟩]]

def state132 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state132, box132⟩

end ABCFlow.Leg6Tangent.Q2
