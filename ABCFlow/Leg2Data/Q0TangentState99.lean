/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-624845697051 : ℚ) / 1152921504606846976, (312422847961 : ℚ) / 576460752303423488⟩, ⟨(-88413509159 : ℚ) / 1152921504606846976, (88413509153 : ℚ) / 1152921504606846976⟩, ⟨(-59444277323 : ℚ) / 1152921504606846976, (29722138663 : ℚ) / 576460752303423488⟩], ![⟨(-5390370850077 : ℚ) / 1152921504606846976, (2695185425443 : ℚ) / 576460752303423488⟩, ⟨(-679425184099 : ℚ) / 1152921504606846976, (679425184081 : ℚ) / 1152921504606846976⟩, ⟨(-109435005497 : ℚ) / 288230376151711744, (437740021997 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state99, box99⟩

end ABCFlow.Leg2Tangent.Q0
