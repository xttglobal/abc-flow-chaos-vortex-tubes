/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-4389 : ℚ) / 144115188075855872, (35113 : ℚ) / 1152921504606846976⟩, ⟨(-29243 : ℚ) / 1152921504606846976, (29245 : ℚ) / 1152921504606846976⟩, ⟨(-55 : ℚ) / 2251799813685248, (28159 : ℚ) / 1152921504606846976⟩], ![⟨(-7431577 : ℚ) / 1152921504606846976, (1857895 : ℚ) / 288230376151711744⟩, ⟨(-388569 : ℚ) / 72057594037927936, (3108553 : ℚ) / 576460752303423488⟩, ⟨(-748881 : ℚ) / 144115188075855872, (2995523 : ℚ) / 576460752303423488⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state4, box4⟩

end ABCFlow.Leg8Tangent.Q3
