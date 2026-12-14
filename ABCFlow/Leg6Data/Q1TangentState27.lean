/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-1209379 : ℚ) / 72057594037927936, (19350043 : ℚ) / 1152921504606846976⟩, ⟨(-2810877 : ℚ) / 288230376151711744, (2810875 : ℚ) / 288230376151711744⟩, ⟨(-7762637 : ℚ) / 1152921504606846976, (3881319 : ℚ) / 576460752303423488⟩], ![⟨(-327803637 : ℚ) / 1152921504606846976, (327803669 : ℚ) / 1152921504606846976⟩, ⟨(-206181297 : ℚ) / 1152921504606846976, (12886333 : ℚ) / 72057594037927936⟩, ⟨(-80983887 : ℚ) / 576460752303423488, (161967775 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state27, box27⟩

end ABCFlow.Leg6Tangent.Q1
