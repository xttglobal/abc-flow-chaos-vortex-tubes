/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-479566216843 : ℚ) / 1152921504606846976, (479566216697 : ℚ) / 1152921504606846976⟩, ⟨(-115943530813 : ℚ) / 576460752303423488, (231887061635 : ℚ) / 1152921504606846976⟩, ⟨(-104092035787 : ℚ) / 1152921504606846976, (104092035781 : ℚ) / 1152921504606846976⟩], ![⟨(-935700433987 : ℚ) / 288230376151711744, (1871400868271 : ℚ) / 576460752303423488⟩, ⟨(-1559106188225 : ℚ) / 1152921504606846976, (779553094113 : ℚ) / 576460752303423488⟩, ⟨(-165036530359 : ℚ) / 288230376151711744, (20629566295 : ℚ) / 36028797018963968⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state104, box104⟩

end ABCFlow.N0ReturnTangent.Q0
