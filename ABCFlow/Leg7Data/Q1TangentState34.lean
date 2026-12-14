/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-12228123 : ℚ) / 1152921504606846976, (12228037 : ℚ) / 1152921504606846976⟩, ⟨(-6527927 : ℚ) / 1152921504606846976, (6527885 : ℚ) / 1152921504606846976⟩, ⟨(-1053821 : ℚ) / 576460752303423488, (1053821 : ℚ) / 576460752303423488⟩], ![⟨(-1060690271 : ℚ) / 576460752303423488, (2121380551 : ℚ) / 1152921504606846976⟩, ⟨(-250803819 : ℚ) / 288230376151711744, (1003215279 : ℚ) / 1152921504606846976⟩, ⟨(-225957953 : ℚ) / 1152921504606846976, (3530593 : ℚ) / 18014398509481984⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state34, box34⟩

end ABCFlow.Leg7Tangent.Q1
