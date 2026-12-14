/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-65297175643 : ℚ) / 1152921504606846976, (4081073413 : ℚ) / 72057594037927936⟩, ⟨(-18710504261 : ℚ) / 576460752303423488, (292351629 : ℚ) / 9007199254740992⟩, ⟨(-26904532653 : ℚ) / 576460752303423488, (26904532649 : ℚ) / 576460752303423488⟩], ![⟨(-18177145209 : ℚ) / 36028797018963968, (581668647357 : ℚ) / 1152921504606846976⟩, ⟨(-9612620587 : ℚ) / 36028797018963968, (153801929393 : ℚ) / 576460752303423488⟩, ⟨(-220235150479 : ℚ) / 576460752303423488, (440470300955 : ℚ) / 1152921504606846976⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state79, box79⟩

end ABCFlow.Leg4Tangent.Q3
