/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-769313294665 : ℚ) / 1152921504606846976, (769313291047 : ℚ) / 1152921504606846976⟩, ⟨(-86942644881 : ℚ) / 1152921504606846976, (86942644869 : ℚ) / 1152921504606846976⟩, ⟨(-65992233373 : ℚ) / 1152921504606846976, (32996116691 : ℚ) / 576460752303423488⟩], ![⟨(-3261396233739 : ℚ) / 576460752303423488, (3261396232813 : ℚ) / 576460752303423488⟩, ⟨(-21256901817 : ℚ) / 36028797018963968, (680220858175 : ℚ) / 1152921504606846976⟩, ⟨(-253407933313 : ℚ) / 576460752303423488, (253407933301 : ℚ) / 576460752303423488⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state98, box98⟩

end ABCFlow.Leg4Tangent.Q0
