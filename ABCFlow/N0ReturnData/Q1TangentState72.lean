/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-21300323889 : ℚ) / 1152921504606846976, (5325081077 : ℚ) / 288230376151711744⟩, ⟨(-15991555127 : ℚ) / 576460752303423488, (31983110269 : ℚ) / 1152921504606846976⟩, ⟨(-12309285823 : ℚ) / 576460752303423488, (24618571641 : ℚ) / 1152921504606846976⟩], ![⟨(-216564425407 : ℚ) / 1152921504606846976, (108282212979 : ℚ) / 576460752303423488⟩, ⟨(-249888090885 : ℚ) / 1152921504606846976, (249888090889 : ℚ) / 1152921504606846976⟩, ⟨(-191108268273 : ℚ) / 1152921504606846976, (95554134139 : ℚ) / 576460752303423488⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state72, box72⟩

end ABCFlow.N0ReturnTangent.Q1
