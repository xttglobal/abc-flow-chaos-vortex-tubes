/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-560831803845 : ℚ) / 1152921504606846976, (17525993877 : ℚ) / 36028797018963968⟩, ⟨(-33427824217 : ℚ) / 144115188075855872, (267422593733 : ℚ) / 1152921504606846976⟩, ⟨(-119312526857 : ℚ) / 1152921504606846976, (29828131715 : ℚ) / 288230376151711744⟩], ![⟨(-4084398695217 : ℚ) / 1152921504606846976, (4084398696671 : ℚ) / 1152921504606846976⟩, ⟨(-1681163380549 : ℚ) / 1152921504606846976, (1681163380525 : ℚ) / 1152921504606846976⟩, ⟨(-707636195935 : ℚ) / 1152921504606846976, (707636195943 : ℚ) / 1152921504606846976⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state104, box104⟩

end ABCFlow.Leg8Tangent.Q1
