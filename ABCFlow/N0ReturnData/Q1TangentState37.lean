/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-24651281 : ℚ) / 1152921504606846976, (24651315 : ℚ) / 1152921504606846976⟩, ⟨(-1087557 : ℚ) / 144115188075855872, (8700469 : ℚ) / 1152921504606846976⟩, ⟨(-3757765 : ℚ) / 1152921504606846976, (3757765 : ℚ) / 1152921504606846976⟩], ![⟨(-3803733639 : ℚ) / 1152921504606846976, (950933421 : ℚ) / 288230376151711744⟩, ⟨(-517577583 : ℚ) / 576460752303423488, (517577589 : ℚ) / 576460752303423488⟩, ⟨(-276600357 : ℚ) / 1152921504606846976, (69150089 : ℚ) / 288230376151711744⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state37, box37⟩

end ABCFlow.N0ReturnTangent.Q1
