/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-5543 : ℚ) / 72057594037927936, (5543 : ℚ) / 72057594037927936⟩, ⟨(-41137 : ℚ) / 576460752303423488, (82273 : ℚ) / 1152921504606846976⟩, ⟨(-30173 : ℚ) / 576460752303423488, (30173 : ℚ) / 576460752303423488⟩], ![⟨(-11092393 : ℚ) / 576460752303423488, (1386549 : ℚ) / 72057594037927936⟩, ⟨(-20681103 : ℚ) / 1152921504606846976, (10340551 : ℚ) / 576460752303423488⟩, ⟨(-3801635 : ℚ) / 288230376151711744, (15206539 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state9, box9⟩

end ABCFlow.Leg2Tangent.Q1
