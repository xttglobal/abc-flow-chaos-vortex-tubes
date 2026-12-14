/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-15164016593 : ℚ) / 288230376151711744, (15164016699 : ℚ) / 288230376151711744⟩, ⟨(-574711889 : ℚ) / 18014398509481984, (9195390321 : ℚ) / 288230376151711744⟩, ⟨(-259039841 : ℚ) / 1152921504606846976, (129519921 : ℚ) / 576460752303423488⟩], ![⟨(-996250269629 : ℚ) / 1152921504606846976, (996250269533 : ℚ) / 1152921504606846976⟩, ⟨(-146729764177 : ℚ) / 288230376151711744, (9170610261 : ℚ) / 18014398509481984⟩, ⟨(-225140451 : ℚ) / 72057594037927936, (3602247215 : ℚ) / 1152921504606846976⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state104, box104⟩

end ABCFlow.Leg6Tangent.Q0
