/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-480743 : ℚ) / 1152921504606846976, (120185 : ℚ) / 288230376151711744⟩, ⟨(-376603 : ℚ) / 1152921504606846976, (376605 : ℚ) / 1152921504606846976⟩, ⟨(-6283 : ℚ) / 72057594037927936, (6283 : ℚ) / 72057594037927936⟩], ![⟨(-60264499 : ℚ) / 576460752303423488, (120528995 : ℚ) / 1152921504606846976⟩, ⟨(-23616497 : ℚ) / 288230376151711744, (94465985 : ℚ) / 1152921504606846976⟩, ⟨(-12382141 : ℚ) / 576460752303423488, (24764283 : ℚ) / 1152921504606846976⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state18, box18⟩

end ABCFlow.Leg2Tangent.Q3
