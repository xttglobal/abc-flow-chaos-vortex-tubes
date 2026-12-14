/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-139690281949 : ℚ) / 288230376151711744, (279380562953 : ℚ) / 576460752303423488⟩, ⟨(-134156510365 : ℚ) / 1152921504606846976, (33539127589 : ℚ) / 288230376151711744⟩, ⟨(-31566313293 : ℚ) / 576460752303423488, (31566313295 : ℚ) / 576460752303423488⟩], ![⟨(-2396408729447 : ℚ) / 576460752303423488, (4792817457575 : ℚ) / 1152921504606846976⟩, ⟨(-125548349647 : ℚ) / 144115188075855872, (502193398583 : ℚ) / 576460752303423488⟩, ⟨(-27956317183 : ℚ) / 72057594037927936, (223650537465 : ℚ) / 576460752303423488⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state101, box101⟩

end ABCFlow.Leg2Tangent.Q1
