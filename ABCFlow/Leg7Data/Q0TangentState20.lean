/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-704659 : ℚ) / 1152921504606846976, (704667 : ℚ) / 1152921504606846976⟩, ⟨(-565007 : ℚ) / 1152921504606846976, (2207 : ℚ) / 4503599627370496⟩, ⟨(-15649 : ℚ) / 144115188075855872, (125193 : ℚ) / 1152921504606846976⟩], ![⟨(-79291009 : ℚ) / 576460752303423488, (39645503 : ℚ) / 288230376151711744⟩, ⟨(-127204465 : ℚ) / 1152921504606846976, (63602235 : ℚ) / 576460752303423488⟩, ⟨(-6811221 : ℚ) / 288230376151711744, (6811221 : ℚ) / 288230376151711744⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state20, box20⟩

end ABCFlow.Leg7Tangent.Q0
