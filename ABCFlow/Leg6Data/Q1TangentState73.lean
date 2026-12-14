/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-1168036153 : ℚ) / 576460752303423488, (584018071 : ℚ) / 288230376151711744⟩, ⟨(-686991499 : ℚ) / 1152921504606846976, (343495749 : ℚ) / 576460752303423488⟩, ⟨(-182378441 : ℚ) / 288230376151711744, (364756877 : ℚ) / 576460752303423488⟩], ![⟨(-61046051367 : ℚ) / 1152921504606846976, (61046051253 : ℚ) / 1152921504606846976⟩, ⟨(-11012807929 : ℚ) / 1152921504606846976, (43018781 : ℚ) / 4503599627370496⟩, ⟨(-366414251 : ℚ) / 36028797018963968, (11725256039 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state73, box73⟩

end ABCFlow.Leg6Tangent.Q1
