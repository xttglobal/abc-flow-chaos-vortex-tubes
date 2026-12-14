/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-49069711 : ℚ) / 576460752303423488, (3066857 : ℚ) / 36028797018963968⟩, ⟨(-35164503 : ℚ) / 576460752303423488, (35164515 : ℚ) / 576460752303423488⟩, ⟨(-49595581 : ℚ) / 1152921504606846976, (49595577 : ℚ) / 1152921504606846976⟩], ![⟨(-697766985 : ℚ) / 288230376151711744, (2791067943 : ℚ) / 1152921504606846976⟩, ⟨(-1036059113 : ℚ) / 576460752303423488, (1036059113 : ℚ) / 576460752303423488⟩, ⟨(-382804091 : ℚ) / 288230376151711744, (765608183 : ℚ) / 576460752303423488⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state39, box39⟩

end ABCFlow.Leg6Tangent.Q3
