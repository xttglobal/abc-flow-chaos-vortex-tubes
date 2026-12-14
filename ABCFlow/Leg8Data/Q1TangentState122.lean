/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-3575194718975 : ℚ) / 1152921504606846976, (893798679765 : ℚ) / 288230376151711744⟩, ⟨(-1113593246817 : ℚ) / 1152921504606846976, (1113593246829 : ℚ) / 1152921504606846976⟩, ⟨(-23534408809 : ℚ) / 72057594037927936, (376550540951 : ℚ) / 1152921504606846976⟩], ![⟨(-10827533862275 : ℚ) / 576460752303423488, (21655067725265 : ℚ) / 1152921504606846976⟩, ⟨(-6616271597729 : ℚ) / 1152921504606846976, (6616271597747 : ℚ) / 1152921504606846976⟩, ⟨(-2202326608635 : ℚ) / 1152921504606846976, (2202326608651 : ℚ) / 1152921504606846976⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state122, box122⟩

end ABCFlow.Leg8Tangent.Q1
