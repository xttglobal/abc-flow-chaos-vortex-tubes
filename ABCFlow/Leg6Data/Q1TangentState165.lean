/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State165
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box165 : Fin 2 → JetChecker.Box := ![![⟨(-2672652075367 : ℚ) / 1152921504606846976, (1336326040497 : ℚ) / 576460752303423488⟩, ⟨(-231288639411 : ℚ) / 288230376151711744, (462577278863 : ℚ) / 576460752303423488⟩, ⟨(-189118017073 : ℚ) / 576460752303423488, (378236034151 : ℚ) / 1152921504606846976⟩], ![⟨(-26326055320517 : ℚ) / 1152921504606846976, (102836153573 : ℚ) / 4503599627370496⟩, ⟨(-1250842409801 : ℚ) / 288230376151711744, (1250842409789 : ℚ) / 288230376151711744⟩, ⟨(-1879482529751 : ℚ) / 1152921504606846976, (1879482529747 : ℚ) / 1152921504606846976⟩]]

def state165 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state165, box165⟩

end ABCFlow.Leg6Tangent.Q1
