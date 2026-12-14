/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-763155581 : ℚ) / 576460752303423488, (381578239 : ℚ) / 288230376151711744⟩, ⟨(-538920775 : ℚ) / 1152921504606846976, (33682549 : ℚ) / 72057594037927936⟩, ⟨(-443801129 : ℚ) / 1152921504606846976, (443801129 : ℚ) / 1152921504606846976⟩], ![⟨(-24224156465 : ℚ) / 288230376151711744, (48448311783 : ℚ) / 576460752303423488⟩, ⟨(-3438451381 : ℚ) / 576460752303423488, (214903211 : ℚ) / 36028797018963968⟩, ⟨(-2602155263 : ℚ) / 576460752303423488, (5204310527 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state56, box56⟩

end ABCFlow.Leg4Tangent.Q1
