/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-20146678507 : ℚ) / 72057594037927936, (80586714603 : ℚ) / 288230376151711744⟩, ⟨(-25348327205 : ℚ) / 1152921504606846976, (25348327411 : ℚ) / 1152921504606846976⟩, ⟨(-735341051 : ℚ) / 576460752303423488, (1470682101 : ℚ) / 1152921504606846976⟩], ![⟨(-2615069104935 : ℚ) / 576460752303423488, (1307534551897 : ℚ) / 288230376151711744⟩, ⟨(-391430001701 : ℚ) / 1152921504606846976, (391430001565 : ℚ) / 1152921504606846976⟩, ⟨(-11580407397 : ℚ) / 1152921504606846976, (11580407395 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state114, box114⟩

end ABCFlow.Leg6Tangent.Q1
