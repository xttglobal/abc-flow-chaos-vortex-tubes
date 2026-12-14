/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-1658613 : ℚ) / 576460752303423488, (3317217 : ℚ) / 1152921504606846976⟩, ⟨(-609849 : ℚ) / 288230376151711744, (2439383 : ℚ) / 1152921504606846976⟩, ⟨(-534879 : ℚ) / 1152921504606846976, (16715 : ℚ) / 36028797018963968⟩], ![⟨(-164441017 : ℚ) / 288230376151711744, (657764075 : ℚ) / 1152921504606846976⟩, ⟨(-471892759 : ℚ) / 1152921504606846976, (117973185 : ℚ) / 288230376151711744⟩, ⟨(-10503983 : ℚ) / 144115188075855872, (42015933 : ℚ) / 576460752303423488⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state28, box28⟩

end ABCFlow.Leg8Tangent.Q2
