/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State141
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box141 : Fin 2 → JetChecker.Box := ![![⟨(-689187241725 : ℚ) / 1152921504606846976, (689187244325 : ℚ) / 1152921504606846976⟩, ⟨(-182748550817 : ℚ) / 1152921504606846976, (182748550963 : ℚ) / 1152921504606846976⟩, ⟨(-210473258863 : ℚ) / 1152921504606846976, (210473258853 : ℚ) / 1152921504606846976⟩], ![⟨(-7672080325939 : ℚ) / 1152921504606846976, (3836040163755 : ℚ) / 576460752303423488⟩, ⟨(-316603053075 : ℚ) / 288230376151711744, (1266412212383 : ℚ) / 1152921504606846976⟩, ⟨(-1324169264283 : ℚ) / 1152921504606846976, (662084632141 : ℚ) / 576460752303423488⟩]]

def state141 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state141, box141⟩

end ABCFlow.Leg6Tangent.Q2
