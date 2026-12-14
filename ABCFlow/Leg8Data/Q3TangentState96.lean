/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-827164132037 : ℚ) / 1152921504606846976, (827164132897 : ℚ) / 1152921504606846976⟩, ⟨(-96203259073 : ℚ) / 1152921504606846976, (12025407385 : ℚ) / 144115188075855872⟩, ⟨(-8970294649 : ℚ) / 144115188075855872, (35881178593 : ℚ) / 576460752303423488⟩], ![⟨(-387609413267 : ℚ) / 72057594037927936, (1550437653421 : ℚ) / 288230376151711744⟩, ⟨(-336554633809 : ℚ) / 576460752303423488, (673109267613 : ℚ) / 1152921504606846976⟩, ⟨(-15419598927 : ℚ) / 36028797018963968, (246713582835 : ℚ) / 576460752303423488⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state96, box96⟩

end ABCFlow.Leg8Tangent.Q3
