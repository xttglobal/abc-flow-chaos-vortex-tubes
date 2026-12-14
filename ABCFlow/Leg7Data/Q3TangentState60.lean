/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-363500729 : ℚ) / 72057594037927936, (1454002773 : ℚ) / 288230376151711744⟩, ⟨(-2898907615 : ℚ) / 1152921504606846976, (1449453807 : ℚ) / 576460752303423488⟩, ⟨(-673999131 : ℚ) / 288230376151711744, (673999131 : ℚ) / 288230376151711744⟩], ![⟨(-190699783657 : ℚ) / 1152921504606846976, (23837473211 : ℚ) / 144115188075855872⟩, ⟨(-28105113033 : ℚ) / 1152921504606846976, (14052556519 : ℚ) / 576460752303423488⟩, ⟨(-799423597 : ℚ) / 36028797018963968, (25581555105 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state60, box60⟩

end ABCFlow.Leg7Tangent.Q3
