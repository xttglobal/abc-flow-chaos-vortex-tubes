/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-58609 : ℚ) / 576460752303423488, (117217 : ℚ) / 1152921504606846976⟩, ⟨(-100189 : ℚ) / 1152921504606846976, (100193 : ℚ) / 1152921504606846976⟩, ⟨(-74717 : ℚ) / 1152921504606846976, (74715 : ℚ) / 1152921504606846976⟩], ![⟨(-29423831 : ℚ) / 1152921504606846976, (29423829 : ℚ) / 1152921504606846976⟩, ⟨(-25261919 : ℚ) / 1152921504606846976, (25261915 : ℚ) / 1152921504606846976⟩, ⟨(-18891081 : ℚ) / 1152921504606846976, (18891083 : ℚ) / 1152921504606846976⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state10, box10⟩

end ABCFlow.Leg2Tangent.Q3
