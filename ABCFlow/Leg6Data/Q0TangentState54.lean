/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-25643243 : ℚ) / 36028797018963968, (820583739 : ℚ) / 1152921504606846976⟩, ⟨(-68958661 : ℚ) / 1152921504606846976, (68958663 : ℚ) / 1152921504606846976⟩, ⟨(-102593143 : ℚ) / 1152921504606846976, (102593135 : ℚ) / 1152921504606846976⟩], ![⟨(-24861210159 : ℚ) / 1152921504606846976, (12430605057 : ℚ) / 576460752303423488⟩, ⟨(-2079327785 : ℚ) / 1152921504606846976, (519831945 : ℚ) / 288230376151711744⟩, ⟨(-3150291825 : ℚ) / 1152921504606846976, (393786477 : ℚ) / 144115188075855872⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state54, box54⟩

end ABCFlow.Leg6Tangent.Q0
