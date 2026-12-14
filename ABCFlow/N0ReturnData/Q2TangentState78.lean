/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-68387406611 : ℚ) / 1152921504606846976, (17096851471 : ℚ) / 288230376151711744⟩, ⟨(-37434026439 : ℚ) / 1152921504606846976, (37434026433 : ℚ) / 1152921504606846976⟩, ⟨(-54253791171 : ℚ) / 1152921504606846976, (54253791169 : ℚ) / 1152921504606846976⟩], ![⟨(-142641377711 : ℚ) / 288230376151711744, (570565511113 : ℚ) / 1152921504606846976⟩, ⟨(-291426244971 : ℚ) / 1152921504606846976, (291426244971 : ℚ) / 1152921504606846976⟩, ⟨(-210395895595 : ℚ) / 576460752303423488, (105197947799 : ℚ) / 288230376151711744⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state78, box78⟩

end ABCFlow.N0ReturnTangent.Q2
