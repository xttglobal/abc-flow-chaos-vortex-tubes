/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-1368228018259 : ℚ) / 576460752303423488, (1368228017873 : ℚ) / 576460752303423488⟩, ⟨(-209359354035 : ℚ) / 288230376151711744, (418718708079 : ℚ) / 576460752303423488⟩, ⟨(-17442754057 : ℚ) / 72057594037927936, (139542032463 : ℚ) / 576460752303423488⟩], ![⟨(-19255240161603 : ℚ) / 1152921504606846976, (9627620080561 : ℚ) / 576460752303423488⟩, ⟨(-722099566209 : ℚ) / 144115188075855872, (5776796529663 : ℚ) / 1152921504606846976⟩, ⟨(-947332972239 : ℚ) / 576460752303423488, (59208310765 : ℚ) / 36028797018963968⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state122, box122⟩

end ABCFlow.Leg2Tangent.Q1
