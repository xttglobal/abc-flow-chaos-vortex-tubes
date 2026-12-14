/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-54213567091 : ℚ) / 1152921504606846976, (27106783575 : ℚ) / 576460752303423488⟩, ⟨(-42543647769 : ℚ) / 1152921504606846976, (42543647773 : ℚ) / 1152921504606846976⟩, ⟨(-5934231929 : ℚ) / 144115188075855872, (5934231929 : ℚ) / 144115188075855872⟩], ![⟨(-108317687625 : ℚ) / 288230376151711744, (216635375451 : ℚ) / 576460752303423488⟩, ⟨(-9665185449 : ℚ) / 36028797018963968, (309285934367 : ℚ) / 1152921504606846976⟩, ⟨(-343369999649 : ℚ) / 1152921504606846976, (343369999661 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state76, box76⟩

end ABCFlow.Leg8Tangent.Q1
