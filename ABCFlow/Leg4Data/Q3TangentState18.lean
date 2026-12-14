/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-419067 : ℚ) / 1152921504606846976, (419075 : ℚ) / 1152921504606846976⟩, ⟨(-20521 : ℚ) / 72057594037927936, (164161 : ℚ) / 576460752303423488⟩, ⟨(-87595 : ℚ) / 1152921504606846976, (43797 : ℚ) / 576460752303423488⟩], ![⟨(-119827461 : ℚ) / 1152921504606846976, (59913733 : ℚ) / 576460752303423488⟩, ⟨(-23479139 : ℚ) / 288230376151711744, (46958279 : ℚ) / 576460752303423488⟩, ⟨(-12297165 : ℚ) / 576460752303423488, (6148583 : ℚ) / 288230376151711744⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state18, box18⟩

end ABCFlow.Leg4Tangent.Q3
