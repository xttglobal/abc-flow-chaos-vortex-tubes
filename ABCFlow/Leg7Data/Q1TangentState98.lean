/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-262222468479 : ℚ) / 288230376151711744, (1048889864383 : ℚ) / 1152921504606846976⟩, ⟨(-129467716811 : ℚ) / 1152921504606846976, (8091732301 : ℚ) / 72057594037927936⟩, ⟨(-46340958705 : ℚ) / 576460752303423488, (92681917405 : ℚ) / 1152921504606846976⟩], ![⟨(-2061471997197 : ℚ) / 288230376151711744, (8245887989819 : ℚ) / 1152921504606846976⟩, ⟨(-938622932535 : ℚ) / 1152921504606846976, (469311466265 : ℚ) / 576460752303423488⟩, ⟨(-655376353783 : ℚ) / 1152921504606846976, (655376353787 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state98, box98⟩

end ABCFlow.Leg7Tangent.Q1
