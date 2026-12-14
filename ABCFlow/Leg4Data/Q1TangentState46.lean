/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-142163141 : ℚ) / 1152921504606846976, (35540879 : ℚ) / 288230376151711744⟩, ⟨(-28193801 : ℚ) / 1152921504606846976, (28193821 : ℚ) / 1152921504606846976⟩, ⟨(-22344967 : ℚ) / 1152921504606846976, (2793121 : ℚ) / 144115188075855872⟩], ![⟨(-18023752755 : ℚ) / 1152921504606846976, (9011876137 : ℚ) / 576460752303423488⟩, ⟨(-350695635 : ℚ) / 288230376151711744, (1402782521 : ℚ) / 1152921504606846976⟩, ⟨(-669344833 : ℚ) / 1152921504606846976, (669344833 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state46, box46⟩

end ABCFlow.Leg4Tangent.Q1
