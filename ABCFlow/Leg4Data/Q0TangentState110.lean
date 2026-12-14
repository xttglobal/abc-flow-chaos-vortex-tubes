/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-374303437115 : ℚ) / 1152921504606846976, (374303435749 : ℚ) / 1152921504606846976⟩, ⟨(-149457179655 : ℚ) / 576460752303423488, (298914359291 : ℚ) / 1152921504606846976⟩, ⟨(-238137375373 : ℚ) / 1152921504606846976, (7441792981 : ℚ) / 36028797018963968⟩], ![⟨(-2999658358205 : ℚ) / 1152921504606846976, (2999658357505 : ℚ) / 1152921504606846976⟩, ⟨(-64802556061 : ℚ) / 36028797018963968, (518420448501 : ℚ) / 288230376151711744⟩, ⟨(-781682645325 : ℚ) / 576460752303423488, (781682645307 : ℚ) / 576460752303423488⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state110, box110⟩

end ABCFlow.Leg4Tangent.Q0
