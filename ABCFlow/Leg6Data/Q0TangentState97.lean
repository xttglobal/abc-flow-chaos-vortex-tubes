/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-15299766207 : ℚ) / 1152921504606846976, (239058847 : ℚ) / 18014398509481984⟩, ⟨(-16828127315 : ℚ) / 1152921504606846976, (8414063747 : ℚ) / 576460752303423488⟩, ⟨(-285915873 : ℚ) / 1152921504606846976, (142957935 : ℚ) / 576460752303423488⟩], ![⟨(-132712165847 : ℚ) / 576460752303423488, (132712165813 : ℚ) / 576460752303423488⟩, ⟨(-268955696079 : ℚ) / 1152921504606846976, (67238924019 : ℚ) / 288230376151711744⟩, ⟨(-282539903 : ℚ) / 72057594037927936, (2260319223 : ℚ) / 576460752303423488⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state97, box97⟩

end ABCFlow.Leg6Tangent.Q0
