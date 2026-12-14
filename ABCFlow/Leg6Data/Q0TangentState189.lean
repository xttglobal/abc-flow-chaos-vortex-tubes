/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State189
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box189 : Fin 2 → JetChecker.Box := ![![⟨(-11322858912041 : ℚ) / 576460752303423488, (5661429457305 : ℚ) / 288230376151711744⟩, ⟨(-2597377666871 : ℚ) / 1152921504606846976, (1298688833441 : ℚ) / 576460752303423488⟩, ⟨(-48056094001 : ℚ) / 36028797018963968, (768897504029 : ℚ) / 576460752303423488⟩], ![⟨(-123369319340161 : ℚ) / 1152921504606846976, (61684659669635 : ℚ) / 576460752303423488⟩, ⟨(-12893239256461 : ℚ) / 1152921504606846976, (12893239256461 : ℚ) / 1152921504606846976⟩, ⟨(-3757427420351 : ℚ) / 576460752303423488, (3757427420349 : ℚ) / 576460752303423488⟩]]

def state189 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state189, box189⟩

end ABCFlow.Leg6Tangent.Q0
