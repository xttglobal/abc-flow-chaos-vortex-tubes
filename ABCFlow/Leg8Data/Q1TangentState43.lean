/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-24834627 : ℚ) / 288230376151711744, (49669263 : ℚ) / 576460752303423488⟩, ⟨(-22603871 : ℚ) / 1152921504606846976, (11301933 : ℚ) / 576460752303423488⟩, ⟨(-15228379 : ℚ) / 1152921504606846976, (15228379 : ℚ) / 1152921504606846976⟩], ![⟨(-688620495 : ℚ) / 72057594037927936, (11017928031 : ℚ) / 1152921504606846976⟩, ⟨(-164452361 : ℚ) / 144115188075855872, (1315618895 : ℚ) / 1152921504606846976⟩, ⟨(-260982123 : ℚ) / 576460752303423488, (130491061 : ℚ) / 288230376151711744⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state43, box43⟩

end ABCFlow.Leg8Tangent.Q1
