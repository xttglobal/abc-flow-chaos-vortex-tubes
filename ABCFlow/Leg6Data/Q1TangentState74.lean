/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-1153533737 : ℚ) / 576460752303423488, (2307067455 : ℚ) / 1152921504606846976⟩, ⟨(-786779555 : ℚ) / 1152921504606846976, (786779555 : ℚ) / 1152921504606846976⟩, ⟨(-791916105 : ℚ) / 1152921504606846976, (395958047 : ℚ) / 576460752303423488⟩], ![⟨(-58466001435 : ℚ) / 1152921504606846976, (29233000665 : ℚ) / 576460752303423488⟩, ⟨(-6289025843 : ℚ) / 576460752303423488, (6289025847 : ℚ) / 576460752303423488⟩, ⟨(-12687323719 : ℚ) / 1152921504606846976, (12687323727 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state74, box74⟩

end ABCFlow.Leg6Tangent.Q1
