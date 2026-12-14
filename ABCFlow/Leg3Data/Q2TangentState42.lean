/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-64154111 : ℚ) / 1152921504606846976, (64153947 : ℚ) / 1152921504606846976⟩, ⟨(-15203527 : ℚ) / 1152921504606846976, (7601753 : ℚ) / 576460752303423488⟩, ⟨(-9579463 : ℚ) / 1152921504606846976, (1197433 : ℚ) / 144115188075855872⟩], ![⟨(-287127469 : ℚ) / 36028797018963968, (9188079029 : ℚ) / 1152921504606846976⟩, ⟨(-615857601 : ℚ) / 576460752303423488, (307928799 : ℚ) / 288230376151711744⟩, ⟨(-3530529 : ℚ) / 9007199254740992, (225953857 : ℚ) / 576460752303423488⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state42, box42⟩

end ABCFlow.Leg3Tangent.Q2
