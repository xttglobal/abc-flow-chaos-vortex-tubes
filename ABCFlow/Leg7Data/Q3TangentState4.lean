/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-33099 : ℚ) / 1152921504606846976, (8275 : ℚ) / 288230376151711744⟩, ⟨(-27783 : ℚ) / 1152921504606846976, (13891 : ℚ) / 576460752303423488⟩, ⟨(-13383 : ℚ) / 576460752303423488, (6691 : ℚ) / 288230376151711744⟩], ![⟨(-113951 : ℚ) / 18014398509481984, (3646433 : ℚ) / 576460752303423488⟩, ⟨(-6146299 : ℚ) / 1152921504606846976, (1536575 : ℚ) / 288230376151711744⟩, ⟨(-5924327 : ℚ) / 1152921504606846976, (740541 : ℚ) / 144115188075855872⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state4, box4⟩

end ABCFlow.Leg7Tangent.Q3
