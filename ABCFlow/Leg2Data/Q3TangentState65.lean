/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-5256542839 : ℚ) / 576460752303423488, (5256542833 : ℚ) / 576460752303423488⟩, ⟨(-2503141209 : ℚ) / 288230376151711744, (10012564835 : ℚ) / 1152921504606846976⟩, ⟨(-8763031013 : ℚ) / 1152921504606846976, (8763031015 : ℚ) / 1152921504606846976⟩], ![⟨(-203051511641 : ℚ) / 1152921504606846976, (101525755127 : ℚ) / 576460752303423488⟩, ⟨(-88029673439 : ℚ) / 1152921504606846976, (88029673437 : ℚ) / 1152921504606846976⟩, ⟨(-76648187539 : ℚ) / 1152921504606846976, (38324093769 : ℚ) / 576460752303423488⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state65, box65⟩

end ABCFlow.Leg2Tangent.Q3
