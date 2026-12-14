/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-35970284163 : ℚ) / 1152921504606846976, (35970284227 : ℚ) / 1152921504606846976⟩, ⟨(-10372697951 : ℚ) / 288230376151711744, (324146811 : ℚ) / 9007199254740992⟩, ⟨(-34661351769 : ℚ) / 1152921504606846976, (17330675885 : ℚ) / 576460752303423488⟩], ![⟨(-305254758695 : ℚ) / 1152921504606846976, (305254759139 : ℚ) / 1152921504606846976⟩, ⟨(-151038097293 : ℚ) / 576460752303423488, (151038097293 : ℚ) / 576460752303423488⟩, ⟨(-125426394543 : ℚ) / 576460752303423488, (125426394547 : ℚ) / 576460752303423488⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state74, box74⟩

end ABCFlow.Leg8Tangent.Q1
