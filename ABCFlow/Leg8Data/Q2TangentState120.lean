/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-2646724305223 : ℚ) / 1152921504606846976, (2646724304471 : ℚ) / 1152921504606846976⟩, ⟨(-600074812279 : ℚ) / 576460752303423488, (1200149624551 : ℚ) / 1152921504606846976⟩, ⟨(-424754819473 : ℚ) / 1152921504606846976, (424754819465 : ℚ) / 1152921504606846976⟩], ![⟨(-4023826502981 : ℚ) / 288230376151711744, (16095306011649 : ℚ) / 1152921504606846976⟩, ⟨(-7148433960293 : ℚ) / 1152921504606846976, (223388561259 : ℚ) / 36028797018963968⟩, ⟨(-1244866172623 : ℚ) / 576460752303423488, (622433086309 : ℚ) / 288230376151711744⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state120, box120⟩

end ABCFlow.Leg8Tangent.Q2
