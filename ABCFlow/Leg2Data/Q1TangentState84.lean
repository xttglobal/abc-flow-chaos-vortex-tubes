/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-81419189173 : ℚ) / 576460752303423488, (40709594413 : ℚ) / 288230376151711744⟩, ⟨(-239405275 : ℚ) / 4503599627370496, (30643875195 : ℚ) / 576460752303423488⟩, ⟨(-55608184509 : ℚ) / 1152921504606846976, (55608184515 : ℚ) / 1152921504606846976⟩], ![⟨(-1435874650081 : ℚ) / 1152921504606846976, (179484331199 : ℚ) / 144115188075855872⟩, ⟨(-513931803017 : ℚ) / 1152921504606846976, (513931803005 : ℚ) / 1152921504606846976⟩, ⟨(-465786831395 : ℚ) / 1152921504606846976, (465786831401 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state84, box84⟩

end ABCFlow.Leg2Tangent.Q1
