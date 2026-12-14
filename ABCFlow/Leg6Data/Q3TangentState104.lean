/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-3809249951 : ℚ) / 72057594037927936, (30473999499 : ℚ) / 576460752303423488⟩, ⟨(-18587647169 : ℚ) / 576460752303423488, (9293823581 : ℚ) / 288230376151711744⟩, ⟨(-130303253 : ℚ) / 576460752303423488, (260606503 : ℚ) / 1152921504606846976⟩], ![⟨(-500499672249 : ℚ) / 576460752303423488, (1000999344469 : ℚ) / 1152921504606846976⟩, ⟨(-296660189799 : ℚ) / 576460752303423488, (296660189773 : ℚ) / 576460752303423488⟩, ⟨(-906887645 : ℚ) / 288230376151711744, (1813775289 : ℚ) / 576460752303423488⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state104, box104⟩

end ABCFlow.Leg6Tangent.Q3
