/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-191707 : ℚ) / 1152921504606846976, (5991 : ℚ) / 36028797018963968⟩, ⟨(-4447 : ℚ) / 36028797018963968, (71151 : ℚ) / 576460752303423488⟩, ⟨(-94833 : ℚ) / 1152921504606846976, (94831 : ℚ) / 1152921504606846976⟩], ![⟨(-24168525 : ℚ) / 576460752303423488, (48337051 : ℚ) / 1152921504606846976⟩, ⟨(-2250409 : ℚ) / 72057594037927936, (2250409 : ℚ) / 72057594037927936⟩, ⟨(-6016413 : ℚ) / 288230376151711744, (24065653 : ℚ) / 1152921504606846976⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state12, box12⟩

end ABCFlow.Leg2Tangent.Q0
