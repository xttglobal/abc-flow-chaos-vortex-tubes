/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-1789921 : ℚ) / 18014398509481984, (57277479 : ℚ) / 576460752303423488⟩, ⟨(-23091367 : ℚ) / 1152921504606846976, (11545681 : ℚ) / 576460752303423488⟩, ⟨(-17569831 : ℚ) / 1152921504606846976, (8784915 : ℚ) / 576460752303423488⟩], ![⟨(-7614972049 : ℚ) / 576460752303423488, (15229944131 : ℚ) / 1152921504606846976⟩, ⟨(-1333034811 : ℚ) / 1152921504606846976, (666517403 : ℚ) / 576460752303423488⟩, ⟨(-299349479 : ℚ) / 576460752303423488, (299349479 : ℚ) / 576460752303423488⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state45, box45⟩

end ABCFlow.Leg4Tangent.Q2
