/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-22665246609 : ℚ) / 1152921504606846976, (22665243883 : ℚ) / 1152921504606846976⟩, ⟨(-17730813115 : ℚ) / 576460752303423488, (35461626209 : ℚ) / 1152921504606846976⟩, ⟨(-7247693459 : ℚ) / 288230376151711744, (14495386917 : ℚ) / 576460752303423488⟩], ![⟨(-64428345841 : ℚ) / 288230376151711744, (128856691823 : ℚ) / 576460752303423488⟩, ⟨(-273748529833 : ℚ) / 1152921504606846976, (17109283115 : ℚ) / 72057594037927936⟩, ⟨(-222366687545 : ℚ) / 1152921504606846976, (222366687549 : ℚ) / 1152921504606846976⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state71, box71⟩

end ABCFlow.Leg7Tangent.Q1
