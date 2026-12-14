/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-10202416695 : ℚ) / 1152921504606846976, (10202414859 : ℚ) / 1152921504606846976⟩, ⟨(-10638447901 : ℚ) / 1152921504606846976, (10638447893 : ℚ) / 1152921504606846976⟩, ⟨(-8934069345 : ℚ) / 1152921504606846976, (4467034673 : ℚ) / 576460752303423488⟩], ![⟨(-99072128051 : ℚ) / 576460752303423488, (99072128163 : ℚ) / 576460752303423488⟩, ⟨(-770223013 : ℚ) / 9007199254740992, (98588545659 : ℚ) / 1152921504606846976⟩, ⟨(-41173627159 : ℚ) / 576460752303423488, (41173627159 : ℚ) / 576460752303423488⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state66, box66⟩

end ABCFlow.Leg3Tangent.Q2
