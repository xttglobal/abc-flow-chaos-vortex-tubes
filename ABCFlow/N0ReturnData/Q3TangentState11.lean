/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-10183 : ℚ) / 72057594037927936, (81461 : ℚ) / 576460752303423488⟩, ⟨(-32197 : ℚ) / 288230376151711744, (128793 : ℚ) / 1152921504606846976⟩, ⟨(-92867 : ℚ) / 1152921504606846976, (92867 : ℚ) / 1152921504606846976⟩], ![⟨(-4767937 : ℚ) / 144115188075855872, (38143497 : ℚ) / 1152921504606846976⟩, ⟨(-30273041 : ℚ) / 1152921504606846976, (30273039 : ℚ) / 1152921504606846976⟩, ⟨(-21895319 : ℚ) / 1152921504606846976, (10947659 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state11, box11⟩

end ABCFlow.N0ReturnTangent.Q3
