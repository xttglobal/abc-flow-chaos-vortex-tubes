/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-57771 : ℚ) / 1152921504606846976, (14443 : ℚ) / 288230376151711744⟩, ⟨(-55053 : ℚ) / 1152921504606846976, (27525 : ℚ) / 576460752303423488⟩, ⟨(-47913 : ℚ) / 1152921504606846976, (47913 : ℚ) / 1152921504606846976⟩], ![⟨(-12978449 : ℚ) / 1152921504606846976, (6489223 : ℚ) / 576460752303423488⟩, ⟨(-3106461 : ℚ) / 288230376151711744, (12425845 : ℚ) / 1152921504606846976⟩, ⟨(-10830011 : ℚ) / 1152921504606846976, (2707503 : ℚ) / 288230376151711744⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state7, box7⟩

end ABCFlow.Leg7Tangent.Q0
