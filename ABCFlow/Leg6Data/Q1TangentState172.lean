/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State172
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box172 : Fin 2 → JetChecker.Box := ![![⟨(-824720561167 : ℚ) / 576460752303423488, (1649441124859 : ℚ) / 1152921504606846976⟩, ⟨(-1266777566321 : ℚ) / 1152921504606846976, (633388783203 : ℚ) / 576460752303423488⟩, ⟨(-1394041548893 : ℚ) / 1152921504606846976, (1394041548913 : ℚ) / 1152921504606846976⟩], ![⟨(-14059775975315 : ℚ) / 1152921504606846976, (7029887986353 : ℚ) / 576460752303423488⟩, ⟨(-3330958310913 : ℚ) / 576460752303423488, (3330958310887 : ℚ) / 576460752303423488⟩, ⟨(-3428141596723 : ℚ) / 576460752303423488, (3428141596713 : ℚ) / 576460752303423488⟩]]

def state172 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state172, box172⟩

end ABCFlow.Leg6Tangent.Q1
