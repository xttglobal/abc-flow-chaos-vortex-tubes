/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-895539463 : ℚ) / 72057594037927936, (14328631799 : ℚ) / 1152921504606846976⟩, ⟨(-15164472639 : ℚ) / 1152921504606846976, (7582236323 : ℚ) / 576460752303423488⟩, ⟨(-12710594185 : ℚ) / 1152921504606846976, (1588824273 : ℚ) / 144115188075855872⟩], ![⟨(-13307133903 : ℚ) / 72057594037927936, (53228535765 : ℚ) / 288230376151711744⟩, ⟨(-113524772813 : ℚ) / 1152921504606846976, (113524772817 : ℚ) / 1152921504606846976⟩, ⟨(-23667042183 : ℚ) / 288230376151711744, (94668168735 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state66, box66⟩

end ABCFlow.Leg8Tangent.Q3
