/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-55037929885 : ℚ) / 1152921504606846976, (55037928851 : ℚ) / 1152921504606846976⟩, ⟨(-37538651251 : ℚ) / 1152921504606846976, (37538651239 : ℚ) / 1152921504606846976⟩, ⟨(-1483744987 : ℚ) / 36028797018963968, (47479839577 : ℚ) / 1152921504606846976⟩], ![⟨(-497609790383 : ℚ) / 1152921504606846976, (497609791053 : ℚ) / 1152921504606846976⟩, ⟨(-9651184543 : ℚ) / 36028797018963968, (154418952689 : ℚ) / 576460752303423488⟩, ⟨(-194360907363 : ℚ) / 576460752303423488, (97180453681 : ℚ) / 288230376151711744⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state78, box78⟩

end ABCFlow.Leg4Tangent.Q3
