/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-151395 : ℚ) / 1152921504606846976, (151395 : ℚ) / 1152921504606846976⟩, ⟨(-119697 : ℚ) / 1152921504606846976, (119695 : ℚ) / 1152921504606846976⟩, ⟨(-43147 : ℚ) / 576460752303423488, (43147 : ℚ) / 576460752303423488⟩], ![⟨(-38109341 : ℚ) / 1152921504606846976, (38109337 : ℚ) / 1152921504606846976⟩, ⟨(-30250953 : ℚ) / 1152921504606846976, (30250951 : ℚ) / 1152921504606846976⟩, ⟨(-10938617 : ℚ) / 576460752303423488, (10938617 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state11, box11⟩

end ABCFlow.Leg2Tangent.Q1
