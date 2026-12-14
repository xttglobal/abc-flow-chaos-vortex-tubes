/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-366692864259 : ℚ) / 576460752303423488, (366692862159 : ℚ) / 576460752303423488⟩, ⟨(-95852009809 : ℚ) / 1152921504606846976, (23963002453 : ℚ) / 288230376151711744⟩, ⟨(-66959658483 : ℚ) / 1152921504606846976, (66959658483 : ℚ) / 1152921504606846976⟩], ![⟨(-1466107496909 : ℚ) / 288230376151711744, (2932214994605 : ℚ) / 576460752303423488⟩, ⟨(-43330146287 : ℚ) / 72057594037927936, (693282340589 : ℚ) / 1152921504606846976⟩, ⟨(-468458426947 : ℚ) / 1152921504606846976, (234229213473 : ℚ) / 576460752303423488⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state98, box98⟩

end ABCFlow.N0ReturnTangent.Q2
