/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-167249 : ℚ) / 1152921504606846976, (167247 : ℚ) / 1152921504606846976⟩, ⟨(-124095 : ℚ) / 1152921504606846976, (62049 : ℚ) / 576460752303423488⟩, ⟨(-20669 : ℚ) / 288230376151711744, (41339 : ℚ) / 576460752303423488⟩], ![⟨(-24054285 : ℚ) / 576460752303423488, (24054285 : ℚ) / 576460752303423488⟩, ⟨(-35819301 : ℚ) / 1152921504606846976, (1119353 : ℚ) / 36028797018963968⟩, ⟨(-5983143 : ℚ) / 288230376151711744, (2991571 : ℚ) / 144115188075855872⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state12, box12⟩

end ABCFlow.Leg4Tangent.Q1
