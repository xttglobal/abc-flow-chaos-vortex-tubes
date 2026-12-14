/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-50720157 : ℚ) / 1152921504606846976, (50719921 : ℚ) / 1152921504606846976⟩, ⟨(-7692103 : ℚ) / 576460752303423488, (15384169 : ℚ) / 1152921504606846976⟩, ⟨(-7895217 : ℚ) / 1152921504606846976, (493451 : ℚ) / 72057594037927936⟩], ![⟨(-3401004411 : ℚ) / 576460752303423488, (425125553 : ℚ) / 72057594037927936⟩, ⟨(-179277411 : ℚ) / 144115188075855872, (1434219289 : ℚ) / 1152921504606846976⟩, ⟨(-56477533 : ℚ) / 144115188075855872, (56477533 : ℚ) / 144115188075855872⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state40, box40⟩

end ABCFlow.Leg7Tangent.Q1
