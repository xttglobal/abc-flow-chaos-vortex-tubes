/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-82687461 : ℚ) / 288230376151711744, (82687453 : ℚ) / 288230376151711744⟩, ⟨(-25366745 : ℚ) / 576460752303423488, (50733499 : ℚ) / 1152921504606846976⟩, ⟨(-142105927 : ℚ) / 1152921504606846976, (35526479 : ℚ) / 288230376151711744⟩], ![⟨(-9958597607 : ℚ) / 1152921504606846976, (9958597615 : ℚ) / 1152921504606846976⟩, ⟨(-383722271 : ℚ) / 288230376151711744, (767444543 : ℚ) / 576460752303423488⟩, ⟨(-4410582113 : ℚ) / 1152921504606846976, (4410582119 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state48, box48⟩

end ABCFlow.Leg6Tangent.Q3
