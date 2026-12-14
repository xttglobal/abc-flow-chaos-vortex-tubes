/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-218047 : ℚ) / 288230376151711744, (218047 : ℚ) / 288230376151711744⟩, ⟨(-353797 : ℚ) / 576460752303423488, (707593 : ℚ) / 1152921504606846976⟩, ⟨(-145721 : ℚ) / 1152921504606846976, (36431 : ℚ) / 288230376151711744⟩], ![⟨(-188184547 : ℚ) / 1152921504606846976, (47046137 : ℚ) / 288230376151711744⟩, ⟨(-76422113 : ℚ) / 576460752303423488, (76422115 : ℚ) / 576460752303423488⟩, ⟨(-29824771 : ℚ) / 1152921504606846976, (14912385 : ℚ) / 576460752303423488⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state21, box21⟩

end ABCFlow.Leg8Tangent.Q1
