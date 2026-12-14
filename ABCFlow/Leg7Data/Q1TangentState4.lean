/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-16553 : ℚ) / 576460752303423488, (2069 : ℚ) / 72057594037927936⟩, ⟨(-3473 : ℚ) / 144115188075855872, (3473 : ℚ) / 144115188075855872⟩, ⟨(-26765 : ℚ) / 1152921504606846976, (6691 : ℚ) / 288230376151711744⟩], ![⟨(-3646939 : ℚ) / 576460752303423488, (1823469 : ℚ) / 288230376151711744⟩, ⟨(-1536589 : ℚ) / 288230376151711744, (1536589 : ℚ) / 288230376151711744⟩, ⟨(-2962185 : ℚ) / 576460752303423488, (5924369 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state4, box4⟩

end ABCFlow.Leg7Tangent.Q1
