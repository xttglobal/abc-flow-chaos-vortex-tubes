/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-160167003043 : ℚ) / 288230376151711744, (640668009905 : ℚ) / 1152921504606846976⟩, ⟨(-198610184015 : ℚ) / 288230376151711744, (397220368027 : ℚ) / 576460752303423488⟩, ⟨(-158303179921 : ℚ) / 288230376151711744, (316606359831 : ℚ) / 576460752303423488⟩], ![⟨(-2205705052161 : ℚ) / 576460752303423488, (4411410104561 : ℚ) / 1152921504606846976⟩, ⟨(-1262917626975 : ℚ) / 288230376151711744, (5051670507903 : ℚ) / 1152921504606846976⟩, ⟨(-244757910753 : ℚ) / 72057594037927936, (1958063286033 : ℚ) / 576460752303423488⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state114, box114⟩

end ABCFlow.Leg7Tangent.Q1
