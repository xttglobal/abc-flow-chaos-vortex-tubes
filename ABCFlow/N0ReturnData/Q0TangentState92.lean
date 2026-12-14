/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-526970080261 : ℚ) / 1152921504606846976, (32935630005 : ℚ) / 72057594037927936⟩, ⟨(-19644143919 : ℚ) / 288230376151711744, (78576575681 : ℚ) / 1152921504606846976⟩, ⟨(-47164488947 : ℚ) / 1152921504606846976, (47164488941 : ℚ) / 1152921504606846976⟩], ![⟨(-2122448757473 : ℚ) / 576460752303423488, (530612189461 : ℚ) / 144115188075855872⟩, ⟨(-603404867505 : ℚ) / 1152921504606846976, (603404867505 : ℚ) / 1152921504606846976⟩, ⟨(-45005583861 : ℚ) / 144115188075855872, (360044670889 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state92, box92⟩

end ABCFlow.N0ReturnTangent.Q0
