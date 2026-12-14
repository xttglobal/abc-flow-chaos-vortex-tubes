/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-690310157 : ℚ) / 2251799813685248, (88359699803 : ℚ) / 288230376151711744⟩, ⟨(-408327966751 : ℚ) / 1152921504606846976, (51040995845 : ℚ) / 144115188075855872⟩, ⟨(-22565233897 : ℚ) / 72057594037927936, (361043742347 : ℚ) / 1152921504606846976⟩], ![⟨(-2578970826591 : ℚ) / 1152921504606846976, (322371353379 : ℚ) / 144115188075855872⟩, ⟨(-2668670098513 : ℚ) / 1152921504606846976, (2668670098509 : ℚ) / 1152921504606846976⟩, ⟨(-2272067837457 : ℚ) / 1152921504606846976, (2272067837451 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state111, box111⟩

end ABCFlow.N0ReturnTangent.Q2
