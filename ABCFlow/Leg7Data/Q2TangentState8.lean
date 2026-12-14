/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-71597 : ℚ) / 1152921504606846976, (71599 : ℚ) / 1152921504606846976⟩, ⟨(-35915 : ℚ) / 576460752303423488, (35915 : ℚ) / 576460752303423488⟩, ⟨(-25643 : ℚ) / 576460752303423488, (25643 : ℚ) / 576460752303423488⟩], ![⟨(-4038591 : ℚ) / 288230376151711744, (8077183 : ℚ) / 576460752303423488⟩, ⟨(-16276987 : ℚ) / 1152921504606846976, (8138495 : ℚ) / 576460752303423488⟩, ⟨(-11641913 : ℚ) / 1152921504606846976, (11641915 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state8, box8⟩

end ABCFlow.Leg7Tangent.Q2
