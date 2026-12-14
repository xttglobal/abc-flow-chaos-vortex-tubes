/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-9569 : ℚ) / 36028797018963968, (9569 : ℚ) / 36028797018963968⟩, ⟨(-58759 : ℚ) / 144115188075855872, (470069 : ℚ) / 1152921504606846976⟩, ⟨(-8543 : ℚ) / 72057594037927936, (8543 : ℚ) / 72057594037927936⟩], ![⟨(-3082853 : ℚ) / 1152921504606846976, (1541423 : ℚ) / 576460752303423488⟩, ⟨(-2346695 : ℚ) / 576460752303423488, (586675 : ℚ) / 144115188075855872⟩, ⟨(-1442859 : ℚ) / 1152921504606846976, (721429 : ℚ) / 576460752303423488⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state14, box14⟩

end ABCFlow.Leg6Tangent.Q1
