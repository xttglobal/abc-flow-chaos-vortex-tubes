/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-46699 : ℚ) / 1152921504606846976, (46701 : ℚ) / 1152921504606846976⟩, ⟨(-21915 : ℚ) / 576460752303423488, (43827 : ℚ) / 1152921504606846976⟩, ⟨(-19251 : ℚ) / 576460752303423488, (38501 : ℚ) / 1152921504606846976⟩], ![⟨(-13201003 : ℚ) / 1152921504606846976, (13201003 : ℚ) / 1152921504606846976⟩, ⟨(-12458517 : ℚ) / 1152921504606846976, (12458517 : ℚ) / 1152921504606846976⟩, ⟨(-10961685 : ℚ) / 1152921504606846976, (10961687 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state7, box7⟩

end ABCFlow.Leg4Tangent.Q3
