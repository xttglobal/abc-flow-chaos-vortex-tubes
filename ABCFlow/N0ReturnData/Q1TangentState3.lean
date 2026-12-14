/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-22463 : ℚ) / 1152921504606846976, (22463 : ℚ) / 1152921504606846976⟩, ⟨(-2541 : ℚ) / 144115188075855872, (2541 : ℚ) / 144115188075855872⟩, ⟨(-18359 : ℚ) / 1152921504606846976, (18359 : ℚ) / 1152921504606846976⟩], ![⟨(-5003677 : ℚ) / 1152921504606846976, (2501839 : ℚ) / 576460752303423488⟩, ⟨(-2271369 : ℚ) / 576460752303423488, (2271369 : ℚ) / 576460752303423488⟩, ⟨(-2052383 : ℚ) / 576460752303423488, (4104767 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state3, box3⟩

end ABCFlow.N0ReturnTangent.Q1
