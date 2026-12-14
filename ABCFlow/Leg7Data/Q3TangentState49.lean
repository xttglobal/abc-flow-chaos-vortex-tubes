/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-23235985 : ℚ) / 72057594037927936, (92943909 : ℚ) / 288230376151711744⟩, ⟨(-40058601 : ℚ) / 576460752303423488, (80117197 : ℚ) / 1152921504606846976⟩, ⟨(-8427121 : ℚ) / 144115188075855872, (67416971 : ℚ) / 1152921504606846976⟩], ![⟨(-32101913541 : ℚ) / 1152921504606846976, (4012739247 : ℚ) / 144115188075855872⟩, ⟨(-571651561 : ℚ) / 288230376151711744, (571651563 : ℚ) / 288230376151711744⟩, ⟨(-1295309189 : ℚ) / 1152921504606846976, (323827297 : ℚ) / 288230376151711744⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state49, box49⟩

end ABCFlow.Leg7Tangent.Q3
