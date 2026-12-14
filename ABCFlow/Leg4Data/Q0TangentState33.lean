/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-7696381 : ℚ) / 1152921504606846976, (1924089 : ℚ) / 288230376151711744⟩, ⟨(-4059191 : ℚ) / 1152921504606846976, (4059169 : ℚ) / 1152921504606846976⟩, ⟨(-314771 : ℚ) / 288230376151711744, (1259083 : ℚ) / 1152921504606846976⟩], ![⟨(-1712375855 : ℚ) / 1152921504606846976, (1712375845 : ℚ) / 1152921504606846976⟩, ⟨(-803862375 : ℚ) / 1152921504606846976, (803862365 : ℚ) / 1152921504606846976⟩, ⟨(-170826725 : ℚ) / 1152921504606846976, (170826725 : ℚ) / 1152921504606846976⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state33, box33⟩

end ABCFlow.Leg4Tangent.Q0
