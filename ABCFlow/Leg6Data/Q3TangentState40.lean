/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-3464761 : ℚ) / 36028797018963968, (3464761 : ℚ) / 36028797018963968⟩, ⟨(-72064039 : ℚ) / 1152921504606846976, (36032031 : ℚ) / 576460752303423488⟩, ⟨(-28166275 : ℚ) / 576460752303423488, (56332545 : ℚ) / 1152921504606846976⟩], ![⟨(-3186916637 : ℚ) / 1152921504606846976, (99591145 : ℚ) / 36028797018963968⟩, ⟨(-2134160993 : ℚ) / 1152921504606846976, (2134160993 : ℚ) / 1152921504606846976⟩, ⟨(-1742250115 : ℚ) / 1152921504606846976, (1742250117 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state40, box40⟩

end ABCFlow.Leg6Tangent.Q3
