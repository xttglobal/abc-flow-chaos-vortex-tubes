/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-111002105 : ℚ) / 1152921504606846976, (111002103 : ℚ) / 1152921504606846976⟩, ⟨(-72183483 : ℚ) / 1152921504606846976, (36091741 : ℚ) / 576460752303423488⟩, ⟨(-14096125 : ℚ) / 288230376151711744, (56384497 : ℚ) / 1152921504606846976⟩], ![⟨(-99772563 : ℚ) / 36028797018963968, (3192722007 : ℚ) / 1152921504606846976⟩, ⟨(-1069582313 : ℚ) / 576460752303423488, (534791153 : ℚ) / 288230376151711744⟩, ⟨(-1745166755 : ℚ) / 1152921504606846976, (872583375 : ℚ) / 576460752303423488⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state40, box40⟩

end ABCFlow.Leg6Tangent.Q0
