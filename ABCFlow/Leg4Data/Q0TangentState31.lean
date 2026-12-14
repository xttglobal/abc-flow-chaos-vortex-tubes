/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-4648189 : ℚ) / 1152921504606846976, (4648173 : ℚ) / 1152921504606846976⟩, ⟨(-1510067 : ℚ) / 576460752303423488, (3020113 : ℚ) / 1152921504606846976⟩, ⟨(-803535 : ℚ) / 1152921504606846976, (803533 : ℚ) / 1152921504606846976⟩], ![⟨(-1108508149 : ℚ) / 1152921504606846976, (1108508143 : ℚ) / 1152921504606846976⟩, ⟨(-670775725 : ℚ) / 1152921504606846976, (335387857 : ℚ) / 576460752303423488⟩, ⟨(-65158233 : ℚ) / 576460752303423488, (65158233 : ℚ) / 576460752303423488⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state31, box31⟩

end ABCFlow.Leg4Tangent.Q0
