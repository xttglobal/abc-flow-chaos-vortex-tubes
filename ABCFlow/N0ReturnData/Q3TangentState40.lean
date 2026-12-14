/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-48252077 : ℚ) / 1152921504606846976, (48252107 : ℚ) / 1152921504606846976⟩, ⟨(-13214221 : ℚ) / 1152921504606846976, (412945 : ℚ) / 36028797018963968⟩, ⟨(-3613827 : ℚ) / 576460752303423488, (3613827 : ℚ) / 576460752303423488⟩], ![⟨(-3264856583 : ℚ) / 576460752303423488, (3264856533 : ℚ) / 576460752303423488⟩, ⟨(-584000397 : ℚ) / 576460752303423488, (584000389 : ℚ) / 576460752303423488⟩, ⟨(-377422997 : ℚ) / 1152921504606846976, (377422997 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state40, box40⟩

end ABCFlow.N0ReturnTangent.Q3
