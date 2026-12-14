/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-872139 : ℚ) / 1152921504606846976, (436067 : ℚ) / 576460752303423488⟩, ⟨(-707477 : ℚ) / 1152921504606846976, (707481 : ℚ) / 1152921504606846976⟩, ⟨(-145741 : ℚ) / 1152921504606846976, (145741 : ℚ) / 1152921504606846976⟩], ![⟨(-188175319 : ℚ) / 1152921504606846976, (188175317 : ℚ) / 1152921504606846976⟩, ⟨(-76409177 : ℚ) / 576460752303423488, (76409179 : ℚ) / 576460752303423488⟩, ⟨(-29833437 : ℚ) / 1152921504606846976, (7458359 : ℚ) / 288230376151711744⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state21, box21⟩

end ABCFlow.Leg8Tangent.Q3
