/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-755261348909 : ℚ) / 1152921504606846976, (755261353447 : ℚ) / 1152921504606846976⟩, ⟨(-28702524311 : ℚ) / 288230376151711744, (57405048623 : ℚ) / 576460752303423488⟩, ⟨(-4142763253 : ℚ) / 72057594037927936, (33142106025 : ℚ) / 576460752303423488⟩], ![⟨(-5984457288581 : ℚ) / 1152921504606846976, (2992228646701 : ℚ) / 576460752303423488⟩, ⟨(-435524728139 : ℚ) / 576460752303423488, (871049456255 : ℚ) / 1152921504606846976⟩, ⟨(-62470067373 : ℚ) / 144115188075855872, (499760538999 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state93, box93⟩

end ABCFlow.Leg7Tangent.Q2
