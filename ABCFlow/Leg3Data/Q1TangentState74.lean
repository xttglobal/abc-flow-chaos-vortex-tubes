/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-25217972547 : ℚ) / 1152921504606846976, (25217973075 : ℚ) / 1152921504606846976⟩, ⟨(-29165150607 : ℚ) / 1152921504606846976, (14582575303 : ℚ) / 576460752303423488⟩, ⟨(-24333912165 : ℚ) / 1152921504606846976, (12166956083 : ℚ) / 576460752303423488⟩], ![⟨(-134977007829 : ℚ) / 576460752303423488, (33744252025 : ℚ) / 144115188075855872⟩, ⟨(-262892125095 : ℚ) / 1152921504606846976, (131446062549 : ℚ) / 576460752303423488⟩, ⟨(-108983084639 : ℚ) / 576460752303423488, (217966169279 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state74, box74⟩

end ABCFlow.Leg3Tangent.Q1
