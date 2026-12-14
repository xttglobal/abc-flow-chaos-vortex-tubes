/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-128161 : ℚ) / 1152921504606846976, (128163 : ℚ) / 1152921504606846976⟩, ⟨(-109261 : ℚ) / 1152921504606846976, (109255 : ℚ) / 1152921504606846976⟩, ⟨(-20519 : ℚ) / 288230376151711744, (82077 : ℚ) / 1152921504606846976⟩], ![⟨(-14547429 : ℚ) / 576460752303423488, (29094855 : ℚ) / 1152921504606846976⟩, ⟨(-24888007 : ℚ) / 1152921504606846976, (24888009 : ℚ) / 1152921504606846976⟩, ⟨(-2342187 : ℚ) / 144115188075855872, (18737497 : ℚ) / 1152921504606846976⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state10, box10⟩

end ABCFlow.Leg7Tangent.Q0
