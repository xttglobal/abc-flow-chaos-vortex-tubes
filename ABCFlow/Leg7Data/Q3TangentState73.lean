/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-30140759907 : ℚ) / 1152921504606846976, (30140759637 : ℚ) / 1152921504606846976⟩, ⟨(-22908090765 : ℚ) / 576460752303423488, (11454045383 : ℚ) / 288230376151711744⟩, ⟨(-17638091687 : ℚ) / 576460752303423488, (8819045843 : ℚ) / 288230376151711744⟩], ![⟨(-9311659521 : ℚ) / 36028797018963968, (148986552815 : ℚ) / 576460752303423488⟩, ⟨(-353580318433 : ℚ) / 1152921504606846976, (353580318443 : ℚ) / 1152921504606846976⟩, ⟨(-135265037209 : ℚ) / 576460752303423488, (33816259303 : ℚ) / 144115188075855872⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state73, box73⟩

end ABCFlow.Leg7Tangent.Q3
