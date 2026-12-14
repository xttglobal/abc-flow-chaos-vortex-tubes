/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-3170803 : ℚ) / 1152921504606846976, (3170795 : ℚ) / 1152921504606846976⟩, ⟨(-597315 : ℚ) / 288230376151711744, (2389227 : ℚ) / 1152921504606846976⟩, ⟨(-265155 : ℚ) / 576460752303423488, (265155 : ℚ) / 576460752303423488⟩], ![⟨(-329345493 : ℚ) / 576460752303423488, (329345491 : ℚ) / 576460752303423488⟩, ⟨(-60898851 : ℚ) / 144115188075855872, (487190815 : ℚ) / 1152921504606846976⟩, ⟨(-90723429 : ℚ) / 1152921504606846976, (90723429 : ℚ) / 1152921504606846976⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state28, box28⟩

end ABCFlow.Leg7Tangent.Q0
