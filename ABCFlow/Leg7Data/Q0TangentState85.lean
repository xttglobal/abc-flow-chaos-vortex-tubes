/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-259238551447 : ℚ) / 1152921504606846976, (129619274859 : ℚ) / 576460752303423488⟩, ⟨(-1546421155 : ℚ) / 18014398509481984, (24742738479 : ℚ) / 288230376151711744⟩, ⟨(-88036132491 : ℚ) / 1152921504606846976, (44018066243 : ℚ) / 576460752303423488⟩], ![⟨(-2064528725439 : ℚ) / 1152921504606846976, (516132181385 : ℚ) / 288230376151711744⟩, ⟨(-753998985899 : ℚ) / 1152921504606846976, (23562468309 : ℚ) / 36028797018963968⟩, ⟨(-83743941109 : ℚ) / 144115188075855872, (669951528887 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state85, box85⟩

end ABCFlow.Leg7Tangent.Q0
