/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-113336993807 : ℚ) / 1152921504606846976, (28334248509 : ℚ) / 288230376151711744⟩, ⟨(-49423115357 : ℚ) / 1152921504606846976, (49423115365 : ℚ) / 1152921504606846976⟩, ⟨(-8381206271 : ℚ) / 144115188075855872, (67049650165 : ℚ) / 1152921504606846976⟩], ![⟨(-58083119715 : ℚ) / 72057594037927936, (29041559835 : ℚ) / 36028797018963968⟩, ⟨(-384352087255 : ℚ) / 1152921504606846976, (384352087245 : ℚ) / 1152921504606846976⟩, ⟨(-16264074951 : ℚ) / 36028797018963968, (520450398435 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state81, box81⟩

end ABCFlow.N0ReturnTangent.Q3
