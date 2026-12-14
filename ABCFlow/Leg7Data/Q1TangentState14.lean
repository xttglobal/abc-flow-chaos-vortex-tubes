/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-155573 : ℚ) / 576460752303423488, (311143 : ℚ) / 1152921504606846976⟩, ⟨(-214421 : ℚ) / 1152921504606846976, (107207 : ℚ) / 576460752303423488⟩, ⟨(-27151 : ℚ) / 288230376151711744, (108601 : ℚ) / 1152921504606846976⟩], ![⟨(-70977195 : ℚ) / 1152921504606846976, (70977197 : ℚ) / 1152921504606846976⟩, ⟨(-49023343 : ℚ) / 1152921504606846976, (24511671 : ℚ) / 576460752303423488⟩, ⟨(-24880507 : ℚ) / 1152921504606846976, (12440253 : ℚ) / 576460752303423488⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state14, box14⟩

end ABCFlow.Leg7Tangent.Q1
