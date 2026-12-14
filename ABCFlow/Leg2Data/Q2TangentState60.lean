/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-1200005311 : ℚ) / 288230376151711744, (4800023157 : ℚ) / 1152921504606846976⟩, ⟨(-9612261 : ℚ) / 4503599627370496, (2460738817 : ℚ) / 1152921504606846976⟩, ⟨(-2575886933 : ℚ) / 1152921504606846976, (1287943467 : ℚ) / 576460752303423488⟩], ![⟨(-163339001973 : ℚ) / 1152921504606846976, (163339001885 : ℚ) / 1152921504606846976⟩, ⟨(-12530692737 : ℚ) / 576460752303423488, (25061385475 : ℚ) / 1152921504606846976⟩, ⟨(-12871236565 : ℚ) / 576460752303423488, (3217809141 : ℚ) / 144115188075855872⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state60, box60⟩

end ABCFlow.Leg2Tangent.Q2
