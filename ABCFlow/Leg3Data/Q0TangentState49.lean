/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-296749121 : ℚ) / 1152921504606846976, (148374497 : ℚ) / 576460752303423488⟩, ⟨(-15891217 : ℚ) / 288230376151711744, (63564859 : ℚ) / 1152921504606846976⟩, ⟨(-54329929 : ℚ) / 1152921504606846976, (54329931 : ℚ) / 1152921504606846976⟩], ![⟨(-30044808647 : ℚ) / 1152921504606846976, (234725071 : ℚ) / 9007199254740992⟩, ⟨(-926410233 : ℚ) / 576460752303423488, (1852820481 : ℚ) / 1152921504606846976⟩, ⟨(-1078347733 : ℚ) / 1152921504606846976, (1078347735 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state49, box49⟩

end ABCFlow.Leg3Tangent.Q0
