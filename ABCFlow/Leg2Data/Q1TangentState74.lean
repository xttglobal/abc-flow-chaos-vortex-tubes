/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-14135480451 : ℚ) / 576460752303423488, (28270960469 : ℚ) / 1152921504606846976⟩, ⟨(-32017980193 : ℚ) / 1152921504606846976, (4002247523 : ℚ) / 144115188075855872⟩, ⟨(-13543720183 : ℚ) / 576460752303423488, (13543720185 : ℚ) / 576460752303423488⟩], ![⟨(-140296469123 : ℚ) / 576460752303423488, (280592937939 : ℚ) / 1152921504606846976⟩, ⟨(-270467266527 : ℚ) / 1152921504606846976, (33808408315 : ℚ) / 144115188075855872⟩, ⟨(-227413835307 : ℚ) / 1152921504606846976, (113706917655 : ℚ) / 576460752303423488⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state74, box74⟩

end ABCFlow.Leg2Tangent.Q1
