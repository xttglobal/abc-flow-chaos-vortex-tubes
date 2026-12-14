/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State167
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box167 : Fin 2 → JetChecker.Box := ![![⟨(-34300188571 : ℚ) / 18014398509481984, (1097606033317 : ℚ) / 576460752303423488⟩, ⟨(-1090397888605 : ℚ) / 1152921504606846976, (1090397888617 : ℚ) / 1152921504606846976⟩, ⟨(-129598460291 : ℚ) / 288230376151711744, (518393841169 : ℚ) / 1152921504606846976⟩], ![⟨(-10623837367945 : ℚ) / 576460752303423488, (21247674735461 : ℚ) / 1152921504606846976⟩, ⟨(-2923445905897 : ℚ) / 576460752303423488, (91357684559 : ℚ) / 18014398509481984⟩, ⟨(-642042021241 : ℚ) / 288230376151711744, (1284084042481 : ℚ) / 576460752303423488⟩]]

def state167 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state167, box167⟩

end ABCFlow.Leg6Tangent.Q3
