/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State185
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box185 : Fin 2 → JetChecker.Box := ![![⟨(-7668545491323 : ℚ) / 576460752303423488, (15337090986223 : ℚ) / 1152921504606846976⟩, ⟨(-2763103171295 : ℚ) / 1152921504606846976, (2763103171311 : ℚ) / 1152921504606846976⟩, ⟨(-29298523727 : ℚ) / 18014398509481984, (937552759279 : ℚ) / 576460752303423488⟩], ![⟨(-83775580525781 : ℚ) / 1152921504606846976, (10471947565645 : ℚ) / 144115188075855872⟩, ⟨(-13752658777203 : ℚ) / 1152921504606846976, (6876329388601 : ℚ) / 576460752303423488⟩, ⟨(-9183998099267 : ℚ) / 1152921504606846976, (143499970301 : ℚ) / 18014398509481984⟩]]

def state185 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state185, box185⟩

end ABCFlow.Leg6Tangent.Q0
