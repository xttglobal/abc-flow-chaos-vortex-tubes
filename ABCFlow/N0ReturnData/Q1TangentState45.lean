/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-143125443 : ℚ) / 1152921504606846976, (35781391 : ℚ) / 288230376151711744⟩, ⟨(-29741429 : ℚ) / 1152921504606846976, (14870719 : ℚ) / 576460752303423488⟩, ⟨(-22656735 : ℚ) / 1152921504606846976, (708023 : ℚ) / 36028797018963968⟩], ![⟨(-7688765605 : ℚ) / 576460752303423488, (3844382843 : ℚ) / 288230376151711744⟩, ⟨(-692791839 : ℚ) / 576460752303423488, (346395921 : ℚ) / 288230376151711744⟩, ⟨(-635031311 : ℚ) / 1152921504606846976, (635031313 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state45, box45⟩

end ABCFlow.N0ReturnTangent.Q1
