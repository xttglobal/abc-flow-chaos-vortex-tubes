/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-105515107165 : ℚ) / 144115188075855872, (422060427193 : ℚ) / 576460752303423488⟩, ⟨(-103051321635 : ℚ) / 1152921504606846976, (12881415205 : ℚ) / 144115188075855872⟩, ⟨(-2339674967 : ℚ) / 36028797018963968, (18717399735 : ℚ) / 288230376151711744⟩], ![⟨(-6308091327613 : ℚ) / 1152921504606846976, (3154045663273 : ℚ) / 576460752303423488⟩, ⟨(-354384861067 : ℚ) / 576460752303423488, (708769722141 : ℚ) / 1152921504606846976⟩, ⟨(-502817953357 : ℚ) / 1152921504606846976, (502817953349 : ℚ) / 1152921504606846976⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state97, box97⟩

end ABCFlow.Leg8Tangent.Q2
