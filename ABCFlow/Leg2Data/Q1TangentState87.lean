/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-250457251431 : ℚ) / 1152921504606846976, (62614312613 : ℚ) / 288230376151711744⟩, ⟨(-34085337449 : ℚ) / 576460752303423488, (68170674889 : ℚ) / 1152921504606846976⟩, ⟨(-22816512395 : ℚ) / 576460752303423488, (45633024795 : ℚ) / 1152921504606846976⟩], ![⟨(-2199163183413 : ℚ) / 1152921504606846976, (1099581591363 : ℚ) / 576460752303423488⟩, ⟨(-285537879407 : ℚ) / 576460752303423488, (571075758801 : ℚ) / 1152921504606846976⟩, ⟨(-381852727705 : ℚ) / 1152921504606846976, (381852727711 : ℚ) / 1152921504606846976⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state87, box87⟩

end ABCFlow.Leg2Tangent.Q1
