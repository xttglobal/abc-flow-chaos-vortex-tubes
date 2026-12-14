/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-21864504105 : ℚ) / 36028797018963968, (699664125593 : ℚ) / 1152921504606846976⟩, ⟨(-2544695597 : ℚ) / 36028797018963968, (81430259109 : ℚ) / 1152921504606846976⟩, ⟨(-3678548045 : ℚ) / 72057594037927936, (58856768717 : ℚ) / 1152921504606846976⟩], ![⟨(-5972807763639 : ℚ) / 1152921504606846976, (5972807767339 : ℚ) / 1152921504606846976⟩, ⟨(-327327579829 : ℚ) / 576460752303423488, (654655159663 : ℚ) / 1152921504606846976⟩, ⟨(-468060118197 : ℚ) / 1152921504606846976, (468060118193 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state96, box96⟩

end ABCFlow.Leg4Tangent.Q3
