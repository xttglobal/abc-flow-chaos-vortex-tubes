/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-3127709302403 : ℚ) / 1152921504606846976, (195481831441 : ℚ) / 72057594037927936⟩, ⟨(-478039836819 : ℚ) / 576460752303423488, (956079673617 : ℚ) / 1152921504606846976⟩, ⟨(-318941543239 : ℚ) / 1152921504606846976, (79735385805 : ℚ) / 288230376151711744⟩], ![⟨(-5077731816383 : ℚ) / 288230376151711744, (10155463633133 : ℚ) / 576460752303423488⟩, ⟨(-190261612881 : ℚ) / 36028797018963968, (3044185806111 : ℚ) / 576460752303423488⟩, ⟨(-999524936949 : ℚ) / 576460752303423488, (1999049873919 : ℚ) / 1152921504606846976⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state122, box122⟩

end ABCFlow.N0ReturnTangent.Q1
