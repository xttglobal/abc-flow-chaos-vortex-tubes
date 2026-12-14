/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State144
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box144 : Fin 2 → JetChecker.Box := ![![⟨(-535575713069 : ℚ) / 576460752303423488, (1071151429899 : ℚ) / 1152921504606846976⟩, ⟨(-255450052561 : ℚ) / 1152921504606846976, (63862513169 : ℚ) / 288230376151711744⟩, ⟨(-196435484557 : ℚ) / 1152921504606846976, (196435484551 : ℚ) / 1152921504606846976⟩], ![⟨(-5787202912583 : ℚ) / 576460752303423488, (5787202913721 : ℚ) / 576460752303423488⟩, ⟨(-1701962832447 : ℚ) / 1152921504606846976, (425490708129 : ℚ) / 288230376151711744⟩, ⟨(-1234898180385 : ℚ) / 1152921504606846976, (38590568137 : ℚ) / 36028797018963968⟩]]

def state144 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state144, box144⟩

end ABCFlow.Leg6Tangent.Q2
