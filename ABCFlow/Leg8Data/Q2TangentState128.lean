/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-3347450434013 : ℚ) / 576460752303423488, (418431304153 : ℚ) / 72057594037927936⟩, ⟨(-865187811133 : ℚ) / 1152921504606846976, (865187811131 : ℚ) / 1152921504606846976⟩, ⟨(-238382260687 : ℚ) / 1152921504606846976, (59595565171 : ℚ) / 288230376151711744⟩], ![⟨(-40556979956147 : ℚ) / 1152921504606846976, (40556979955569 : ℚ) / 1152921504606846976⟩, ⟨(-2569998577853 : ℚ) / 576460752303423488, (1284999288925 : ℚ) / 288230376151711744⟩, ⟨(-696863982313 : ℚ) / 576460752303423488, (696863982311 : ℚ) / 576460752303423488⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state128, box128⟩

end ABCFlow.Leg8Tangent.Q2
