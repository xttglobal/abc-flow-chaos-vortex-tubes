/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-13365 : ℚ) / 576460752303423488, (26731 : ℚ) / 1152921504606846976⟩, ⟨(-5561 : ℚ) / 288230376151711744, (22243 : ℚ) / 1152921504606846976⟩, ⟨(-21423 : ℚ) / 1152921504606846976, (10711 : ℚ) / 576460752303423488⟩], ![⟨(-923427 : ℚ) / 144115188075855872, (7387419 : ℚ) / 1152921504606846976⟩, ⟨(-6175673 : ℚ) / 1152921504606846976, (6175673 : ℚ) / 1152921504606846976⟩, ⟨(-2975623 : ℚ) / 576460752303423488, (5951249 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state4, box4⟩

end ABCFlow.Leg4Tangent.Q0
