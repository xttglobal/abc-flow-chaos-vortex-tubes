/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State160
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box160 : Fin 2 → JetChecker.Box := ![![⟨(-2057881681905 : ℚ) / 576460752303423488, (4115763372893 : ℚ) / 1152921504606846976⟩, ⟨(-216533576291 : ℚ) / 576460752303423488, (108266788159 : ℚ) / 288230376151711744⟩, ⟨(-135949433691 : ℚ) / 576460752303423488, (271898867389 : ℚ) / 1152921504606846976⟩], ![⟨(-20792882449247 : ℚ) / 576460752303423488, (20792882444543 : ℚ) / 576460752303423488⟩, ⟨(-2480733301977 : ℚ) / 1152921504606846976, (310091662743 : ℚ) / 144115188075855872⟩, ⟨(-1435731256439 : ℚ) / 1152921504606846976, (1435731256435 : ℚ) / 1152921504606846976⟩]]

def state160 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state160, box160⟩

end ABCFlow.Leg6Tangent.Q1
