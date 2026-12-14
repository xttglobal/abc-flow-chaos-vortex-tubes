/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State74
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-109369515799 : ℚ) / 1152921504606846976, (109369514773 : ℚ) / 1152921504606846976⟩, ⟨(-56993720139 : ℚ) / 576460752303423488, (7124215017 : ℚ) / 72057594037927936⟩, ⟨(-52226034635 : ℚ) / 576460752303423488, (104452069275 : ℚ) / 1152921504606846976⟩], ![⟨(-158485342793 : ℚ) / 72057594037927936, (633941370755 : ℚ) / 288230376151711744⟩, ⟨(-483748620745 : ℚ) / 576460752303423488, (967497241489 : ℚ) / 1152921504606846976⟩, ⟨(-876235854093 : ℚ) / 1152921504606846976, (876235854085 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨M0QuadraticTrace.state74, box74⟩

end ABCFlow.M0QuadraticTangentTrace
