/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-5025767286231 : ℚ) / 1152921504606846976, (5025767288153 : ℚ) / 1152921504606846976⟩, ⟨(-653577007961 : ℚ) / 1152921504606846976, (326788503987 : ℚ) / 576460752303423488⟩, ⟨(-178007352041 : ℚ) / 1152921504606846976, (178007352049 : ℚ) / 1152921504606846976⟩], ![⟨(-17683754273289 : ℚ) / 576460752303423488, (17683754273189 : ℚ) / 576460752303423488⟩, ⟨(-4508021154731 : ℚ) / 1152921504606846976, (2254010577373 : ℚ) / 576460752303423488⟩, ⟨(-603971547691 : ℚ) / 576460752303423488, (150992886923 : ℚ) / 144115188075855872⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state127, box127⟩

end ABCFlow.Leg2Tangent.Q2
