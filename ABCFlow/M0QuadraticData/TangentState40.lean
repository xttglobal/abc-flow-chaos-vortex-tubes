/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State40
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-161431551 : ℚ) / 288230376151711744, (645726133 : ℚ) / 1152921504606846976⟩, ⟨(-10735875 : ℚ) / 72057594037927936, (171773985 : ℚ) / 1152921504606846976⟩, ⟨(-6002693 : ℚ) / 72057594037927936, (96043089 : ℚ) / 1152921504606846976⟩], ![⟨(-796233117 : ℚ) / 9007199254740992, (50958919431 : ℚ) / 576460752303423488⟩, ⟨(-18083797935 : ℚ) / 1152921504606846976, (18083797927 : ℚ) / 1152921504606846976⟩, ⟨(-380576009 : ℚ) / 72057594037927936, (6089216143 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨M0QuadraticTrace.state40, box40⟩

end ABCFlow.M0QuadraticTangentTrace
