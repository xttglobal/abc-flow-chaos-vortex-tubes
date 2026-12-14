/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-141194315789 : ℚ) / 576460752303423488, (282388631475 : ℚ) / 1152921504606846976⟩, ⟨(-599110077 : ℚ) / 9007199254740992, (38343044929 : ℚ) / 576460752303423488⟩, ⟨(-51243489623 : ℚ) / 1152921504606846976, (3202718101 : ℚ) / 72057594037927936⟩], ![⟨(-2283700661263 : ℚ) / 1152921504606846976, (2283700661689 : ℚ) / 1152921504606846976⟩, ⟨(-592594212121 : ℚ) / 1152921504606846976, (74074276515 : ℚ) / 144115188075855872⟩, ⟨(-197783183351 : ℚ) / 576460752303423488, (24722897919 : ℚ) / 72057594037927936⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state87, box87⟩

end ABCFlow.N0ReturnTangent.Q0
