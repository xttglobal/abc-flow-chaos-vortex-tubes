/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-31886845311 : ℚ) / 1152921504606846976, (15943422635 : ℚ) / 576460752303423488⟩, ⟨(-36030200397 : ℚ) / 1152921504606846976, (4503775049 : ℚ) / 144115188075855872⟩, ⟨(-15272369021 : ℚ) / 576460752303423488, (30544738039 : ℚ) / 1152921504606846976⟩], ![⟨(-72562565515 : ℚ) / 288230376151711744, (145125131123 : ℚ) / 576460752303423488⟩, ⟨(-280710307935 : ℚ) / 1152921504606846976, (280710307937 : ℚ) / 1152921504606846976⟩, ⟨(-118268543463 : ℚ) / 576460752303423488, (14783567933 : ℚ) / 72057594037927936⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state74, box74⟩

end ABCFlow.N0ReturnTangent.Q0
