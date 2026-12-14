/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-11756124177 : ℚ) / 1152921504606846976, (11756122097 : ℚ) / 1152921504606846976⟩, ⟨(-11282199189 : ℚ) / 1152921504606846976, (5641099591 : ℚ) / 576460752303423488⟩, ⟨(-1233133279 : ℚ) / 144115188075855872, (9865066233 : ℚ) / 1152921504606846976⟩], ![⟨(-103015394559 : ℚ) / 576460752303423488, (206030789875 : ℚ) / 1152921504606846976⟩, ⟨(-45715620427 : ℚ) / 576460752303423488, (91431240857 : ℚ) / 1152921504606846976⟩, ⟨(-79543993375 : ℚ) / 1152921504606846976, (79543993377 : ℚ) / 1152921504606846976⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state65, box65⟩

end ABCFlow.N0ReturnTangent.Q2
