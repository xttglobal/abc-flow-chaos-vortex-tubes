/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-20184461731 : ℚ) / 1152921504606846976, (630764385 : ℚ) / 36028797018963968⟩, ⟨(-15967152135 : ℚ) / 576460752303423488, (7983576063 : ℚ) / 288230376151711744⟩, ⟨(-25151505995 : ℚ) / 1152921504606846976, (3143938249 : ℚ) / 144115188075855872⟩], ![⟨(-228860060077 : ℚ) / 1152921504606846976, (28607507625 : ℚ) / 144115188075855872⟩, ⟨(-263753189547 : ℚ) / 1152921504606846976, (131876594775 : ℚ) / 576460752303423488⟩, ⟨(-25797754875 : ℚ) / 144115188075855872, (25797754875 : ℚ) / 144115188075855872⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state73, box73⟩

end ABCFlow.Leg4Tangent.Q3
