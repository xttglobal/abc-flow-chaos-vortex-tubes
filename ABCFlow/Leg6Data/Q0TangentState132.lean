/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State132
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box132 : Fin 2 → JetChecker.Box := ![![⟨(-435962857889 : ℚ) / 1152921504606846976, (435962860653 : ℚ) / 1152921504606846976⟩, ⟨(-125426270395 : ℚ) / 1152921504606846976, (125426270627 : ℚ) / 1152921504606846976⟩, ⟨(-19650331495 : ℚ) / 288230376151711744, (2456291437 : ℚ) / 36028797018963968⟩], ![⟨(-6388144433773 : ℚ) / 1152921504606846976, (3194072216671 : ℚ) / 576460752303423488⟩, ⟨(-1009997916273 : ℚ) / 1152921504606846976, (1009997916269 : ℚ) / 1152921504606846976⟩, ⟨(-123447089105 : ℚ) / 288230376151711744, (493788356419 : ℚ) / 1152921504606846976⟩]]

def state132 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state132, box132⟩

end ABCFlow.Leg6Tangent.Q0
