/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-293546020517 : ℚ) / 72057594037927936, (587092041021 : ℚ) / 144115188075855872⟩, ⟨(-21337462297 : ℚ) / 36028797018963968, (341399396761 : ℚ) / 576460752303423488⟩, ⟨(-6040582699 : ℚ) / 36028797018963968, (96649323189 : ℚ) / 576460752303423488⟩], ![⟨(-1034593266321 : ℚ) / 36028797018963968, (33106984520947 : ℚ) / 1152921504606846976⟩, ⟨(-1179578930741 : ℚ) / 288230376151711744, (2359157861469 : ℚ) / 576460752303423488⟩, ⟨(-1314398274771 : ℚ) / 1152921504606846976, (1314398274755 : ℚ) / 1152921504606846976⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state126, box126⟩

end ABCFlow.Leg2Tangent.Q3
