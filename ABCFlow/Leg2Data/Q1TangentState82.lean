/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-119234799979 : ℚ) / 1152921504606846976, (14904349929 : ℚ) / 144115188075855872⟩, ⟨(-25037209907 : ℚ) / 576460752303423488, (50074419805 : ℚ) / 1152921504606846976⟩, ⟨(-29626928555 : ℚ) / 576460752303423488, (29626928559 : ℚ) / 576460752303423488⟩], ![⟨(-1055478327773 : ℚ) / 1152921504606846976, (1055478327387 : ℚ) / 1152921504606846976⟩, ⟨(-210172947543 : ℚ) / 576460752303423488, (420345895075 : ℚ) / 1152921504606846976⟩, ⟨(-496640991211 : ℚ) / 1152921504606846976, (496640991219 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state82, box82⟩

end ABCFlow.Leg2Tangent.Q1
