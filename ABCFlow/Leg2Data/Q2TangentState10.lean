/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-3663 : ℚ) / 36028797018963968, (117213 : ℚ) / 1152921504606846976⟩, ⟨(-100191 : ℚ) / 1152921504606846976, (3131 : ℚ) / 36028797018963968⟩, ⟨(-74709 : ℚ) / 1152921504606846976, (74711 : ℚ) / 1152921504606846976⟩], ![⟨(-29424329 : ℚ) / 1152921504606846976, (29424329 : ℚ) / 1152921504606846976⟩, ⟨(-25263183 : ℚ) / 1152921504606846976, (25263183 : ℚ) / 1152921504606846976⟩, ⟨(-2361377 : ℚ) / 144115188075855872, (18891019 : ℚ) / 1152921504606846976⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state10, box10⟩

end ABCFlow.Leg2Tangent.Q2
