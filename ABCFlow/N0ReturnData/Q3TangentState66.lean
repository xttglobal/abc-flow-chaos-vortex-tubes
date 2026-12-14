/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-12612605775 : ℚ) / 1152921504606846976, (6306303117 : ℚ) / 576460752303423488⟩, ⟨(-13393085159 : ℚ) / 1152921504606846976, (837067823 : ℚ) / 72057594037927936⟩, ⟨(-2826804197 : ℚ) / 288230376151711744, (11307216787 : ℚ) / 1152921504606846976⟩], ![⟨(-101465214583 : ℚ) / 576460752303423488, (25366303457 : ℚ) / 144115188075855872⟩, ⟨(-107346607199 : ℚ) / 1152921504606846976, (53673303593 : ℚ) / 576460752303423488⟩, ⟨(-90153967697 : ℚ) / 1152921504606846976, (90153967697 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state66, box66⟩

end ABCFlow.N0ReturnTangent.Q3
