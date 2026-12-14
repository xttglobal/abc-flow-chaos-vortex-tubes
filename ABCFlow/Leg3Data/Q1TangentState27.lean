/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2196455 : ℚ) / 1152921504606846976, (1098237 : ℚ) / 576460752303423488⟩, ⟨(-1658367 : ℚ) / 1152921504606846976, (1658365 : ℚ) / 1152921504606846976⟩, ⟨(-344927 : ℚ) / 1152921504606846976, (172463 : ℚ) / 576460752303423488⟩], ![⟨(-545865605 : ℚ) / 1152921504606846976, (272932807 : ℚ) / 576460752303423488⟩, ⟨(-202856095 : ℚ) / 576460752303423488, (202856099 : ℚ) / 576460752303423488⟩, ⟨(-70705251 : ℚ) / 1152921504606846976, (35352625 : ℚ) / 576460752303423488⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state27, box27⟩

end ABCFlow.Leg3Tangent.Q1
