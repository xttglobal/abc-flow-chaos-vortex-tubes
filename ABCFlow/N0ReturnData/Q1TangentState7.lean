/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-3605 : ℚ) / 72057594037927936, (57679 : ℚ) / 1152921504606846976⟩, ⟨(-27057 : ℚ) / 576460752303423488, (27057 : ℚ) / 576460752303423488⟩, ⟨(-11879 : ℚ) / 288230376151711744, (47519 : ℚ) / 1152921504606846976⟩], ![⟨(-13288483 : ℚ) / 1152921504606846976, (13288485 : ℚ) / 1152921504606846976⟩, ⟨(-6268791 : ℚ) / 576460752303423488, (6268791 : ℚ) / 576460752303423488⟩, ⟨(-11027859 : ℚ) / 1152921504606846976, (2756965 : ℚ) / 288230376151711744⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state7, box7⟩

end ABCFlow.N0ReturnTangent.Q1
