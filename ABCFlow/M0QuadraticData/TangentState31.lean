/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State31
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-75261817 : ℚ) / 1152921504606846976, (75261803 : ℚ) / 1152921504606846976⟩, ⟨(-24700119 : ℚ) / 576460752303423488, (49400223 : ℚ) / 1152921504606846976⟩, ⟨(-13366301 : ℚ) / 1152921504606846976, (3341575 : ℚ) / 288230376151711744⟩], ![⟨(-4248739381 : ℚ) / 288230376151711744, (16994957495 : ℚ) / 1152921504606846976⟩, ⟨(-650676795 : ℚ) / 72057594037927936, (5205414357 : ℚ) / 576460752303423488⟩, ⟨(-1039791653 : ℚ) / 576460752303423488, (1039791653 : ℚ) / 576460752303423488⟩]]

def state31 : QuadraticTangentState := ⟨M0QuadraticTrace.state31, box31⟩

end ABCFlow.M0QuadraticTangentTrace
