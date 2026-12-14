/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-33025 : ℚ) / 288230376151711744, (66049 : ℚ) / 576460752303423488⟩, ⟨(-104409 : ℚ) / 1152921504606846976, (26103 : ℚ) / 288230376151711744⟩, ⟨(-75281 : ℚ) / 1152921504606846976, (75283 : ℚ) / 1152921504606846976⟩], ![⟨(-37939523 : ℚ) / 1152921504606846976, (9484881 : ℚ) / 288230376151711744⟩, ⟨(-1881593 : ℚ) / 72057594037927936, (7526371 : ℚ) / 288230376151711744⟩, ⟨(-10885921 : ℚ) / 576460752303423488, (10885919 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state11, box11⟩

end ABCFlow.Leg4Tangent.Q1
