/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-358112816987 : ℚ) / 1152921504606846976, (179056406931 : ℚ) / 576460752303423488⟩, ⟨(-40739299887 : ℚ) / 576460752303423488, (2546206243 : ℚ) / 36028797018963968⟩, ⟨(-25948713653 : ℚ) / 576460752303423488, (51897427301 : ℚ) / 1152921504606846976⟩], ![⟨(-1535887078069 : ℚ) / 576460752303423488, (3071774158143 : ℚ) / 1152921504606846976⟩, ⟨(-665854310067 : ℚ) / 1152921504606846976, (665854310073 : ℚ) / 1152921504606846976⟩, ⟨(-211757297211 : ℚ) / 576460752303423488, (26469662151 : ℚ) / 72057594037927936⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state90, box90⟩

end ABCFlow.Leg4Tangent.Q3
