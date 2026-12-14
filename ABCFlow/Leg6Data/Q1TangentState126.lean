/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-723956691535 : ℚ) / 1152921504606846976, (90494587053 : ℚ) / 144115188075855872⟩, ⟨(-56311326857 : ℚ) / 1152921504606846976, (56311326989 : ℚ) / 1152921504606846976⟩, ⟨(-4651590633 : ℚ) / 144115188075855872, (37212725065 : ℚ) / 1152921504606846976⟩], ![⟨(-11356492767243 : ℚ) / 1152921504606846976, (709780797651 : ℚ) / 72057594037927936⟩, ⟨(-62751868843 : ℚ) / 144115188075855872, (251007475329 : ℚ) / 576460752303423488⟩, ⟨(-238166888013 : ℚ) / 1152921504606846976, (59541722003 : ℚ) / 288230376151711744⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state126, box126⟩

end ABCFlow.Leg6Tangent.Q1
