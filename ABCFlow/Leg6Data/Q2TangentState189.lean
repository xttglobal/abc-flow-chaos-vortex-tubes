/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State189
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box189 : Fin 2 → JetChecker.Box := ![![⟨(-22759264884263 : ℚ) / 1152921504606846976, (22759264891295 : ℚ) / 1152921504606846976⟩, ⟨(-2619335274875 : ℚ) / 1152921504606846976, (2619335274955 : ℚ) / 1152921504606846976⟩, ⟨(-775073953823 : ℚ) / 576460752303423488, (1550147907611 : ℚ) / 1152921504606846976⟩], ![⟨(-124321759127763 : ℚ) / 1152921504606846976, (124321759131863 : ℚ) / 1152921504606846976⟩, ⟨(-13042539943929 : ℚ) / 1152921504606846976, (13042539943957 : ℚ) / 1152921504606846976⟩, ⟨(-3799508919161 : ℚ) / 576460752303423488, (7599017838315 : ℚ) / 1152921504606846976⟩]]

def state189 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state189, box189⟩

end ABCFlow.Leg6Tangent.Q2
