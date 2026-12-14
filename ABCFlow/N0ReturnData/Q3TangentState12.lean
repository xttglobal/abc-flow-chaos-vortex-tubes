/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-25791 : ℚ) / 144115188075855872, (103161 : ℚ) / 576460752303423488⟩, ⟨(-76555 : ℚ) / 576460752303423488, (153115 : ℚ) / 1152921504606846976⟩, ⟨(-102049 : ℚ) / 1152921504606846976, (3189 : ℚ) / 36028797018963968⟩], ![⟨(-48381557 : ℚ) / 1152921504606846976, (48381557 : ℚ) / 1152921504606846976⟩, ⟨(-36029983 : ℚ) / 1152921504606846976, (9007495 : ℚ) / 288230376151711744⟩, ⟨(-12042083 : ℚ) / 576460752303423488, (6021041 : ℚ) / 288230376151711744⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state12, box12⟩

end ABCFlow.N0ReturnTangent.Q3
