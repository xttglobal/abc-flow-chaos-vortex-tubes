/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-324567315875 : ℚ) / 1152921504606846976, (324567316773 : ℚ) / 1152921504606846976⟩, ⟨(-38673206205 : ℚ) / 576460752303423488, (38673206215 : ℚ) / 576460752303423488⟩, ⟨(-3033554373 : ℚ) / 72057594037927936, (24268434979 : ℚ) / 576460752303423488⟩], ![⟨(-656256566343 : ℚ) / 288230376151711744, (656256566647 : ℚ) / 288230376151711744⟩, ⟨(-598144010093 : ℚ) / 1152921504606846976, (18692000315 : ℚ) / 36028797018963968⟩, ⟨(-374839329777 : ℚ) / 1152921504606846976, (187419664895 : ℚ) / 576460752303423488⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state88, box88⟩

end ABCFlow.N0ReturnTangent.Q1
