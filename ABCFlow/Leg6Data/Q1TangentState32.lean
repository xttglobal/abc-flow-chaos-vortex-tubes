/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-2507739 : ℚ) / 72057594037927936, (40123801 : ℚ) / 1152921504606846976⟩, ⟨(-30705233 : ℚ) / 1152921504606846976, (30705221 : ℚ) / 1152921504606846976⟩, ⟨(-24023873 : ℚ) / 1152921504606846976, (12011937 : ℚ) / 576460752303423488⟩], ![⟨(-234957895 : ℚ) / 288230376151711744, (234957905 : ℚ) / 288230376151711744⟩, ⟨(-404282987 : ℚ) / 576460752303423488, (404283005 : ℚ) / 576460752303423488⟩, ⟨(-672857827 : ℚ) / 1152921504606846976, (336428913 : ℚ) / 576460752303423488⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state32, box32⟩

end ABCFlow.Leg6Tangent.Q1
