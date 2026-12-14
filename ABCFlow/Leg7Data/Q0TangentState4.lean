/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-33103 : ℚ) / 1152921504606846976, (2069 : ℚ) / 72057594037927936⟩, ⟨(-3473 : ℚ) / 144115188075855872, (27783 : ℚ) / 1152921504606846976⟩, ⟨(-6691 : ℚ) / 288230376151711744, (26765 : ℚ) / 1152921504606846976⟩], ![⟨(-3647191 : ℚ) / 576460752303423488, (3647191 : ℚ) / 576460752303423488⟩, ⟨(-6146383 : ℚ) / 1152921504606846976, (6146385 : ℚ) / 1152921504606846976⟩, ⟨(-2962195 : ℚ) / 576460752303423488, (5924391 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state4, box4⟩

end ABCFlow.Leg7Tangent.Q0
