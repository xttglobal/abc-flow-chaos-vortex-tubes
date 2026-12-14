/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State129
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box129 : Fin 2 → JetChecker.Box := ![![⟨(-520145534261 : ℚ) / 72057594037927936, (4161164271563 : ℚ) / 576460752303423488⟩, ⟨(-1066797995865 : ℚ) / 1152921504606846976, (1066797995841 : ℚ) / 1152921504606846976⟩, ⟨(-323529194515 : ℚ) / 1152921504606846976, (161764597253 : ℚ) / 576460752303423488⟩], ![⟨(-13269987787681 : ℚ) / 288230376151711744, (53079951151171 : ℚ) / 1152921504606846976⟩, ⟨(-6672616534497 : ℚ) / 1152921504606846976, (6672616534511 : ℚ) / 1152921504606846976⟩, ⟨(-1992183521059 : ℚ) / 1152921504606846976, (1992183521069 : ℚ) / 1152921504606846976⟩]]

def state129 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state129, box129⟩

end ABCFlow.Leg7Tangent.Q1
