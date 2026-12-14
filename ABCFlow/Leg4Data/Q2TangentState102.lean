/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-365192897889 : ℚ) / 576460752303423488, (730385796025 : ℚ) / 1152921504606846976⟩, ⟨(-134350992093 : ℚ) / 1152921504606846976, (67175496045 : ℚ) / 576460752303423488⟩, ⟨(-37214272807 : ℚ) / 576460752303423488, (74428545615 : ℚ) / 1152921504606846976⟩], ![⟨(-6136585042713 : ℚ) / 1152921504606846976, (6136585043281 : ℚ) / 1152921504606846976⟩, ⟨(-493348740937 : ℚ) / 576460752303423488, (986697481885 : ℚ) / 1152921504606846976⟩, ⟨(-519451169481 : ℚ) / 1152921504606846976, (129862792369 : ℚ) / 288230376151711744⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state102, box102⟩

end ABCFlow.Leg4Tangent.Q2
