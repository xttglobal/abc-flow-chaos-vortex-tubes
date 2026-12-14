/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-854849833947 : ℚ) / 1152921504606846976, (854849833035 : ℚ) / 1152921504606846976⟩, ⟨(-261434473323 : ℚ) / 1152921504606846976, (130717236665 : ℚ) / 576460752303423488⟩, ⟨(-111299715069 : ℚ) / 1152921504606846976, (55649857535 : ℚ) / 576460752303423488⟩], ![⟨(-6629210530723 : ℚ) / 1152921504606846976, (3314605266995 : ℚ) / 576460752303423488⟩, ⟨(-1769734853847 : ℚ) / 1152921504606846976, (884867426913 : ℚ) / 576460752303423488⟩, ⟨(-710944915907 : ℚ) / 1152921504606846976, (710944915919 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state103, box103⟩

end ABCFlow.Leg7Tangent.Q3
