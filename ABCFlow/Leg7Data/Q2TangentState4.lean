/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-33101 : ℚ) / 1152921504606846976, (16551 : ℚ) / 576460752303423488⟩, ⟨(-3473 : ℚ) / 144115188075855872, (3473 : ℚ) / 144115188075855872⟩, ⟨(-26765 : ℚ) / 1152921504606846976, (6691 : ℚ) / 288230376151711744⟩], ![⟨(-3646685 : ℚ) / 576460752303423488, (3646685 : ℚ) / 576460752303423488⟩, ⟨(-3073163 : ℚ) / 576460752303423488, (6146329 : ℚ) / 1152921504606846976⟩, ⟨(-5924345 : ℚ) / 1152921504606846976, (1481087 : ℚ) / 288230376151711744⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state4, box4⟩

end ABCFlow.Leg7Tangent.Q2
