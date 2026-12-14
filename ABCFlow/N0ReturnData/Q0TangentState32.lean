/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-7361857 : ℚ) / 1152921504606846976, (3680929 : ℚ) / 576460752303423488⟩, ⟨(-135349 : ℚ) / 36028797018963968, (4331165 : ℚ) / 1152921504606846976⟩, ⟨(-1242983 : ℚ) / 1152921504606846976, (1242983 : ℚ) / 1152921504606846976⟩], ![⟨(-692532545 : ℚ) / 576460752303423488, (173133137 : ℚ) / 144115188075855872⟩, ⟨(-743038245 : ℚ) / 1152921504606846976, (371519125 : ℚ) / 576460752303423488⟩, ⟨(-37681031 : ℚ) / 288230376151711744, (75362061 : ℚ) / 576460752303423488⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state32, box32⟩

end ABCFlow.N0ReturnTangent.Q0
