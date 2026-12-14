/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-6630124296303 : ℚ) / 1152921504606846976, (6630124295675 : ℚ) / 1152921504606846976⟩, ⟨(-853958310617 : ℚ) / 1152921504606846976, (426979155301 : ℚ) / 576460752303423488⟩, ⟨(-117289321153 : ℚ) / 576460752303423488, (234578642299 : ℚ) / 1152921504606846976⟩], ![⟨(-40031619342991 : ℚ) / 1152921504606846976, (40031619346797 : ℚ) / 1152921504606846976⟩, ⟨(-5055792363027 : ℚ) / 1152921504606846976, (157993511345 : ℚ) / 36028797018963968⟩, ⟨(-1366600842423 : ℚ) / 1152921504606846976, (1366600842427 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state128, box128⟩

end ABCFlow.Leg8Tangent.Q0
