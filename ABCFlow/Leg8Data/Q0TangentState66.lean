/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-3536360399 : ℚ) / 288230376151711744, (7072720519 : ℚ) / 576460752303423488⟩, ⟨(-7492120525 : ℚ) / 576460752303423488, (14984241049 : ℚ) / 1152921504606846976⟩, ⟨(-12584466791 : ℚ) / 1152921504606846976, (3146116697 : ℚ) / 288230376151711744⟩], ![⟨(-210278843143 : ℚ) / 1152921504606846976, (210278846341 : ℚ) / 1152921504606846976⟩, ⟨(-111745986515 : ℚ) / 1152921504606846976, (55872993261 : ℚ) / 576460752303423488⟩, ⟨(-23340926587 : ℚ) / 288230376151711744, (23340926587 : ℚ) / 288230376151711744⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state66, box66⟩

end ABCFlow.Leg8Tangent.Q0
