/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-317436225 : ℚ) / 36028797018963968, (10157960461 : ℚ) / 1152921504606846976⟩, ⟨(-10594827885 : ℚ) / 1152921504606846976, (10594827885 : ℚ) / 1152921504606846976⟩, ⟨(-1112906215 : ℚ) / 144115188075855872, (1112906215 : ℚ) / 144115188075855872⟩], ![⟨(-98670139905 : ℚ) / 576460752303423488, (197340281105 : ℚ) / 1152921504606846976⟩, ⟨(-98064458387 : ℚ) / 1152921504606846976, (98064458389 : ℚ) / 1152921504606846976⟩, ⟨(-81961132225 : ℚ) / 1152921504606846976, (81961132223 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state66, box66⟩

end ABCFlow.Leg3Tangent.Q1
