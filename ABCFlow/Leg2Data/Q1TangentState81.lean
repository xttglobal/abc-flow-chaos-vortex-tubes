/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-99377129471 : ℚ) / 1152921504606846976, (49688564495 : ℚ) / 576460752303423488⟩, ⟨(-21635538123 : ℚ) / 576460752303423488, (43271076237 : ℚ) / 1152921504606846976⟩, ⟨(-58711310395 : ℚ) / 1152921504606846976, (29355655201 : ℚ) / 576460752303423488⟩], ![⟨(-882320938943 : ℚ) / 1152921504606846976, (882320938603 : ℚ) / 1152921504606846976⟩, ⟨(-363464277553 : ℚ) / 1152921504606846976, (181732138771 : ℚ) / 576460752303423488⟩, ⟨(-492206321743 : ℚ) / 1152921504606846976, (492206321751 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state81, box81⟩

end ABCFlow.Leg2Tangent.Q1
