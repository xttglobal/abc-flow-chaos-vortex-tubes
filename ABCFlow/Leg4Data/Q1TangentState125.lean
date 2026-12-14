/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-3898055554107 : ℚ) / 1152921504606846976, (3898055556379 : ℚ) / 1152921504606846976⟩, ⟨(-454376100309 : ℚ) / 576460752303423488, (14199253135 : ℚ) / 18014398509481984⟩, ⟨(-298537906247 : ℚ) / 1152921504606846976, (149268953127 : ℚ) / 576460752303423488⟩], ![⟨(-26522393488971 : ℚ) / 1152921504606846976, (26522393486019 : ℚ) / 1152921504606846976⟩, ⟨(-6049798339221 : ℚ) / 1152921504606846976, (3024899169611 : ℚ) / 576460752303423488⟩, ⟨(-488551404001 : ℚ) / 288230376151711744, (1954205616009 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state125, box125⟩

end ABCFlow.Leg4Tangent.Q1
