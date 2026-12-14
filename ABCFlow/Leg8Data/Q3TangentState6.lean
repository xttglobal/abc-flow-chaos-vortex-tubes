/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-52839 : ℚ) / 1152921504606846976, (6605 : ℚ) / 144115188075855872⟩, ⟨(-10387 : ℚ) / 288230376151711744, (2597 : ℚ) / 72057594037927936⟩, ⟨(-44695 : ℚ) / 1152921504606846976, (44693 : ℚ) / 1152921504606846976⟩], ![⟨(-2841515 : ℚ) / 288230376151711744, (11366063 : ℚ) / 1152921504606846976⟩, ⟨(-561703 : ℚ) / 72057594037927936, (8987249 : ℚ) / 1152921504606846976⟩, ⟨(-9680037 : ℚ) / 1152921504606846976, (9680035 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state6, box6⟩

end ABCFlow.Leg8Tangent.Q3
