/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-5920625 : ℚ) / 1152921504606846976, (5920601 : ℚ) / 1152921504606846976⟩, ⟨(-1013393 : ℚ) / 288230376151711744, (4053533 : ℚ) / 1152921504606846976⟩, ⟨(-265767 : ℚ) / 288230376151711744, (531533 : ℚ) / 576460752303423488⟩], ![⟨(-1140444101 : ℚ) / 1152921504606846976, (570222049 : ℚ) / 576460752303423488⟩, ⟨(-736789415 : ℚ) / 1152921504606846976, (736789423 : ℚ) / 1152921504606846976⟩, ⟨(-147244511 : ℚ) / 1152921504606846976, (147244511 : ℚ) / 1152921504606846976⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state31, box31⟩

end ABCFlow.Leg7Tangent.Q0
