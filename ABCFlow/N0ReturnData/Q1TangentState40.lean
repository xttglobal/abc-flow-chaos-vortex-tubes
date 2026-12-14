/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-12056485 : ℚ) / 288230376151711744, (48225995 : ℚ) / 1152921504606846976⟩, ⟨(-13186191 : ℚ) / 1152921504606846976, (6593101 : ℚ) / 576460752303423488⟩, ⟨(-56401 : ℚ) / 9007199254740992, (7219329 : ℚ) / 1152921504606846976⟩], ![⟨(-6525250347 : ℚ) / 1152921504606846976, (3262625211 : ℚ) / 576460752303423488⟩, ⟨(-291049619 : ℚ) / 288230376151711744, (1164198485 : ℚ) / 1152921504606846976⟩, ⟨(-94087497 : ℚ) / 288230376151711744, (376349989 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state40, box40⟩

end ABCFlow.N0ReturnTangent.Q1
