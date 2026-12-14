/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-98075425379 : ℚ) / 288230376151711744, (392301700519 : ℚ) / 1152921504606846976⟩, ⟨(-87954685741 : ℚ) / 288230376151711744, (351818742975 : ℚ) / 1152921504606846976⟩, ⟨(-301646660679 : ℚ) / 1152921504606846976, (4713229073 : ℚ) / 18014398509481984⟩], ![⟨(-2755244773549 : ℚ) / 1152921504606846976, (2755244773187 : ℚ) / 1152921504606846976⟩, ⟨(-543947059225 : ℚ) / 288230376151711744, (1087894118457 : ℚ) / 576460752303423488⟩, ⟨(-1772790379129 : ℚ) / 1152921504606846976, (1772790379121 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state109, box109⟩

end ABCFlow.Leg8Tangent.Q2
