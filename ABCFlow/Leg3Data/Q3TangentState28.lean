/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-1345767 : ℚ) / 576460752303423488, (2691537 : ℚ) / 1152921504606846976⟩, ⟨(-986967 : ℚ) / 576460752303423488, (1973943 : ℚ) / 1152921504606846976⟩, ⟨(-432259 : ℚ) / 1152921504606846976, (432259 : ℚ) / 1152921504606846976⟩], ![⟨(-327734523 : ℚ) / 576460752303423488, (327734519 : ℚ) / 576460752303423488⟩, ⟨(-234348901 : ℚ) / 576460752303423488, (29293611 : ℚ) / 72057594037927936⟩, ⟨(-83138019 : ℚ) / 1152921504606846976, (41569009 : ℚ) / 576460752303423488⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state28, box28⟩

end ABCFlow.Leg3Tangent.Q3
