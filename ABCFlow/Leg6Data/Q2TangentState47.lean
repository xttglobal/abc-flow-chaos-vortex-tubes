/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-283120213 : ℚ) / 1152921504606846976, (283120209 : ℚ) / 1152921504606846976⟩, ⟨(-25140705 : ℚ) / 576460752303423488, (50281405 : ℚ) / 1152921504606846976⟩, ⟨(-134674313 : ℚ) / 1152921504606846976, (33668575 : ℚ) / 288230376151711744⟩], ![⟨(-8500990617 : ℚ) / 1152921504606846976, (8500990619 : ℚ) / 1152921504606846976⟩, ⟨(-1517505849 : ℚ) / 1152921504606846976, (758752923 : ℚ) / 576460752303423488⟩, ⟨(-2091049715 : ℚ) / 576460752303423488, (130690607 : ℚ) / 36028797018963968⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state47, box47⟩

end ABCFlow.Leg6Tangent.Q2
