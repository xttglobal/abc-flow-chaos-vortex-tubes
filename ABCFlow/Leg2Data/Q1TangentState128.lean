/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-5028005158831 : ℚ) / 1152921504606846976, (2514002578749 : ℚ) / 576460752303423488⟩, ⟨(-647464829917 : ℚ) / 1152921504606846976, (161866207483 : ℚ) / 288230376151711744⟩, ⟨(-175528095941 : ℚ) / 1152921504606846976, (175528095951 : ℚ) / 1152921504606846976⟩], ![⟨(-35327376727225 : ℚ) / 1152921504606846976, (275995130675 : ℚ) / 9007199254740992⟩, ⟨(-4458479426813 : ℚ) / 1152921504606846976, (4458479426807 : ℚ) / 1152921504606846976⟩, ⟨(-1189074979215 : ℚ) / 1152921504606846976, (594537489607 : ℚ) / 576460752303423488⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state128, box128⟩

end ABCFlow.Leg2Tangent.Q1
