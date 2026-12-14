/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-317185 : ℚ) / 576460752303423488, (634369 : ℚ) / 1152921504606846976⟩, ⟨(-126975 : ℚ) / 288230376151711744, (253947 : ℚ) / 576460752303423488⟩, ⟨(-121071 : ℚ) / 1152921504606846976, (121071 : ℚ) / 1152921504606846976⟩], ![⟨(-138400067 : ℚ) / 1152921504606846976, (138400079 : ℚ) / 1152921504606846976⟩, ⟨(-6928677 : ℚ) / 72057594037927936, (110858823 : ℚ) / 1152921504606846976⟩, ⟨(-25692277 : ℚ) / 1152921504606846976, (3211535 : ℚ) / 144115188075855872⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state19, box19⟩

end ABCFlow.Leg8Tangent.Q2
