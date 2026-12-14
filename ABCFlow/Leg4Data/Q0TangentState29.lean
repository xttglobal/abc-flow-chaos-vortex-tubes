/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-3093761 : ℚ) / 1152921504606846976, (1546875 : ℚ) / 576460752303423488⟩, ⟨(-2193837 : ℚ) / 1152921504606846976, (2193819 : ℚ) / 1152921504606846976⟩, ⟨(-127459 : ℚ) / 288230376151711744, (254917 : ℚ) / 576460752303423488⟩], ![⟨(-781296815 : ℚ) / 1152921504606846976, (390648405 : ℚ) / 576460752303423488⟩, ⟨(-533206711 : ℚ) / 1152921504606846976, (266603351 : ℚ) / 576460752303423488⟩, ⟨(-96885049 : ℚ) / 1152921504606846976, (48442525 : ℚ) / 576460752303423488⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state29, box29⟩

end ABCFlow.Leg4Tangent.Q0
