/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-306247 : ℚ) / 1152921504606846976, (306243 : ℚ) / 1152921504606846976⟩, ⟨(-235029 : ℚ) / 576460752303423488, (235033 : ℚ) / 576460752303423488⟩, ⟨(-68341 : ℚ) / 576460752303423488, (136681 : ℚ) / 1152921504606846976⟩], ![⟨(-3083295 : ℚ) / 1152921504606846976, (3083297 : ℚ) / 1152921504606846976⟩, ⟨(-2346695 : ℚ) / 576460752303423488, (293337 : ℚ) / 72057594037927936⟩, ⟨(-180359 : ℚ) / 144115188075855872, (180359 : ℚ) / 144115188075855872⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state14, box14⟩

end ABCFlow.Leg6Tangent.Q3
