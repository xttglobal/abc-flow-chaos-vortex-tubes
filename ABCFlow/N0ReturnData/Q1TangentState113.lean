/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-457356115309 : ℚ) / 1152921504606846976, (228678057877 : ℚ) / 576460752303423488⟩, ⟨(-286884862709 : ℚ) / 576460752303423488, (143442431355 : ℚ) / 288230376151711744⟩, ⟨(-415342547947 : ℚ) / 1152921504606846976, (207671273959 : ℚ) / 576460752303423488⟩], ![⟨(-1597996314951 : ℚ) / 576460752303423488, (1597996315251 : ℚ) / 576460752303423488⟩, ⟨(-3698823543571 : ℚ) / 1152921504606846976, (1849411771785 : ℚ) / 576460752303423488⟩, ⟨(-81500432403 : ℚ) / 36028797018963968, (2608013836923 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state113, box113⟩

end ABCFlow.N0ReturnTangent.Q1
