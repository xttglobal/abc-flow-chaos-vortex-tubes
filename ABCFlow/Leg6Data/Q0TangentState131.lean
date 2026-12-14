/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State131
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box131 : Fin 2 → JetChecker.Box := ![![⟨(-467766310675 : ℚ) / 1152921504606846976, (467766313799 : ℚ) / 1152921504606846976⟩, ⟨(-27889229875 : ℚ) / 288230376151711744, (55778459857 : ℚ) / 576460752303423488⟩, ⟨(-35814798847 : ℚ) / 576460752303423488, (71629597697 : ℚ) / 1152921504606846976⟩], ![⟨(-109391278713 : ℚ) / 18014398509481984, (7001041837149 : ℚ) / 1152921504606846976⟩, ⟨(-113230368511 : ℚ) / 144115188075855872, (905842948085 : ℚ) / 1152921504606846976⟩, ⟨(-225195762113 : ℚ) / 576460752303423488, (3518683783 : ℚ) / 9007199254740992⟩]]

def state131 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state131, box131⟩

end ABCFlow.Leg6Tangent.Q0
