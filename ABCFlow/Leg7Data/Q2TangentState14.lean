/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-311147 : ℚ) / 1152921504606846976, (155575 : ℚ) / 576460752303423488⟩, ⟨(-214399 : ℚ) / 1152921504606846976, (214403 : ℚ) / 1152921504606846976⟩, ⟨(-54297 : ℚ) / 576460752303423488, (54299 : ℚ) / 576460752303423488⟩], ![⟨(-70975029 : ℚ) / 1152921504606846976, (8871879 : ℚ) / 144115188075855872⟩, ⟨(-3063575 : ℚ) / 72057594037927936, (49017205 : ℚ) / 1152921504606846976⟩, ⟨(-6219439 : ℚ) / 288230376151711744, (24877757 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state14, box14⟩

end ABCFlow.Leg7Tangent.Q2
