/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-554366770053 : ℚ) / 1152921504606846976, (138591692897 : ℚ) / 288230376151711744⟩, ⟨(-496980087 : ℚ) / 9007199254740992, (63613451147 : ℚ) / 1152921504606846976⟩, ⟨(-11771159395 : ℚ) / 288230376151711744, (47084637567 : ℚ) / 1152921504606846976⟩], ![⟨(-5176674111501 : ℚ) / 1152921504606846976, (161771065861 : ℚ) / 36028797018963968⟩, ⟨(-557681174847 : ℚ) / 1152921504606846976, (278840587431 : ℚ) / 576460752303423488⟩, ⟨(-203599628375 : ℚ) / 576460752303423488, (407199256731 : ℚ) / 1152921504606846976⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state95, box95⟩

end ABCFlow.Leg3Tangent.Q3
