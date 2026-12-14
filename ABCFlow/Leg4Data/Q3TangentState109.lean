/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-202211621627 : ℚ) / 576460752303423488, (202211620275 : ℚ) / 576460752303423488⟩, ⟨(-72300361797 : ℚ) / 288230376151711744, (72300361799 : ℚ) / 288230376151711744⟩, ⟨(-99476187437 : ℚ) / 576460752303423488, (99476187437 : ℚ) / 576460752303423488⟩], ![⟨(-1642994260075 : ℚ) / 576460752303423488, (3285988521885 : ℚ) / 1152921504606846976⟩, ⟨(-1012362949541 : ℚ) / 576460752303423488, (2024725899091 : ℚ) / 1152921504606846976⟩, ⟨(-1315365587863 : ℚ) / 1152921504606846976, (328841396965 : ℚ) / 288230376151711744⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state109, box109⟩

end ABCFlow.Leg4Tangent.Q3
