/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-1937579309 : ℚ) / 1152921504606846976, (484394821 : ℚ) / 288230376151711744⟩, ⟨(-10237905 : ℚ) / 144115188075855872, (81903237 : ℚ) / 1152921504606846976⟩, ⟨(-42576133 : ℚ) / 576460752303423488, (42576131 : ℚ) / 576460752303423488⟩], ![⟨(-58187047383 : ℚ) / 1152921504606846976, (7273380907 : ℚ) / 144115188075855872⟩, ⟨(-2138346595 : ℚ) / 1152921504606846976, (1069173301 : ℚ) / 576460752303423488⟩, ⟨(-1121178035 : ℚ) / 576460752303423488, (1121178037 : ℚ) / 576460752303423488⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state60, box60⟩

end ABCFlow.Leg6Tangent.Q1
