/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-581510454813 : ℚ) / 1152921504606846976, (145377614053 : ℚ) / 288230376151711744⟩, ⟨(-182094218953 : ℚ) / 1152921504606846976, (182094218973 : ℚ) / 1152921504606846976⟩, ⟨(-37979230889 : ℚ) / 576460752303423488, (18989615443 : ℚ) / 288230376151711744⟩], ![⟨(-143178477339 : ℚ) / 36028797018963968, (1145427819187 : ℚ) / 288230376151711744⟩, ⟨(-1245030941561 : ℚ) / 1152921504606846976, (1245030941547 : ℚ) / 1152921504606846976⟩, ⟨(-490196318671 : ℚ) / 1152921504606846976, (245098159339 : ℚ) / 576460752303423488⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state102, box102⟩

end ABCFlow.N0ReturnTangent.Q1
