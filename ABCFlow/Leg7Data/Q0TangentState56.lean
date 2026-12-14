/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-1039165135 : ℚ) / 576460752303423488, (1039164273 : ℚ) / 576460752303423488⟩, ⟨(-46685757 : ℚ) / 72057594037927936, (186743023 : ℚ) / 288230376151711744⟩, ⟨(-609870061 : ℚ) / 1152921504606846976, (609870061 : ℚ) / 1152921504606846976⟩], ![⟨(-104932619437 : ℚ) / 1152921504606846976, (104932619509 : ℚ) / 1152921504606846976⟩, ⟨(-34343449 : ℚ) / 4503599627370496, (8791922947 : ℚ) / 1152921504606846976⟩, ⟨(-102582151 : ℚ) / 18014398509481984, (6565257665 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state56, box56⟩

end ABCFlow.Leg7Tangent.Q0
