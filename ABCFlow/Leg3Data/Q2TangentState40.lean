/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-41530701 : ℚ) / 1152921504606846976, (41530583 : ℚ) / 1152921504606846976⟩, ⟨(-11315579 : ℚ) / 1152921504606846976, (11315557 : ℚ) / 1152921504606846976⟩, ⟨(-385951 : ℚ) / 72057594037927936, (6175217 : ℚ) / 1152921504606846976⟩], ![⟨(-6501577963 : ℚ) / 1152921504606846976, (6501577979 : ℚ) / 1152921504606846976⟩, ⟨(-18077569 : ℚ) / 18014398509481984, (1156964409 : ℚ) / 1152921504606846976⟩, ⟨(-185929471 : ℚ) / 576460752303423488, (726287 : ℚ) / 2251799813685248⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state40, box40⟩

end ABCFlow.Leg3Tangent.Q2
