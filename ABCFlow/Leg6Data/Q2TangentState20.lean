/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-1032679 : ℚ) / 576460752303423488, (1032679 : ℚ) / 576460752303423488⟩, ⟨(-2178695 : ℚ) / 1152921504606846976, (2178689 : ℚ) / 1152921504606846976⟩, ⟨(-85347 : ℚ) / 144115188075855872, (85347 : ℚ) / 144115188075855872⟩], ![⟨(-12284933 : ℚ) / 576460752303423488, (1535617 : ℚ) / 72057594037927936⟩, ⟨(-12814653 : ℚ) / 576460752303423488, (12814651 : ℚ) / 576460752303423488⟩, ⟨(-9086155 : ℚ) / 1152921504606846976, (9086155 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state20, box20⟩

end ABCFlow.Leg6Tangent.Q2
