/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-218857743 : ℚ) / 576460752303423488, (218857761 : ℚ) / 576460752303423488⟩, ⟨(-99304295 : ℚ) / 1152921504606846976, (24826073 : ℚ) / 288230376151711744⟩, ⟨(-88740233 : ℚ) / 1152921504606846976, (11092529 : ℚ) / 144115188075855872⟩], ![⟨(-1312384215 : ℚ) / 36028797018963968, (41996294969 : ℚ) / 1152921504606846976⟩, ⟨(-2243170743 : ℚ) / 1152921504606846976, (2243170741 : ℚ) / 1152921504606846976⟩, ⟨(-738718181 : ℚ) / 576460752303423488, (738718181 : ℚ) / 576460752303423488⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state51, box51⟩

end ABCFlow.Leg4Tangent.Q2
