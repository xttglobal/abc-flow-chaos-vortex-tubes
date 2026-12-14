/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-4808404845 : ℚ) / 1152921504606846976, (4808404833 : ℚ) / 1152921504606846976⟩, ⟨(-1232992725 : ℚ) / 576460752303423488, (2465985451 : ℚ) / 1152921504606846976⟩, ⟨(-2578739211 : ℚ) / 1152921504606846976, (2578739211 : ℚ) / 1152921504606846976⟩], ![⟨(-163625301825 : ℚ) / 1152921504606846976, (163625300343 : ℚ) / 1152921504606846976⟩, ⟨(-25143759367 : ℚ) / 1152921504606846976, (25143759363 : ℚ) / 1152921504606846976⟩, ⟨(-12900804581 : ℚ) / 576460752303423488, (25801609161 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state60, box60⟩

end ABCFlow.Leg2Tangent.Q3
