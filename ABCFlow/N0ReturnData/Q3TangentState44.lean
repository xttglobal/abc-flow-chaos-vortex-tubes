/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-57610695 : ℚ) / 576460752303423488, (115221447 : ℚ) / 1152921504606846976⟩, ⟨(-24770127 : ℚ) / 1152921504606846976, (12385071 : ℚ) / 576460752303423488⟩, ⟨(-8920313 : ℚ) / 576460752303423488, (17840625 : ℚ) / 1152921504606846976⟩], ![⟨(-1623591799 : ℚ) / 144115188075855872, (12988734203 : ℚ) / 1152921504606846976⟩, ⟨(-1332376523 : ℚ) / 1152921504606846976, (1332376509 : ℚ) / 1152921504606846976⟩, ⟨(-284132109 : ℚ) / 576460752303423488, (568264221 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state44, box44⟩

end ABCFlow.N0ReturnTangent.Q3
