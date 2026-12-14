/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-92821443 : ℚ) / 288230376151711744, (371285185 : ℚ) / 1152921504606846976⟩, ⟨(-80004717 : ℚ) / 1152921504606846976, (80004689 : ℚ) / 1152921504606846976⟩, ⟨(-67349547 : ℚ) / 1152921504606846976, (67349549 : ℚ) / 1152921504606846976⟩], ![⟨(-16024367399 : ℚ) / 576460752303423488, (16024367411 : ℚ) / 576460752303423488⟩, ⟨(-2275245123 : ℚ) / 1152921504606846976, (2275245125 : ℚ) / 1152921504606846976⟩, ⟨(-1289711397 : ℚ) / 1152921504606846976, (1289711397 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state49, box49⟩

end ABCFlow.Leg7Tangent.Q0
