/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-2704596134893 : ℚ) / 1152921504606846976, (2704596135479 : ℚ) / 1152921504606846976⟩, ⟨(-499755103135 : ℚ) / 576460752303423488, (124938775781 : ℚ) / 144115188075855872⟩, ⟨(-42617958907 : ℚ) / 144115188075855872, (85235917809 : ℚ) / 288230376151711744⟩], ![⟨(-1098633420157 : ℚ) / 72057594037927936, (8789067361589 : ℚ) / 576460752303423488⟩, ⟨(-795909482435 : ℚ) / 144115188075855872, (6367275859511 : ℚ) / 1152921504606846976⟩, ⟨(-534362801031 : ℚ) / 288230376151711744, (2137451204147 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state121, box121⟩

end ABCFlow.N0ReturnTangent.Q1
