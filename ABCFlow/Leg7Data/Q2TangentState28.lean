/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-3170801 : ℚ) / 1152921504606846976, (792705 : ℚ) / 288230376151711744⟩, ⟨(-597547 : ℚ) / 288230376151711744, (1195105 : ℚ) / 576460752303423488⟩, ⟨(-66329 : ℚ) / 144115188075855872, (530633 : ℚ) / 1152921504606846976⟩], ![⟨(-164700379 : ℚ) / 288230376151711744, (329400767 : ℚ) / 576460752303423488⟩, ⟨(-243757351 : ℚ) / 576460752303423488, (487514723 : ℚ) / 1152921504606846976⟩, ⟨(-90850697 : ℚ) / 1152921504606846976, (90850697 : ℚ) / 1152921504606846976⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state28, box28⟩

end ABCFlow.Leg7Tangent.Q2
