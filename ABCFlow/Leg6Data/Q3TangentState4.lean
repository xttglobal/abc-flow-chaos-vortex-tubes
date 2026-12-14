/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-26079 : ℚ) / 1152921504606846976, (815 : ℚ) / 36028797018963968⟩, ⟨(-12941 : ℚ) / 576460752303423488, (6471 : ℚ) / 288230376151711744⟩, ⟨(-9539 : ℚ) / 576460752303423488, (9539 : ℚ) / 576460752303423488⟩], ![⟨(-29455 : ℚ) / 144115188075855872, (117821 : ℚ) / 576460752303423488⟩, ⟨(-234469 : ℚ) / 1152921504606846976, (234469 : ℚ) / 1152921504606846976⟩, ⟨(-174589 : ℚ) / 1152921504606846976, (174589 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state4, box4⟩

end ABCFlow.Leg6Tangent.Q3
