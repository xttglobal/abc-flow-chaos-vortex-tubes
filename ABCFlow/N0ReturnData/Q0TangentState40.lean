/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-24106623 : ℚ) / 576460752303423488, (24106621 : ℚ) / 576460752303423488⟩, ⟨(-13172237 : ℚ) / 1152921504606846976, (13172235 : ℚ) / 1152921504606846976⟩, ⟨(-7215167 : ℚ) / 1152921504606846976, (112737 : ℚ) / 18014398509481984⟩], ![⟨(-6523021853 : ℚ) / 1152921504606846976, (3261510941 : ℚ) / 576460752303423488⟩, ⟨(-581151523 : ℚ) / 576460752303423488, (1162303053 : ℚ) / 1152921504606846976⟩, ⟨(-93953691 : ℚ) / 288230376151711744, (93953691 : ℚ) / 288230376151711744⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state40, box40⟩

end ABCFlow.N0ReturnTangent.Q0
