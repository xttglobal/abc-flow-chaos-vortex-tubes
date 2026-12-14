/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-26079 : ℚ) / 1152921504606846976, (26077 : ℚ) / 1152921504606846976⟩, ⟨(-6471 : ℚ) / 288230376151711744, (12941 : ℚ) / 576460752303423488⟩, ⟨(-19079 : ℚ) / 1152921504606846976, (19079 : ℚ) / 1152921504606846976⟩], ![⟨(-117821 : ℚ) / 576460752303423488, (58911 : ℚ) / 288230376151711744⟩, ⟨(-234469 : ℚ) / 1152921504606846976, (117235 : ℚ) / 576460752303423488⟩, ⟨(-174589 : ℚ) / 1152921504606846976, (174589 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state4, box4⟩

end ABCFlow.Leg6Tangent.Q2
