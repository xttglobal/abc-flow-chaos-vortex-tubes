/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-187898616211 : ℚ) / 288230376151711744, (751594457769 : ℚ) / 1152921504606846976⟩, ⟨(-57060204943 : ℚ) / 576460752303423488, (57060204945 : ℚ) / 576460752303423488⟩, ⟨(-65927000929 : ℚ) / 1152921504606846976, (32963500461 : ℚ) / 576460752303423488⟩], ![⟨(-1487029279357 : ℚ) / 288230376151711744, (5948117118195 : ℚ) / 1152921504606846976⟩, ⟨(-432282014521 : ℚ) / 576460752303423488, (864564029035 : ℚ) / 1152921504606846976⟩, ⟨(-496332430779 : ℚ) / 1152921504606846976, (496332430781 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state93, box93⟩

end ABCFlow.Leg7Tangent.Q1
