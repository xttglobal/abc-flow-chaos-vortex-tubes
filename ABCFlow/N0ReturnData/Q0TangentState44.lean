/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-115091627 : ℚ) / 1152921504606846976, (3596613 : ℚ) / 36028797018963968⟩, ⟨(-24698569 : ℚ) / 1152921504606846976, (24698567 : ℚ) / 1152921504606846976⟩, ⟨(-17812281 : ℚ) / 1152921504606846976, (8906141 : ℚ) / 576460752303423488⟩], ![⟨(-1621554785 : ℚ) / 144115188075855872, (12972438335 : ℚ) / 1152921504606846976⟩, ⟨(-331320311 : ℚ) / 288230376151711744, (1325281251 : ℚ) / 1152921504606846976⟩, ⟨(-565736845 : ℚ) / 1152921504606846976, (141434211 : ℚ) / 288230376151711744⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state44, box44⟩

end ABCFlow.N0ReturnTangent.Q0
