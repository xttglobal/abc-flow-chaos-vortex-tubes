/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-48406037 : ℚ) / 1152921504606846976, (48406045 : ℚ) / 1152921504606846976⟩, ⟨(-12169497 : ℚ) / 1152921504606846976, (12169491 : ℚ) / 1152921504606846976⟩, ⟨(-7137115 : ℚ) / 1152921504606846976, (3568557 : ℚ) / 576460752303423488⟩], ![⟨(-3853715633 : ℚ) / 576460752303423488, (1926857821 : ℚ) / 288230376151711744⟩, ⟨(-1183015009 : ℚ) / 1152921504606846976, (1183015003 : ℚ) / 1152921504606846976⟩, ⟨(-201630463 : ℚ) / 576460752303423488, (201630463 : ℚ) / 576460752303423488⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state41, box41⟩

end ABCFlow.Leg4Tangent.Q2
