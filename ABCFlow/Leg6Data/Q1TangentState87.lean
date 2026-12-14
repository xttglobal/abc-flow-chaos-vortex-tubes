/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-5548561327 : ℚ) / 1152921504606846976, (5548561313 : ℚ) / 1152921504606846976⟩, ⟨(-5633472223 : ℚ) / 1152921504606846976, (5633472271 : ℚ) / 1152921504606846976⟩, ⟨(-251158287 : ℚ) / 288230376151711744, (1004633137 : ℚ) / 1152921504606846976⟩], ![⟨(-51749124779 : ℚ) / 576460752303423488, (12937281183 : ℚ) / 144115188075855872⟩, ⟨(-5625295269 : ℚ) / 72057594037927936, (90004724273 : ℚ) / 1152921504606846976⟩, ⟨(-16086392459 : ℚ) / 1152921504606846976, (16086392471 : ℚ) / 1152921504606846976⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state87, box87⟩

end ABCFlow.Leg6Tangent.Q1
