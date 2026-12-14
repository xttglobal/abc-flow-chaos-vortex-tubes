/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State150
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box150 : Fin 2 → JetChecker.Box := ![![⟨(-1158922248291 : ℚ) / 576460752303423488, (1158922251007 : ℚ) / 576460752303423488⟩, ⟨(-281304511139 : ℚ) / 1152921504606846976, (281304511207 : ℚ) / 1152921504606846976⟩, ⟨(-66541272497 : ℚ) / 576460752303423488, (133082545003 : ℚ) / 1152921504606846976⟩], ![⟨(-24134184108719 : ℚ) / 1152921504606846976, (12067092051545 : ℚ) / 576460752303423488⟩, ⟨(-906636149913 : ℚ) / 576460752303423488, (1813272299781 : ℚ) / 1152921504606846976⟩, ⟨(-102686998719 : ℚ) / 144115188075855872, (410747994873 : ℚ) / 576460752303423488⟩]]

def state150 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state150, box150⟩

end ABCFlow.Leg6Tangent.Q1
