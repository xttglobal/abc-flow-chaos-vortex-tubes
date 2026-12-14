/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-664045 : ℚ) / 1152921504606846976, (166013 : ℚ) / 288230376151711744⟩, ⟨(-269649 : ℚ) / 576460752303423488, (539279 : ℚ) / 1152921504606846976⟩, ⟨(-55459 : ℚ) / 576460752303423488, (55459 : ℚ) / 576460752303423488⟩], ![⟨(-186890637 : ℚ) / 1152921504606846976, (93445321 : ℚ) / 576460752303423488⟩, ⟨(-37985003 : ℚ) / 288230376151711744, (151940017 : ℚ) / 1152921504606846976⟩, ⟨(-3694269 : ℚ) / 144115188075855872, (14777077 : ℚ) / 576460752303423488⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state21, box21⟩

end ABCFlow.Leg4Tangent.Q3
