/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-82459 : ℚ) / 1152921504606846976, (82461 : ℚ) / 1152921504606846976⟩, ⟨(-76493 : ℚ) / 1152921504606846976, (19123 : ℚ) / 288230376151711744⟩, ⟨(-56115 : ℚ) / 1152921504606846976, (28057 : ℚ) / 576460752303423488⟩], ![⟨(-22157695 : ℚ) / 1152921504606846976, (22157695 : ℚ) / 1152921504606846976⟩, ⟨(-20655477 : ℚ) / 1152921504606846976, (10327737 : ℚ) / 576460752303423488⟩, ⟨(-15189249 : ℚ) / 1152921504606846976, (59333 : ℚ) / 4503599627370496⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state9, box9⟩

end ABCFlow.Leg3Tangent.Q2
