/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-4676877 : ℚ) / 1152921504606846976, (4676875 : ℚ) / 1152921504606846976⟩, ⟨(-3186567 : ℚ) / 1152921504606846976, (3186587 : ℚ) / 1152921504606846976⟩, ⟨(-789997 : ℚ) / 1152921504606846976, (197499 : ℚ) / 288230376151711744⟩], ![⟨(-938196875 : ℚ) / 1152921504606846976, (938196857 : ℚ) / 1152921504606846976⟩, ⟨(-606052207 : ℚ) / 1152921504606846976, (18939131 : ℚ) / 36028797018963968⟩, ⟨(-113536687 : ℚ) / 1152921504606846976, (113536687 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state30, box30⟩

end ABCFlow.N0ReturnTangent.Q3
