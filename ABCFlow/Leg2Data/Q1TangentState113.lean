/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-200615656603 : ℚ) / 576460752303423488, (401231312661 : ℚ) / 1152921504606846976⟩, ⟨(-250953578755 : ℚ) / 576460752303423488, (250953578755 : ℚ) / 576460752303423488⟩, ⟨(-181648921963 : ℚ) / 576460752303423488, (181648921973 : ℚ) / 576460752303423488⟩], ![⟨(-3041226693119 : ℚ) / 1152921504606846976, (3041226692745 : ℚ) / 1152921504606846976⟩, ⟨(-219076617485 : ℚ) / 72057594037927936, (876306469937 : ℚ) / 288230376151711744⟩, ⟨(-617716613005 : ℚ) / 288230376151711744, (2470866452023 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state113, box113⟩

end ABCFlow.Leg2Tangent.Q1
