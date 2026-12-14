/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-2064419 : ℚ) / 1152921504606846976, (2064417 : ℚ) / 1152921504606846976⟩, ⟨(-136185 : ℚ) / 72057594037927936, (2178959 : ℚ) / 1152921504606846976⟩, ⟨(-682645 : ℚ) / 1152921504606846976, (682645 : ℚ) / 1152921504606846976⟩], ![⟨(-24559229 : ℚ) / 1152921504606846976, (6139805 : ℚ) / 288230376151711744⟩, ⟨(-25632323 : ℚ) / 1152921504606846976, (3204039 : ℚ) / 144115188075855872⟩, ⟨(-4542347 : ℚ) / 576460752303423488, (9084693 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state20, box20⟩

end ABCFlow.Leg6Tangent.Q0
