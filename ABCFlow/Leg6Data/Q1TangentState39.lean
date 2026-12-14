/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-767301 : ℚ) / 9007199254740992, (98214521 : ℚ) / 1152921504606846976⟩, ⟨(-35202071 : ℚ) / 576460752303423488, (70404129 : ℚ) / 1152921504606846976⟩, ⟨(-49628323 : ℚ) / 1152921504606846976, (49628323 : ℚ) / 1152921504606846976⟩], ![⟨(-2794383235 : ℚ) / 1152921504606846976, (1397191613 : ℚ) / 576460752303423488⟩, ⟨(-129704445 : ℚ) / 72057594037927936, (2075271165 : ℚ) / 1152921504606846976⟩, ⟨(-383247353 : ℚ) / 288230376151711744, (1532989413 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state39, box39⟩

end ABCFlow.Leg6Tangent.Q1
