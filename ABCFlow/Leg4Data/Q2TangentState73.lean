/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-20103029897 : ℚ) / 1152921504606846976, (10051514977 : ℚ) / 576460752303423488⟩, ⟨(-31778872645 : ℚ) / 1152921504606846976, (7944718161 : ℚ) / 288230376151711744⟩, ⟨(-25025739535 : ℚ) / 1152921504606846976, (25025739537 : ℚ) / 1152921504606846976⟩], ![⟨(-14236111617 : ℚ) / 72057594037927936, (7118055813 : ℚ) / 36028797018963968⟩, ⟨(-16380892465 : ℚ) / 72057594037927936, (131047139723 : ℚ) / 576460752303423488⟩, ⟨(-205052558409 : ℚ) / 1152921504606846976, (205052558405 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state73, box73⟩

end ABCFlow.Leg4Tangent.Q2
