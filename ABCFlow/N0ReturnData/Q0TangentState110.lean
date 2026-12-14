/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-20933688003 : ℚ) / 72057594037927936, (167469503989 : ℚ) / 576460752303423488⟩, ⟨(-344221293743 : ℚ) / 1152921504606846976, (344221293747 : ℚ) / 1152921504606846976⟩, ⟨(-310829867815 : ℚ) / 1152921504606846976, (38853733475 : ℚ) / 144115188075855872⟩], ![⟨(-2479828366061 : ℚ) / 1152921504606846976, (1239914183179 : ℚ) / 576460752303423488⟩, ⟨(-564556819319 : ℚ) / 288230376151711744, (70569602415 : ℚ) / 36028797018963968⟩, ⟨(-1949946255841 : ℚ) / 1152921504606846976, (974973127927 : ℚ) / 576460752303423488⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state110, box110⟩

end ABCFlow.N0ReturnTangent.Q0
