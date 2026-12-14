/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-104948019 : ℚ) / 576460752303423488, (104948019 : ℚ) / 576460752303423488⟩, ⟨(-14120295 : ℚ) / 288230376151711744, (14120293 : ℚ) / 288230376151711744⟩, ⟨(-110899129 : ℚ) / 1152921504606846976, (110899127 : ℚ) / 1152921504606846976⟩], ![⟨(-6251543409 : ℚ) / 1152921504606846976, (390721461 : ℚ) / 72057594037927936⟩, ⟨(-106102759 : ℚ) / 72057594037927936, (1697644171 : ℚ) / 1152921504606846976⟩, ⟨(-3444221681 : ℚ) / 1152921504606846976, (3444221685 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state45, box45⟩

end ABCFlow.Leg6Tangent.Q1
