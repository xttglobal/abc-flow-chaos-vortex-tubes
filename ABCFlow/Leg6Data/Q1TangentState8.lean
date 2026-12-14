/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-81573 : ℚ) / 1152921504606846976, (81573 : ℚ) / 1152921504606846976⟩, ⟨(-45739 : ℚ) / 576460752303423488, (22869 : ℚ) / 288230376151711744⟩, ⟨(-677 : ℚ) / 18014398509481984, (43329 : ℚ) / 1152921504606846976⟩], ![⟨(-769901 : ℚ) / 1152921504606846976, (769897 : ℚ) / 1152921504606846976⟩, ⟨(-863611 : ℚ) / 1152921504606846976, (863615 : ℚ) / 1152921504606846976⟩, ⟨(-416441 : ℚ) / 1152921504606846976, (208221 : ℚ) / 576460752303423488⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state8, box8⟩

end ABCFlow.Leg6Tangent.Q1
